#!/usr/bin/env python3
"""Regenerate the packed Lean data from the C++ final-system dump.
Usage: python3 kernel23394_certificate.py ./kernel23394 Kernel23394.lean
"""
import re
import subprocess
import sys
import shutil
from pathlib import Path

lines = subprocess.check_output([sys.argv[1], '--cert'], text=True).splitlines()
cases = []
params = []
for i, line in enumerate(lines):
    if line.startswith('PARAM '):
        params.append([list(map(int, x)) for x in line.split()[1:]])
    if line.startswith('CERT '):
        n = int(line.split()[1])
        cases.append([list(map(int, row)) for row in lines[i+1:i+1+n]])
assert len(cases) == len(params) == 29

def pack(row):
    return str(sum(x*5**i for i, x in enumerate(row)))

out = []
for rows in cases:
    n = len(rows)
    m = 28
    assert all(len(r) == m+1 and all(0 <= v < 5 for v in r) for r in rows)
    a = [r[:] + [int(i == j) for j in range(n)] for i, r in enumerate(rows)]
    piv = []
    k = 0
    for j in range(m):
        l = next((l for l in range(k, n) if a[l][j]), None)
        if l is None:
            continue
        a[k], a[l] = a[l], a[k]
        a[k] = [x*pow(a[k][j], -1, 5) % 5 for x in a[k]]
        for l in range(n):
            if l != k and a[l][j]:
                z = a[l][j]
                a[l] = [(x-z*y) % 5 for x, y in zip(a[l], a[k])]
        piv.append(j)
        k += 1
    bad = next((r for r in a if not any(r[:m]) and r[m]), None)
    if bad:
        out.append((rows, True, [bad[m+1:]]))
        continue
    ws = []
    for j in range(20, 24):
        r = a[piv.index(j)]
        assert r[:m] == [int(i == j) for i in range(m)] and r[m] == 0
        ws.append(r[m+1:])
    out.append((rows, False, ws))
assert sum(bad for _, bad, _ in out) == 8
body = 'def cases : Array Case := #[\n'
for p, (rows, bad, ws) in zip(params, out):
    body += '  ⟨' + ', '.join(map(pack, p)) + ', ' + str(bad).lower() + ', [' + ', '.join(map(pack, ws)) + ']⟩,\n'
body += ']\n'
actual = Path(sys.argv[2]).read_text()
match = re.search(r'def cases : Array Case := #\[\n.*?\n\]\n', actual, flags=re.S)
assert match and match.group() == body
print('29 configurations and all 92 packed witnesses exactly match Lean data')
lean = sys.argv[3] if len(sys.argv) > 3 else shutil.which('lean')
assert lean, 'Set PATH to Lean or provide its binary as the third argument'
log = subprocess.check_output([lean, '--run', sys.argv[2]], text=True, timeout=180)
matrices = [line.split()[1:] for line in log.splitlines() if line.startswith('MATRIX ')]
assert len(matrices) == 29 and all(len(m) == 60 for m in matrices)
for rows, matrix in zip(cases, matrices):
    assert matrix[:len(rows)] == [pack(r) for r in rows]
print('All C++ final-system rows exactly match the literal Lean equation generator')
for line in log.splitlines():
    if 'depends on axioms' in line:
        print(line)
        assert 'sorryAx' not in line and 'ofReduceBool' not in line

