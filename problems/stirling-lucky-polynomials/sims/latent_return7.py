#!/usr/bin/env python3
"""Exact diagnostics for primitive harmonic drift and latent-return convolution.
Uses arbitrary-height vector identity to evaluate first-hit distributions.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import prod, factorial
from excursions7 import extension, R


def states(m):
    for high in combinations(range(2*m),m):
        w=tuple(int(i in high) for i in range(2*m))
        if all(sum(w[:i])*2<i for i in range(1,2*m)):
            h=[0]*m; z=0
            for b in w:
                if b==0:z+=1
                else:h[z-1]+=1
            yield tuple(h)


def height(h):
    s=0;d=[]
    for i,b in enumerate(h,1):s+=b;d.append(i-s)
    return d


def F(h,delta=0):
    return prod(Q(i+delta,d+delta) for i,d in enumerate(height(h)[:-1],1))


def astep(h,j):
    a=[0]+list(h);a[j]+=1;return tuple(a)


def bsteps(h):
    a=next(i for i,v in enumerate(h) if v)
    for s in range(a,len(h)):
        v=[0]+list(h);v[a+1]-=1;v[s+1]+=2
        yield s+1,tuple(v),h[s]+(s>a)


def V(h):
    return [sum((Q(1,d)-Q(1,i) for i,d in enumerate(height(h)[:k],1)),Q(0)) for k in range(len(h))]


def H(m):return sum((Q(1,i) for i in range(1,m+1)),Q(0))


@lru_cache(None)
def first(h,n):
    """Harmonic distribution of first mountain order, restricted to <=n."""
    m=len(h);f=h[-1];mass=m-f
    if not mass:return {m:Q(1)} if m<=n else {}
    maxu=(n-m-mass)//2
    if maxu<0:return {}
    totals=[1]+[0]*maxu;M=0
    for a in h[:-1]:
        totals=[sum(totals[u-v]*extension(a,M+u-v,v) for v in range(u+1)) for u in range(maxu+1)]
        M+=a
    f0=F(h)
    return {m+mass+2*u: Q(totals[u]*R(f+1,mass+u),prod(range(m,m+mass+2*u)))/f0 for u in range(maxu+1)}


def delay(R0,j,n):
    if R0==j:return {R0+1:Q(1)} if R0+1<=n else {}
    return {R0+2+2*u:Q(j*R(R0-j,u),R(R0,u+1)) for u in range((n-R0-2)//2+1)}


def run(maxm=7,n=22):
    cuts=drifts=identities=transforms=0
    for m in range(1,maxm+1):
        for h in states(m):
            a=next(i+1 for i,v in enumerate(h) if v)
            v=V(h);f0=F(h);pr=[]
            for s,z,mult in bsteps(h):pr.append((s,z,Q(mult,m)*F(z)/f0))
            assert sum(p for _,_,p in pr)==1
            for i in range(m):
                lhs=sum(p*V(z)[i+1] for _,z,p in pr)-v[i]
                rhs=Q(0) if i<a else prod(Q(d,d+2) for d in height(h)[a-1:i])/a-Q(1,i+1)
                assert lhs==rhs,(h,i,lhs,rhs)
                assert lhs<=0
                cuts+=1
            phi=lambda z:sum(V(z))+n*V(z)[-1]
            assert sum(p*phi(z) for _,z,p in pr)-phi(h)<=-(H(m)-H(a))
            drifts+=1
            for j in range(1,a+1):
                z=astep(h,j)
                assert phi(z)-phi(h)<=2*Q(n,j)
                if a==m and j==m:
                    assert first(z,n)=={m+1:Q(1)}
                    continue
                lhs=first(z,n);rhs={}
                for rr,p in first(h,n).items():
                    for ss,q in delay(rr,j,n).items():rhs[ss]=rhs.get(ss,Q(0))+p*q
                lhs={k:v for k,v in lhs.items() if v};rhs={k:v for k,v in rhs.items() if v}
                assert lhs==rhs,(h,j,lhs,rhs)
                identities+=1;transforms+=len(lhs)
    print(f'PASS {cuts} cut drift equalities, {drifts} potential drift inequalities, {identities} latent-return convolutions, {transforms} exact first-hit masses')


if __name__=='__main__':run()
