#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export PLTUSERHOME="$scratch/plt"
git clone --quiet https://github.com/turlamai-labs/validate.git "$scratch/validate"
git -C "$scratch/validate" checkout --quiet --detach a7540bd6d4d631e191a1fa6e502b87e94f2a8d0f
git clone --quiet https://github.com/turlamai-labs/crc.git "$scratch/crc"
git -C "$scratch/crc" checkout --quiet --detach 56818469b7e41625b41f1c81369e502e12ac9a0f
raco pkg install --auto --batch --no-docs --name validate --link "$scratch/validate"
raco pkg install --auto --batch --no-docs --name crc --link "$scratch/crc"
raco test "$here/validate-lab.rkt" "$here/crc-lab.rkt"
