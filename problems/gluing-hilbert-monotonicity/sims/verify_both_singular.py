#!/usr/bin/env python3
"""Strengthening: the gluing of two singular curves need not preserve H."""
from verify import certify, A
from math import gcd

p,q=271,14
assert p==67+4*41+40 and q==7*2 and gcd(p,q)==1
V=sorted([7*a for a in A]+[p])
U=sorted([q*a for a in A]+[2*p,3*p])
assert len(set(U))==len(U) and all(x<2*min(U) for x in U)
v=certify(V,5365)
assert v==[1,7,25,55,91,129,167,201,231,249,256,257,257,256,259,262,265,267,269,270,271]
u=certify(U,11542)
assert u==[1,8,32,80,146,220,296,368,432,480,505,513,514,513,515,521,527,532,536,539,541,542,542]
def at(j):
    return 0 if j<0 else v[min(j,len(v)-1)]
assert all(x==at(j)+at(j-1) for j,x in enumerate(u))
assert u[12]==514>513==u[13]
print("PASS: both singular factors; literal glued Hilbert function decreases")
