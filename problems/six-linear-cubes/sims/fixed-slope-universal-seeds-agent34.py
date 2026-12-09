#!/usr/bin/env python3
"""Exact fixed-slope seeds, with complete bad-prime scaling classes."""
from math import comb

A=(1,6,9)
ROWS=[
    (2009,(9,-7,3),(1,105,163)),
    (-190,(-9,-2,1),(1,0,1)),
    (-1484,(-18,-4,2),(0,-6,-8)),
    (-184,(-9,-2,1),(1,6,9)),
    (-22785,(-45,-1,1),(1,3,7)),
    (-22875,(-45,-1,1),(1,-9,-1)),
    (-22965,(-45,-1,1),(1,27,23)),
    (-5256,(-27,-6,3),(1,-18,-23)),
    (-5040,(-27,-6,3),(1,-6,-7)),
    (-4986,(-27,-6,3),(1,0,1)),
]

def valunit(n,p):
    e=0
    while n%p==0:
        e+=1; n//=p
    return e,n

def main():
    seen2=set();seen3=set()
    for N,C,B in ROWS:
        assert all(C) and all((c-b)%2==0 for c,b in zip(C,B))
        assert sum(a*a*c for a,c in zip(A,C))==0
        assert sum(a*c*b for a,c,b in zip(A,C,B))==0
        assert sum(c*(c*c+3*b*b) for c,b in zip(C,B))==4*N
        pairs=[(s,t) for a,c,b in zip(A,C,B) for s,t in [(a,(c+b)//2),(-a,(c-b)//2)]]
        assert [sum(comb(3,k)*a**k*b**(3-k) for a,b in pairs) for k in range(4)]==[N,0,0,0]
        e,u=valunit(N,2);seen2.add(e%3)
        e,u=valunit(N,3);seen3.add((e%3,min(u%9,(-u)%9)))
    assert seen2=={0,1,2}
    assert seen3=={(e,u) for e in range(3) for u in (1,2,4)}
    print('PASS: 10 exact identities, 3 binary and 9 ternary cube classes')

if __name__=='__main__':
    main()
