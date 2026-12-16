#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 generate.py
export LEAN_PATH=.
lean -o ClusterBase.olean ClusterBase.lean
i=0
while [ "$i" -lt 17 ]; do
  lean -o "ClusterPart$i.olean" "ClusterPart$i.lean"
  i=$((i+1))
done
lean RootCertificate.lean
