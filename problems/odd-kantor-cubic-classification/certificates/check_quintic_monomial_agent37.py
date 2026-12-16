#!/usr/bin/env python3
"""Finite supporting checks, not a proof of all fields."""
from itertools import product
for p in (11,19,29,31,59):
    vals=[(t,t*t%p,t**3%p,t**5%p) for t in range(p)]
    found=[]
    for a,b,c in product(range(p),repeat=3):
        if len({(w+a*z+b*y+c*x)%p for x,y,z,w in vals})==p:
            found.append((a,b,c))
    want=[] if p%5==1 else [(0,0,0)]
    assert found==want,(p,found)
    print(p,found)
print("PASS")
