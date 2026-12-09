#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/review48/formal"
cp ../review48/cluster48.py "$tmp/review48/"
cp ../review48/formal/ClusterBase.lean ../review48/formal/generate.py "$tmp/review48/formal/"
cp LaurentBase103.lean LaurentCertificate103.lean FiniteDifference103.lean SeriesCertificate103.lean "$tmp/review48/formal/"
cd "$tmp/review48/formal"
python3 generate.py
export LEAN_PATH=.
lean -o ClusterBase.olean ClusterBase.lean
i=0
while [ "$i" -lt 17 ]; do
  lean -o "ClusterPart$i.olean" "ClusterPart$i.lean"
  i=$((i+1))
done
lean -o RootCertificate.olean RootCertificate.lean
lean -o LaurentBase103.olean LaurentBase103.lean
lean -o LaurentCertificate103.olean LaurentCertificate103.lean
lean -o FiniteDifference103.olean FiniteDifference103.lean
lean SeriesCertificate103.lean
