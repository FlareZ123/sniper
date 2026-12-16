#!/usr/bin/env python3
"""Exact scalar certificate for deficit-eight, nonperfect pair covers.
A cover consists of blocks of size 8+c, positive integer costs c,
whose total cost is at most p; all pairs of q=p+16+e points are covered.
"""
from collections import Counter
from math import comb

CONFIGS = ((0,0), (2,0), (3,0), (2,2))

def penalty(c):
    return 0 if c==0 else 36*c-comb(8+c,2)

def check_arithmetic():
    # p>=56 is excluded analytically; e>=3 by the quadratic at e=3.
    for p in range(1,56):
        assert comb(p+19,2)>36*p
        for e in (1,2):
            S=36*p-comb(p+16+e,2)
            assert S<=(54 if e==1 else 18)
            assert (S>=0)==((10<=p<=29) if e==1 else (13<=p<=24))
        for c in range(2,p+1):
            assert penalty(c)==(c-1)*(56-c)//2
            # c>=4 in the only feasible p range is too expensive.
            if c<=29:
                assert penalty(c)>54 if c>=4 else penalty(c)==(27 if c==2 else 53)

def assess(p,e,unused,c1,c2,intersection):
    q=p+16+e
    a=8+c1 if c1 else 0
    b=8+c2 if c2 else 0
    single=p-unused-c1-c2
    if single<0 or 36*single+comb(a,2)+comb(b,2)<comb(q,2):
        return None
    if not max(0,a+b-q)<=intersection<=min(a,b):
        return None
    atoms=((q-a-b+intersection,0,0),(a-intersection,1,0),
           (b-intersection,0,1),(intersection,1,1))
    required=dominant=0
    for n,z1,z2 in atoms:
        w=z1*max(a-1,0)+z2*max(b-1,0)
        h=max(0,(q-1-w+7)//8)
        required+=n*h
        # A vertex of this type at minimum singleton-degree has row
        # diagonal h+z1+z2-1, and off-diagonal row sum 8h+w-(q-1).
        if h+z1+z2-1>8*h+w-(q-1):
            dominant+=n

    excess=9*single-required
    if excess<0:
        return 'degree'
    if dominant-excess>single+(c1>0)+(c2>0)+1:
        return 'rank'
    return 'unresolved'

def main():
    check_arithmetic()
    for e in (1,2):
        out=Counter()
        for p in range(1,56):
            for unused in (0,1):
                for c1,c2 in CONFIGS:
                    for i in range(12):
                        tag=assess(p,e,unused,c1,c2,i)
                        if tag: out[tag]+=1
        print('slack',e,dict(sorted(out.items())))
        assert out['unresolved']==0
        assert out['degree']==(62 if e==1 else 10)
        assert out['rank']==(10 if e==1 else 2)
    print('PASS: every potentially feasible cost/intersection pattern is impossible')
if __name__=='__main__':main()
