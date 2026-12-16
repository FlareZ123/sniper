#!/usr/bin/env python3
"""Stream exact C++ witnesses through SHA-256 without retaining a large archive."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys

parser = argparse.ArgumentParser()
parser.add_argument('t', type=int, choices=(5, 6))
parser.add_argument('--binary', type=Path, default=Path(__file__).with_name('distinct_pair_universal'))
args = parser.parse_args()
proc = subprocess.Popen([str(args.binary.resolve()), str(args.t)], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
sha = hashlib.sha256()
nbytes = 0
while chunk := proc.stdout.read(1024 * 1024):
    sha.update(chunk)
    nbytes += len(chunk)
err = proc.stderr.read().decode()
code = proc.wait()
if code != 0:
    print(err, file=sys.stderr)
    raise SystemExit(code)
summary = json.loads(err)
assert summary['status'] == 'PASS'
assert nbytes == summary['compatible_vectors'] * summary['record_bytes']
expected = {5: 160000, 6: 7962624}[args.t]
assert summary['compatible_vectors'] == expected
summary['witness_stream_sha256'] = sha.hexdigest()
summary['witness_stream_bytes'] = nbytes
summary['stream_format'] = 'For each compatible vector in base-then-gap lexicographic order: t offset bytes, then 2t pair-label bytes, all unsigned.'
print(json.dumps(summary, indent=2, sort_keys=True))
