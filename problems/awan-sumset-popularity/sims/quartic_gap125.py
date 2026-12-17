#!/usr/bin/env python3
"""Exact bounded-height replay for the gap-resultant reduction, not all-height Thue search."""
from collections import defaultdict
from itertools import combinations
from math import gcd, isqrt
from random import Random
import argparse


def f(x):
    return x**4 - 10*x*x


def data(r, s):
    k = gcd(r, s)
    R, S = r//k, s//k
    A, B = R*(r*r-5), S*(s*s-5)
    C = R*B**3-S*A**3
    assert C != 0
    return R, S, A, B, C


def verify(x, y, z, w):
    assert x > z >= w > y >= 5 and all(a % 2 for a in (x,y,z,w))
    assert f(x)+f(y) == f(z)+f(w)
    r, s = (x-z)//2, (w-y)//2
    assert 0 < r < s
    m, n = (x+z)//2, (w+y)//2
    d = gcd(m,n)
    u,v = m//d,n//d
    R,S,A,B,C=data(r,s)
    K,L=R*u**3-S*v**3, B*v-A*u
    assert K and d*d*K == L and C % K == 0
    assert gcd(u,v) == 1 and L//K == d*d
    assert (d*u+r,d*v-s,d*u-r,d*v+s) == (x,y,z,w)
    return r,s,K,C


def bounded(H,T):
    table = defaultdict(list)
    count=0
    for r in range(1,T+1):
        for lo in range(5,H-2*r+1,2):
            hi=lo+2*r
            m=lo+r
            diff=f(hi)-f(lo)
            assert diff == 8*r*m*(m*m+r*r-5)
            table[diff].append((lo,hi))
            count += 1
    hits=[]
    for chords in table.values():
        if len(chords)<2: continue
        for (lo,hi),(lo2,hi2) in combinations(sorted(chords),2):
            if hi<=lo2:
                c=(hi2,lo,lo2,hi)
                verify(*c)
                hits.append(c)
    assert len(set(hits)) == len(hits)
    return count,sorted(hits)


def scalars():
    rng=Random(1256557)
    for _ in range(10000):
        R,S,A,B,u,v=(rng.randint(-1000,1000) for _ in range(6))
        K=R*u**3-S*v**3
        C=R*B**3-S*A**3
        delta=(A*u-B*v)*((A*u)**2+A*u*B*v+(B*v)**2)
        assert C*v**3 == A**3*K-R*delta
        assert C*u**3 == B**3*K-S*delta
    for s in range(2,501):
        for r in range(1,s):
            R,S,A,B,C=data(r,s)
            assert 0<C<=2*s**10
    # Credited A18 Pell family.
    S,R=38,17
    for _ in range(24):
        assert S*S-5*R*R == -1
        pairs=sorted([sorted([2*S-R,3*R+S],reverse=True),
                      sorted([2*S+R,3*R-S],reverse=True)],reverse=True)
        (x,y),(z,w)=pairs
        verify(x,y,z,w)
        S,R=9*S+20*R,4*S+9*R


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--height',type=int,default=20001)
    p.add_argument('--gap',type=int,default=40)
    a=p.parse_args()
    scalars()
    count,hits=bounded(a.height,a.gap)
    print('scalar/resultant checks PASS; gap chords',count,'collisions',len(hits))
    for c in hits[:20]: print(c,verify(*c)[:2])
