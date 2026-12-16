#!/usr/bin/env python3
"""Explicit sharp witness family for unbounded minimum odd-cut repair gap."""
from rigid_pairs148 import expand


def family(r):
    assert r >= 2 and r % 2 == 0
    a, u, v = 0, 2*r, 2*r+1
    J = [(i,j) for i in range(r) for j in range(r,2*r)] + [(a,u),(u,v)]
    P = [(a,v,1)]
    z = (1-r//2) % 2
    y = (r//2+1+z) % 2
    bits = [int(i==a) for i,j in J[:-2]] + [z,y,z]
    n,E,Z,W,parity = expand(2*r+2,J,P,bits)
    assert parity == 0
    assert all(W[i]!=W[j] for i,j in E)
    defects = sum((W[i]//2)%2 == (W[j]//2)%2 for i,j in J)
    assert defects == r
    return n,len(E),defects


if __name__ == '__main__':
    for r in range(2,202,2):
        n,m,d = family(r)
        assert (n,m,d)==(2*r+8,r*r+10,r)
    print('100 literal witness families passed; r=200:', family(200))
