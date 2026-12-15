#!/usr/bin/env python3
"""Exact arithmetic checks for the weighted-template theorem (not graph enumeration)."""
from fractions import Fraction as F
from itertools import product
from math import isqrt

U = F(2501, 20000)
gap = 8 - 1/U
assert gap == F(8, 2501)
assert F(2, 15) > U
assert gap < F(1, 312)
assert F(1, 6) > gap

# Hadamard on the augmented (d+1)-by-(d+1) sign matrix.
for d in range(1, 10):
    assert (d+1)**(d+1) < 196**2 * 4**d
assert 9**9 < 77**2 * 4**8
assert 48**3 * 7 < 14**2 * 4**6
assert 4 * 76 == 304 < 1/gap
assert 24 * 13 == 312 < 1/gap

# Every admissible (k,h) with k<=14 is minimal, small residual,
# or one of the two remaining cases.
residual = []
for k in range(2, 15):
    for h in range(min(k, 7)+1):
        if k+h < 16 or k+h == 16 or k-h <= 9:
            continue
        residual.append((k,h,k-h))
assert residual == [(14,3,11),(14,4,10)]
for f,h,q_min in [(10,4,4),(11,3,8)]:
    lo = 1/U-h
    assert F(f,3)+F(q_min-1,6) < lo
    assert F(f,3)+F(q_min,6) >= lo

# Selected independent pair rows: tree s vertices, j=s-1, factor s;
# odd unicyclic s vertices, j=s, factor 2. Exhaust all component
# decompositions for j=2 and j=5. The nonmatching factor is <=24.
def decompositions(j):
    if j == 0:
        yield (1, True)
        return
    for s in range(2, j+2):
        for factor, matching in decompositions(j-(s-1)):
            yield s*factor, matching and s==2
    for s in range(3, j+1):
        for factor, matching in decompositions(j-s):
            yield 2*factor, False
for j in (2,5):
    rows = list(decompositions(j))
    assert max(a for a,_ in rows) == 2**j
    assert max(a for a,match in rows if not match) <= 3*2**(j-2)
assert max(a for a,match in decompositions(5) if not match) == 24

# All 4 signed / 3 binary rows obey the shifted Hadamard norm.
top = 1+4*F(3,2)*F(2,5)**2+3*4*F(1,2)**2
assert top == F(124,25)
norms = []
for a in product((-1,0,1), repeat=4):
    if a.count(-1)>1:
        continue
    for b in product((0,1), repeat=3):
        norms.append(1+F(3,2)*sum((F(t)-F(2,5))**2 for t in a)
                     +4*sum((F(t)-F(1,2))**2 for t in b))
assert max(norms) == F(214,25)
bound2 = top * max(norms)**7 / 324
assert bound2 < 228**2
assert isqrt(bound2.numerator//bound2.denominator) == 227
assert 227 < 1/gap
print("PASS: exact narrow-window, all k<=14 cases, determinant bounds (304,312,227), shifted rows",len(norms))
