#!/usr/bin/env python3
"""Additional bounded slice checks for the exact small-excess theorem.
Dependency: book3_section_hull.py blob ffab4375fc8e155779d36b234a0d46e805ce9814.
All inequalities use integers and exact fractions; no floating point.
"""
from book3_section_hull import verify, T, g

nodes = 0
for k in range(6,37):
    c = verify(k, 5, 100, relax=True)
    nodes += c
    print(f'PASS k={k} t<=5 delta<=100: {c} nodes', flush=True)
for k,cap in [(5,32),(6,100)]:
    for t in range(6):
        for h in range(cap-t+1):
            if h <= (0 if t == 0 else 2):
                continue
            need = h+1-g(4,T(4)+t+h)
            assert need>0 and h**h < k**(k*need), (k,t,h,need)
print(f'PASS {nodes} interval nodes; all exact entropy exclusions')
