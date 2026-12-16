#!/usr/bin/env python3
"""Exact integer certificate for the uniform-matroid 176-exception threshold."""
from math import comb
for b in range(177):
    for r in range(b+1):
        assert comb(b,r)*45**r*20**(b-r)<=64**b,(b,r)
b=177
bad=[r for r in range(b+1)
     if comb(b,r)*45**r*20**(b-r)>64**b]
assert bad==[122,123],bad
print("PASS: all ranks for 0<=b<=176, sharp failure of this universal comparison at b=177, r=122,123")
