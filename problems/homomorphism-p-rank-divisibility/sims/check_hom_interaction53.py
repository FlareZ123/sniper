#!/usr/bin/env python3
"""Exact arithmetic diagnostics for mixed-prime hom interaction thresholds.
Tests formal-leading-coefficient lift and actual scalar witness count formulas.
Randomly lifted subgroup coefficients are arithmetic tests, not asserted groups.
"""
from itertools import combinations
from functools import lru_cache
from math import gcd, prod, factorial
from random import Random


def subsets(s):
    t=s
    while True:
        yield t
        if not t:return
        t=(t-1)&s


@lru_cache(None)
def partitions(s):
    if not s:return ((),)
    b=s&-s
    return tuple((b|t,)+p for t in subsets(s^b) for p in partitions(s^b^t))


def logtop(n,N):
    return sum((-1)**(len(p)-1)*factorial(len(p)-1)*prod(N[b] for b in p)
               for p in partitions((1<<n)-1))


def vp(x,l,k):
    for i in range(k):
        if x%l:return i
        x//=l
    return k


def homs(Q,N,m):
    x=[prod(Q[i]-1 for i in range(len(Q)) if s>>i&1)
       for s in range(1<<len(Q))]
    return [sum(x[t]*N[t] for t in subsets(s))%m for s in range(len(x))]


def interaction(h,s,m):
    a=1
    for t in subsets(s):
        a=a*(h[t] if (s.bit_count()-t.bit_count())%2==0 else pow(h[t],-1,m))%m
    return a


def order_mod(q,r):
    y,f=q%r,1
    while y!=1:y=y*q%r;f+=1
    return f


if __name__=='__main__':
    rng=Random(53161209)
    shared=edge=leading=isolated=singleton=0
    for l,P in [(2,[3,5,7,11,13,17]),(3,[7,13,19,31,37,43]),
                (5,[11,31,41,61,71,101]),(7,[29,43,71,113,127,197])]:
        for n in range(2,6):
            for Q in combinations(P,n):
                T=(1<<n)-1
                a=sum(vp(q-1,l,100) for q in Q)
                k=a+7;m=l**k
                # Shared foreign scalar: exact n_S=s for every nonempty S.
                for d in (1,2,3,4):
                    for u in (1,l+1):
                        s=1+l**d*u
                        N=[1]+[s]*T
                        R=interaction(homs(Q,N,m),T,m)
                        assert vp(R-1,l,k)==a+d
                        shared+=1
                if l!=2:
                    # Edge scalar for residue 2, n_S=s^(edges touching S).
                    for E in [[(i,i+1) for i in range(n-1)],[(0,i) for i in range(1,n)]]:
                        s=2
                        N=[s**sum(bool(t&((1<<i)|(1<<j))) for i,j in E)
                           for t in range(T+1)]
                        assert logtop(n,N)%l!=0
                        R=interaction(homs(Q,N,m),T,m)
                        assert vp(R-1,l,k)==a
                        edge+=1
                # Lift arbitrary integer coefficients to prescribed leading
                # valuation c <= min v_l(q_i-1); c<min gives equality.
                d=min(vp(q-1,l,100) for q in Q)
                for c in range(d+1):
                    for _ in range(3):
                        N=[1]+[rng.randrange(m) for t in range(T)]
                        lam=logtop(n,N)
                        N[T]=(N[T]+l**c-lam)%m
                        assert vp(logtop(n,N),l,k)==c
                        R=interaction(homs(Q,N,m),T,m)
                        assert vp(R-1,l,k)>=a+c
                        if c<d:assert vp(R-1,l,k)==a+c
                        leading+=1
    # Literal earlier induced triple: bit order 7,3,5. It is squarefree,
    # all primes odd, only the directed 7->3 order is odd.
    Q=[7,3,5];N=[1,2801,123970,91385,194481,194481,0,0]
    h=homs(Q,N,2**12);R=interaction(h,7,2**12)
    assert vp(R-1,2,12)==4
    print('literal squarefree triple R mod 4096:',R,'valuation',vp(R-1,2,12))
    # q=3 mod4 singleton: foreign scalar ratio has valuation two, while
    # q is outside 1 mod4. Count generated subgroup exactly at all tests.
    for q in [3,7,11,19,23,31]:
        for k in range(2,10):
            m=2**k;s=3
            a=q%m;b=(1+(q-1)*s)*pow(a,-1,m)%m
            reach={1}
            for x in [a,b]:
                powset={pow(x,j,m) for j in range(m)}
                reach={r*t%m for r in reach for t in powset}
            assert reach==set(range(1,m,2))
            singleton+=1
    # CRT powers isolate every principal-unit coordinate, not just the top.
    for M,fac in [(72,[(2,3),(3,2)]),(675,[(3,3),(5,2)]),(420,[(2,2),(3,1),(5,1),(7,1)])]:
        for l,k in fac:
            a=l**k;b=M//a;E=b*pow(b,-1,a)%M
            for u in range(1,M):
                if gcd(u,M)!=1 or any(u%p!=1 for p,j in fac):continue
                z=pow(u,E,M)
                assert z%a==u%a and z%b==1%b
                isolated+=1
    print('shared, edge, leading, singleton, CRT checks:',shared,edge,leading,singleton,isolated,'PASS')
