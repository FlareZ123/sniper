#!/usr/bin/env python3
"""Three-saturated pool terminal certificate, using A77 raw direct domains.

Usage: python3 saturated_affine118.py direct-domains77.txt
No pair masks, endpoint-list or subset-sum search is used.
"""
import hashlib
import itertools
import sys
from collections import Counter
from pathlib import Path

assert len(sys.argv) == 2
raw = Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest() == '197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95'
V = [tuple((a//5**i)%5 for i in range(4)) for a in range(625)]
L = [sum(1 << i for i,w in enumerate(V) if sum(a*b for a,b in zip(w,x))%5 == 1) for x in V]

def bits(n):
    while n:
        a = n & -n
        yield a.bit_length()-1
        n -= a

def common(xs):
    m = (1 << 625)-1
    for x in xs:
        m &= L[x]
    return m

def parse(line):
    a = line.split()
    assert a[0] == 'Y'
    a = list(map(int,a[1:])); y = a[:12]; D = []; i=12
    for j in range(12):
        n = a[i]; i += 1
        D.append(a[i:i+n]); i += n
        assert y[j] in D[j]
    assert i == len(a)
    return y,D

rows = [parse(line) for line in raw.decode().splitlines()]
assert len(rows) == 522
counts=Counter()
for i,(y0,D0) in enumerate(rows):
    for C in (range(3) if i<31 else (2,)):
        order = [4*r+j for r in [r for r in range(3) if r!=C]+[C] for j in range(4)]
        y = [y0[j] for j in order]; D=[D0[j] for j in order]
        assert all(y[j]==y[j+1] for j in (0,2,4,6))
        counts['orientations'] += 1
        A = common(y[:8])
        if A:
            counts['AB_affine'] += 1
        for s in range(4):
            counts['small_choices'] += 1
            k,l = [j for j in range(4) if j//2 != s//2]
            B = A & L[y[8+s]] & L[y[8+k]]
            E = A & L[y[8+s]] & L[y[8+l]]
            if B and E:
                counts['affine_choices'] += 1
            for u,w in itertools.product(bits(B),bits(E)):
                counts['covector_pairs'] += 1
                dk = [x for x in D[8+k] if L[x]>>u&1]
                dl = [x for x in D[8+l] if L[x]>>w&1]
                assert y[8+k] in dk and y[8+l] in dl
                assert len(dk)==1 or len(dl)==1, (i,C,s,u,w,dk,dl)
                counts['forced_five_equal'] += 1
assert counts == dict(orientations=584,AB_affine=529,small_choices=2336,
                      affine_choices=68,covector_pairs=68,forced_five_equal=68),counts
print(dict(counts))
print('PASS: all three-saturated grouped profiles excluded.')
