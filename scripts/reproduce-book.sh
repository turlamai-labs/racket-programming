#!/usr/bin/env bash
set -euo pipefail
case "${1:-}" in
  "") browser=false ;;
  --browser) browser=true ;;
  *) echo "Usage: bash scripts/reproduce-book.sh [--browser]" >&2; exit 2 ;;
esac
if (( $# > 1 )); then echo "Unexpected arguments" >&2; exit 2; fi
root=$(cd "$(dirname "$0")/.." && pwd)
for cmd in git racket raco node tar diff; do
  command -v "$cmd" >/dev/null || { echo "Missing command: $cmd" >&2; exit 2; }
done
racket -e '(unless (and (equal? (version) "9.3") (eq? (system-type (quote vm)) (quote chez-scheme))) (raise-user-error (quote reproduce-book) "Full Racket CS 9.3 required"))'
if [[ "$(node --version)" != "v22.22.0" ]]; then
  echo "Node.js 22.22.0 is required to match publication CI" >&2
  exit 2
fi
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
book_sha=$(git -C "$root" rev-parse HEAD)
folio_sha=b4a1e6b612c9b0f3ce8017f2e8d9ff7a08b68086
printf 'Book commit: %s\nFolio commit: %s\n' "$book_sha" "$folio_sha"
mkdir "$scratch/book"
git -C "$root" archive "$book_sha" | tar -xf - -C "$scratch/book"
git clone --quiet https://github.com/turlamai-labs/folio.git "$scratch/folio"
git -C "$scratch/folio" checkout --quiet --detach "$folio_sha"
export PLTUSERHOME="$scratch/plt"
racket "$scratch/folio/scripts/install.rkt"
cd "$scratch/book"
bash scripts/check-book
raco folio --output "$scratch/site-a" build
raco folio --output "$scratch/site-a" check
raco folio --output "$scratch/site-b" build
raco folio --output "$scratch/site-b" check
diff -qr "$scratch/site-a" "$scratch/site-b"
if [[ "$browser" == true ]]; then
  command -v npm >/dev/null || { echo "Missing npm" >&2; exit 2; }
  export PLAYWRIGHT_BROWSERS_PATH="$scratch/browsers"
  npm --prefix "$scratch/folio" ci
  "$scratch/folio/node_modules/.bin/playwright" install chromium
  "$scratch/folio/scripts/browser-test" "$scratch/site-a" pollen-pilot/reader-test.json "$scratch/visual-review"
else
  echo "Browser checks not run; use --browser with prerequisites."
fi
printf 'Verified source checks and reproducible publication for %s\n' "$book_sha"
