#!/usr/bin/env python3
"""Exact r-polynomial regression for the rank-pair quartic proof."""
from itertools import combinations,product
from functools import lru_cache
from math import comb
from collections import Counter
R=12
one=(1,);zero=()
def trim(a):
    a=list(a)
    while a and not a[-1]:a.pop()
    return tuple(a)
def add(a,b,sgn=1):return trim([(a[i] if i<len(a) else 0)+sgn*(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
def mul(a,b):
    if not a or not b:return zero
    c=[0]*min(R+1,len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b[:len(c)-i]):c[i+j]+=v*w
    return trim(c)
def prod(*aa):
    c=one
    for a in aa:c=mul(c,a)
    return c
@lru_cache(None)
def qpow(n):return tuple(comb(n,k) for k in range(min(n,R)+1))
@lru_cache(None)
def qint(n):return tuple(sum(comb(h,k) for h in range(k,n)) for k in range(min(n-1,R)+1)) if n else zero
@lru_cache(None)
def qb(n,k):
    if not 0<=k<=n:return zero
    if k in (0,n):return one
    return add(qb(n-1,k),mul(qpow(n-k),qb(n-1,k-1)))
@lru_cache(None)
def T(u,l,k):
    if not max(l,k)<=u<=l+k:return zero
    return prod(qb(u,l),qb(l,u-k),qpow((u-l)*(u-k)))
@lru_cache(None)
def det(I,C):
    if not I:return one
    a=zero
    for j,c in enumerate(C):
        x=T(I[0],*c)
        if x:a=add(a,mul(x,det(I[1:],C[:j]+C[j+1:])),(-1)**j)
    return a
def sign(x):
    if not x:return 0
    if all(a>=0 for a in x):return 1
    if all(a<=0 for a in x):return -1
    raise AssertionError(('mixed polynomial sign',x))
def v(l):return prod(qpow(l*(l-1)),(0,)*l+(1,),*(qint(s) for s in range(1,l+1)))
def check(N=12):
    counts=Counter();adj=Counter();bad=Counter()
    for typ in [(1,2),(1,3),(1,1,2)]:
        for I in combinations(range(N+1),len(typ)):
            extended=set(I)|{x+1 for x in I if x+1<=N+1}
            ks=[sorted({k for u in extended for k in range(max(0,u-l),u+1) if T(u,l,k)}) for l in typ]
            for kk in product(*ks):
                if any(typ[j]==typ[j-1] and kk[j]<=kk[j-1] for j in range(1,len(typ))):continue
                C=tuple(zip(typ,kk));D=det(I,C);s=sign(D);counts[typ]+=1
                if not s:continue
                for j,a in enumerate(I):
                    if a+1 in I:continue
                    J=I[:j]+(a+1,)+I[j+1:]
                    E=det(J,C);t=sign(E);adj[typ]+=1
                    if s*t<0:
                        assert typ==(1,3) and I==(a,a+2) and J==(a+1,a+2) and C==((1,a+1),(3,a)),(I,J,C)
                        bad[typ]+=1
                        C2=((2,a),(2,a+1))
                        D2=prod(v(2),v(2),det(I,C2),det(J,C2))
                        D13=prod(v(1),v(3),D,E)
                        assert sign(add(D2,D13))>=0,(a,D2,D13)
    print('sign tests',dict(counts),'adjacent comparisons',dict(adj),'exceptional patterns',dict(bad))
    for a in range(3,101):
        I=(a,a+2);J=(a+1,a+2)
        D2=prod(v(2),v(2),det(I,((2,a),(2,a+1))),det(J,((2,a),(2,a+1))))
        D13=prod(v(1),v(3),det(I,((1,a+1),(3,a))),det(J,((1,a+1),(3,a))))
        assert sign(add(D2,D13))>=0
    print('98 wide exceptional compensation checks passed')
if __name__=='__main__':check()
