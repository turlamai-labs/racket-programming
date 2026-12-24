#!/usr/bin/env bash
set -euo pipefail
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export PLTUSERHOME="$scratch/plt"
git clone --quiet https://github.com/turlamai-labs/loom.git "$scratch/loom"
git -C "$scratch/loom" checkout --quiet --detach bbbc65f226b8ece372adef06ca0d4e9645f01659
cd "$scratch/loom"
raco pkg install --auto --batch --no-docs --name loom-dev --link "$PWD"
raco test loom/main.rkt
bash examples/taskboard/smoke.sh
