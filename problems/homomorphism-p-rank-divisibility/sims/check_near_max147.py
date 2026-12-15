#!/usr/bin/env python3
"""Scalar diagnostics and explicit witnesses; not an ambient dimension search."""
from itertools import combinations_with_replacement
from math import comb
from check_triangular147 import M, gain, shifted_max

def mac(b,d):
    out=0
    for k in range(d,0,-1):
        if not b: break
        n=k
        while comb(n+1,k)<=b: n+=1
        b-=comb(n,k)
        out+=comb(n+1,k+1)
    assert b==0
    return out

def main():
    a3=list(combinations_with_replacement(range(3),2))
    a4=list(combinations_with_replacement(range(4),2))
    w9=a3+[(3,3),(0,3),(1,3)]
    cases=[
        (4,a3+[(3,3)],{(2,2):-1,(3,3):-1},(7,11,2,9)),
        (4,w9,{},(9,16,4,12)),
        (5,w9+[(4,4)],{(2,2):-1,(3,3):-1,(4,4):-1},(10,17,2,15)),
        (5,a4+[(4,4),(0,4)],{(3,3):-1},(12,23,4,19)),
    ]
    for n,a,Q,out in cases:
        assert gain(n,a,Q)==out,(n,out,gain(n,a,Q))
    f=[0,1,2,3,4,6,8,10,11,14,17]
    for r in range(1,11):
        assert max(f[b]+mac(r-b,3) for b in range(1,r+1))==f[r]
    assert max(f[b]+mac(11-b,3) for b in range(1,11))==18
    assert shifted_max(3)==8 and M(5)==7
    checks=0
    for a,m,k0 in [(12,9,6),(15,10,8),(19,12,10)]:
        for q in range(1,10001):
            b=2*q+m-1
            assert M(b+2)-M(b)<=2*q+7
            if a==12 and q==1: ell=5
            elif a==19 and q in (1,2): ell=10-q
            else: ell=3
            assert M(b)<q*q+2*ell*q+a,(a,m,q)
            checks+=1
        for e in [1,2]:
            for q in range(k0-e,k0-e+10000):
                b=2*q+m-1
                assert M(b+2)-M(b)<=2*q+2*e+1
                assert M(b)<q*q+2*e*q+a,(a,m,e,q)
                checks+=1
    print(f'PASS: 4 explicit root-map witnesses, complete finite shadow budgets, {checks} arithmetic diagnostic points')

if __name__=='__main__': main()
