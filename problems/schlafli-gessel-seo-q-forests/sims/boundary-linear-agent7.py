#!/usr/bin/env python3
"""Exact replay of the one-consecutive-side linear-b theorem.
The direct calculation expands the original product and signed permutations.
The independent expression uses the boundary Vandermonde and suffix shifts.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import comb, prod
from random import Random


def qi(n,q):
    return sum(q**k for k in range(n))


def dual_moment(n,x,T,q):
    p,d=(1,0) if n==0 else (x,0)
    for k in range(1,n):
        f=x+T*qi(k,q)
        d=d*f+p*(qi(n,q)-qi(k,q))
        p*=f
    return p,d


def direct(N,x,T,q):
    m=len(N)
    M={n+j:dual_moment(n+j,x,T,q) for n in N for j in range(m)}
    D0=D1=0
    for p in permutations(range(m)):
        a,b=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m)),0
        for i,j in enumerate(p):
            c,d=M[N[i]+j]
            a,b=a*c,b*c+a*d
        D0+=a; D1+=b
    return D0,D1


def vand(N,q):
    return prod(qi(v,q)-qi(u,q) for i,u in enumerate(N) for v in N[i+1:])


def prediction(N,x,T,q):
    m=len(N); c=comb(m,2); M=prod(dual_moment(n,x,T,q)[0] for n in N)
    V=vand(N,q)
    Vshift=[vand(N[:i]+(n+1,)+N[i+1:],q) for i,n in enumerate(N)]
    assert all(sum(Vshift[k:])>=qi(m-k,q)*V for k in range(m))
    R=[sum(Q(qi(n,q)-qi(k,q),x+T*qi(k,q)) for k in range(1,n)) for n in N]
    W=[-1 if n==0 else sum(Q(x+T*qi(n,q),x+T*qi(k,q)) for k in range(1,n)) for n in N]
    lead=q**comb(m,3)*T**c
    correction=(q-1)*sum(qi(h,q) for j in range(m) for h in range(1,j+1))*V+sum(w*(v-V) for w,v in zip(W,Vshift))
    return M*lead*V,M*q**comb(m,3)*T**(c-1)*(T*V*sum(R)+correction)


def run():
    rng=Random(7120261201); count=0
    for m in range(2,8):
        for k in range(20):
            N=tuple(sorted(rng.sample(range(0,m+8),m)))
            if k%3==0: N=(0,)+tuple(n for n in N[1:])
            q=rng.randrange(1,5); x=rng.randrange(1,5); T=rng.randrange(1,7)
            assert direct(N,x,T,q)==prediction(N,x,T,q), (N,x,T,q)
            count+=1
    print(f'PASS {count} exact direct determinant / Vandermonde comparisons')

if __name__=='__main__': run()
