#!/usr/bin/env python3
"""Exact category-upper-bound replay for the slice potential proof.
Checks rational sample points and every endpoint of the affine regimes;
endpoint checks certify the continuum inequalities.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
S=F(1,2)


def categories(a,side):
    u=S-a
    if side==0:
        y=2*a-S; z=S-y; rr=3*a-2*S
        return [(3,rr),(2,u),(1,y),(0,z),(-1,a)]
    y=S/2
    return [(3,u),(1,y),(-1,a)]


def verify(a,side,K):
    cats=categories(a,side); n=0
    for k in range(2, 2*K//(K-3)+2):
        if k==2: continue
        if 3*k<=K*(k-2): continue
        for seq in combinations_with_replacement(cats,k):
            f=sum(x[0] for x in seq)
            if f>K*(k-2):
                assert sum(x[1] for x in seq)<=S,(a,K,k,seq)
                n+=1
    for l in range(3, 2*K//(K-3)+2):
        if 3*l-2<=K*(l-2): continue
        for seq in combinations_with_replacement(cats,l):
            f=sum(x[0] for x in seq)-2
            if f>K*(l-2):
                assert sum(x[1] for x in seq)<=a,(a,K,l,seq)
                n+=1
    return n


def main():
    cases=0
    for lo,hi,side,K in [(F(1,3),F(5,14),0,4),(F(5,14),F(3,8),0,5),(F(3,8),F(1,2),1,5)]:
        for a in [lo,hi]+[lo+(hi-lo)*F(i,100) for i in range(1,100)]:
            cases+=verify(a,side,K)
    print(f'{cases} exact affine category inequalities; three regimes certified by endpoints')


if __name__=='__main__': main()
