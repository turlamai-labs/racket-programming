# Folio publication adapter

Run the following from the book root with full Racket 9.3. The same Folio commit
is pinned in [CI](../.github/workflows/verify.yml).

```sh
git clone https://github.com/turlamai-labs/folio.git /tmp/racket-programming-folio
git -C /tmp/racket-programming-folio checkout --detach b4a1e6b612c9b0f3ce8017f2e8d9ff7a08b68086
export PLTUSERHOME=$(mktemp -d)
racket /tmp/racket-programming-folio/scripts/install.rkt
raco folio build
raco folio check
python3 -m http.server 8765 --directory dist
```

## External-link inventory

After building, `raco folio --output dist --destination external-links.json links` records external anchors and their referring pages without network access. The publication workflow uploads this separate report. To probe a reviewed HTTPS host manually, add `--check-host docs.racket-lang.org`; see [content acceptance](../docs/CONTENT-ACCEPTANCE.md) for limits. Do not write the report inside dist or treat third-party failures as automatic publication blockers.

## Isolated reproduction from a commit

From a Git checkout of the book, run:

```sh
bash scripts/reproduce-book.sh
# Optional browser interaction checks, with dependencies already available:
bash scripts/reproduce-book.sh --browser
```

Requires Git, Bash, tar, diff, full Racket CS 9.3 and network access; every book check runs on Racket. The optional browser step also needs Node.js 22.22.0, npm and Playwright's Chromium OS dependencies; install these using the documented Playwright prerequisites rather than running the book script with elevated privileges. The script archives the checkout's HEAD, ignoring local uncommitted edits; prints the exact book and Folio revisions; uses a fresh temporary PLTUSERHOME and output directories; runs the book checks and verifies two identical builds. It does not overwrite the checkout's `dist/`, install browser dependencies system-wide or deploy. Temporary output and optional browser screenshots are removed on exit. For persistent preview/artifacts use the manual build commands above or the CI publication/browser-visual-review artifacts. The optional browser check tests the same pinned reader script as CI, not physical-device behavior. Neither invocation runs the separately pinned optional library/native FFI labs.

Use a new target with `raco folio --output <path> build` to rebuild while the
previous output is still present. The manuscript adapter owns the book's URLs
and editorial checks. Folio owns reading, styling, indexing and rendering.

The separate [reproduction workflow](../.github/workflows/reproduce-book.yml) exercises the new wrapper itself on Ubuntu, including invalid arguments and checking that the checkout and its output directory remain untouched. The ordinary publication workflow continues to exercise the pinned browser checks. Both workflows must pass at the revision being accepted; this does not make the optional `--browser` wrapper invocation or native GUI behavior automatically verified.

For the final combined manuscript, the reproduction workflow is triggered by changes to this guide as well as its script. The native FFI lab is independently verified and is not part of the wrapper's source-check scope.

The shared Chromium verifier now requires the grouped homepage renderer and checks every group with JavaScript disabled, exact chapter URL coverage, keyboard expansion/collapse, and expanded layouts at 390/900/1440 px. Expanded light/dark homepage screenshots are included in the browser artifact. This is not physical-device or screen-reader certification.
