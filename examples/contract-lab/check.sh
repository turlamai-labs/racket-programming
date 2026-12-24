#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export PLTUSERHOME="$scratch/plt"
git clone --quiet https://github.com/turlamai-labs/keel.git "$scratch/keel"
git -C "$scratch/keel" checkout --quiet --detach 9020441f3322d31165e4b85b54c31844f8dd3f1b
raco pkg install --auto --batch --no-docs --name keel --link "$scratch/keel"
raco test "$here/keel-lab.rkt"
