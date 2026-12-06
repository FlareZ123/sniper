#!/usr/bin/env python3
"""Exact finite-field checks for quartic-F7-agent37.md; no third-party dependencies."""
from itertools import product
p=7
def inv(a): return pow(a,-1,p)
def perm(vals): return len(set(x%p for x in vals))==p
assert [b for b in range(p) if perm(t**4+b*t for t in range(p))]==[3,4]
assert not any(perm(t**3+a*t for t in range(p)) for a in range(p))
assert [(s,a) for s,a in product(range(p),repeat=2) if (s*s+2*s*a+3*a*a)%p==0]==[(0,0)]
count=0
for H,B,C,D in product(range(p),repeat=4):
    if H==0: continue
    actual=perm(H*t**4+B*t**3+C*t*t+D*t for t in range(p))
    pred=(8*H*C-3*B*B)%p==0 and (D-B**3*inv(16*H*H))%p in [(3*H)%p,(-3*H)%p]
    assert actual==pred,(H,B,C,D)
    count+=1
print("PASS",count,"genuine quartics; depressed cubics and anisotropic form")
