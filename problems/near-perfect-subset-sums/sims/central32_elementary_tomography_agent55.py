#!/usr/bin/env python3
"""Exact lift of canonical signed C21 count matrices to C3^2 x C7."""
from collections import defaultdict
from itertools import product
import sys

# Input lines: 21 counts, in column z then row u order.
G = defaultdict(set)
for line in sys.stdin:
    if not line.strip():
        continue
    x = tuple(map(int, line.split()))
    assert len(x) == 21
    c = tuple(sum(x[3*z:3*z+3]) for z in range(7))
    G[c].add(x)
assert len(G) == 28 and sum(map(len, G.values())) == 161
U = list(product(range(3), repeat=2))
forms = [(1,0),(0,1),(1,1),(1,2)]
# First points include the exceptional zero fibres, which speed up rejection.
points = [(z,x,y) for z in range(7) for x,y in U]
points.sort(key=lambda t: (0 if t[1:]==(0,0) and t[0] in (1,2,4) else 1,t))
cnt = valid = 0
for c, profiles in sorted(G.items()):
    tables = [ [tuple(a[3*z+(f*x+g*y)%3] for z,x,y in points)
                 for a in sorted(profiles)] for f,g in forms ]
    lo = [c[z] for z,x,y in points]
    hi = [c[z] + 3*(5 if (z,x,y)==(0,0,0) else
                    0 if (x,y)==(0,0) and z in (1,2,4) else 1)
          for z,x,y in points]
    for a,b,d,e in product(*tables):
        cnt += 1
        for i in range(len(points)):
            t = a[i]+b[i]+d[i]+e[i]
            if t < lo[i] or t > hi[i] or (t-lo[i])%3:
                break
        else:
            valid += 1
            print('possible lift:', tuple((a[i]+b[i]+d[i]+e[i]-lo[i])//3
                                         for i in range(len(points))))
print('quadruples',cnt,'valid',valid)
assert cnt==1821475 and valid==0
print('PASS: no exceptional elementary signed lift')
