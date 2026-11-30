#!/usr/bin/env python3
"""Exact sufficient obstruction for balanced affine four-row groups."""
from math import comb

def leading_degrees(n):
    h = (n + 1).bit_length() - 1
    return [n-m for m in range(n+1) if m.bit_count() == h]

def obstruction(n,g):
    assert 0 <= 4*g <= n
    s=n-4*g
    degrees=leading_degrees(n)
    for u in range(min(g,s//2)+1):
        for v in range((s-2*u)//2+1):
            for w in range(s-2*u-2*v+1):
                j=4*u+2*v+w
                b=2*g-2*u
                if sum(comb(b,k-j) for k in degrees if 0<=k-j<=b)%2:
                    return False
    return True

if __name__ == "__main__":
    expected=[n for n in range(32,48) if n!=35]
    got=[n for n in range(32,48) if obstruction(n,n//4)]
    assert got==expected, (got,expected)
    assert all(obstruction(n,10) for n in (42,44,45,46))
    for n in range(32,48):
        print(n,[g for g in range(n//4+1) if obstruction(n,g)])
