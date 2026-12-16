#!/usr/bin/env python3
"""Exact arithmetic diagnostic for the Agent12 chordal relaxation (1)."""
from math import comb

def relax(n):
    for t in range(2, (n-1)//2+1):
        for p in range(1, t):
            for q in range(p, t-p+1):
                z = t-p-q
                for U in range(n-2*t):
                    for V in range(n-2*t-U):
                        k = n-1-2*t-U-V
                        e = (comb(t,2)+2*p*q+U*(2*q+z)+V*(2*p+z)+U*V
                             +k*max(t-1,z+p+U,z+q+V))
                        yield e,(t,p,q,z,U,V,k)

for n, expected in [(20,95),(21,105),(22,117)]:
    rows=list(relax(n))
    assert max(e for e,_ in rows)==expected
    positive=[(e,p) for e,p in rows if 4*e>n*(n-1)]
    if n==22:
        assert positive==[(117,(7,1,6,0,7,0,0))]
    else:
        assert not positive
    print(n, len(rows), expected, positive)
print("PASS: integer relaxation and unique order-22 profile")
