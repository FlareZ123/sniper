#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LEAN_PATH=".:${LEAN_PATH:-}"
lean --version
lean --error=hasSorry -o HubModules6.olean HubModules6.lean
lean --error=hasSorry -o HubFamily6.olean HubFamily6.lean
lean --error=hasSorry CycleHub6.lean
