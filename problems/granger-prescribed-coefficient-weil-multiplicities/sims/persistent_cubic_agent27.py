#!/usr/bin/env python3
"""Exact arithmetic diagnostic for persistent_cubic_agent27.md; stdlib only."""
from math import isqrt

p = 7
A = [sum((x**3+x)%p == i for x in range(p)) for i in range(p)]
B = [sum(2*(x**3+x)%p == i for x in range(p)) for i in range(p)]
assert A == [1,0,2,1,1,2,0]
assert B == [1,1,0,2,2,0,1]
C = [sum(A[i]*A[(j-i)%p] for i in range(p)) for j in range(p)]
assert C == [11,5,8,6,6,8,5]
red = [v-C[-1] for v in C[:-1]]
assert red == [6,0,3,1,1,3]
assert any(v%7 for v in red)
for ell,z,expected in [(71,45,(10,38,1,67,1,70)),
                       (197,104,(152,63,27,1,196,1))]:
    assert all(ell%d for d in range(2,isqrt(ell)+1))
    assert pow(z,7,ell)==1 and z!=1
    a = sum(v*pow(z,i,ell) for i,v in enumerate(A))%ell
    b = sum(v*pow(z,i,ell) for i,v in enumerate(B))%ell
    da,db=(a*a-28)%ell,(b*b-28)%ell
    actual=(a,b,da,db,pow(da,(ell-1)//2,ell),pow(db,(ell-1)//2,ell))
    assert actual==expected
    print(ell,z,*actual)
print("PASS: both value distributions, cyclotomic convolution, two prime-field splitting certificates")
