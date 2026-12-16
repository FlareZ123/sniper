#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LEAN_PATH=.
lean --version
python3 generate_game.py 8
python3 pack_game.py
python3 make_checks.py
for f in GameCore GameIso GameCertificate GameLiteral GameData; do
  lean -o "$f.olean" "$f.lean"
done
for j in $(seq 0 43); do
  lean -o "GameCheck$j.olean" "GameCheck$j.lean"
done
lean -o GameAll.olean GameAll.lean
lean -o GameMain.olean GameMain.lean
