#!/usr/bin/env python3
"""Exact rational certificate checker for the augmented profile theorem.
No external libraries or floating-point optimizer needed.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb

BONUSES = {
    16: {(4,5): F(1)},
    17: {(4,3): F(2), (4,5): F(1,2)},
    18: {(3,5): F(2), (4,3): F(3), (4,5): F(1,2)},
    19: {(3,5): F(2), (4,4): F(2), (4,6): F(1,2), (5,4): F(1,2)},
}

def obstruction_profiles(d):
    """a,b singleton counts; u,v residual transversal numbers; e residual edges."""
    for a in range(2,d):
        for b in range(1,d):
            if a*b+2*a+2*b+3 > d-2:
                break
            for u in range(2,d):
                if a*b+2*a+b*u+u+1 > d-2:
                    break
                for v in range(2,d):
                    fixed=a*b+a*v+b*u
                    if fixed+u+v-1 > d-2:
                        break
                    for e in range(u+v-1,min(u*v,d-1-fixed)):
                        yield a,b,u,v,e

def augmented_profiles(a,b,u,v,e):
    x,y=b+v,a-1+u
    if e==u+v-1:
        return Counter({(x+s,y+t):comb(u+s-1,s)*comb(v+t-1,t)
                        for s in range(v) for t in range(u)})
    X,Y=b+e-u+1,a+e-v
    return Counter([(x,y),(X,y+1),(x+1,Y),(X+1,Y+1)])

def check(d,bonuses):
    assert all(0<=x<=d+1 and 0<=y<=d+1 and w>=0 for (x,y),w in bonuses.items())
    @lru_cache(None)
    def P(x,y):
        if x>d+1 or y>d+1:
            return F(0)
        ordinary=d-x*(y+1) if x else 0
        return max(F(0),F(ordinary),bonuses.get((x,y),F(0)),P(x+1,y)+P(x,y+1))
    weights=[((x+1)*(y+2)-1,comb(x+y,x)) for x in range(d) for y in range(d)
             if (x+1)*(y+2)-1<=d]
    optimum=sum((d-w)*count for w,count in weights)
    n=sum(count for w,count in weights)
    cost=sum(w*count for w,count in weights)
    assert P(0,0)==optimum==d*n-cost,(d,P(0,0),optimum)
    profiles=list(obstruction_profiles(d))
    for a,b,u,v,e in profiles:
        m=a*b+a*v+b*u+e
        available=sum(P(*xy)*count for xy,count in augmented_profiles(a,b,u,v,e).items())
        assert available>=d-m,(d,(a,b,u,v,e),available,d-m)
    print(f'd={d}: {len(profiles)} obstruction profiles, potential={optimum}, n={n}, T(n)={cost}')

if __name__=='__main__':
    for d,bonuses in BONUSES.items():
        check(d,bonuses)
