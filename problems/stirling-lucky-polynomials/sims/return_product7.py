#!/usr/bin/env python3
"""Exact shifted return laws, virtual surplus-height products, harmonic identities."""
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from math import prod
from excursions7 import extension, R
from latent_return7 import height, F, astep, bsteps


def states(m):
    for high in combinations(range(2*m),m):
        w=tuple(int(i in high) for i in range(2*m))
        if all(2*sum(w[:i])<=i for i in range(1,2*m)):
            h=[0]*m;z=0
            for b in w:
                if b:h[z-1]+=1
                else:z+=1
            yield tuple(h)


def rising(a,k):return prod(a+i for i in range(k))


def G(h,d):
    m=len(h);f=h[-1];assert d%2==0
    return Q(2**d*rising(Q(f+1,2),d//2),rising(m,d))*F(h,d)


@lru_cache(None)
def first(h,n,d):
    m=len(h);f=h[-1];mass=m-f
    if not mass:return {m:Q(1)} if m<=n else {}
    maxu=(n-m-mass)//2
    if maxu<0:return {}
    totals=[1]+[0]*maxu;M=0
    for a in h[:-1]:
        totals=[sum(totals[u-v]*extension(a,M+u-v,v) for v in range(u+1)) for u in range(maxu+1)]
        M+=a
    return {m+mass+2*u: Q(totals[u]*R(f+1,mass+u),rising(m,mass+2*u)*rising(Q(m+mass+2*u,2),d//2))/G(h,d) for u in range(maxu+1)}


def delay(R0,j,n,d):
    assert R0>j and j+d>0
    return {R0+2+2*u:Q((j+d)*R(R0-j,u),R(R0+d,u+1)) for u in range((n-R0-2)//2+1)}


def convolution(dist,j,n,d):
    out={}
    for r,p in dist.items():
        for s,q in delay(r,j,n,d).items():out[s]=out.get(s,Q(0))+p*q
    return {k:v for k,v in out.items() if v}


def surplus(h):
    a=height(h)[:-1];f=h[-1]
    for i in range(1,f):a.remove(i)
    return sorted(a)


def run(maxm=7,n=22):
    harmonic=asums=conv=mass=products=moments=0
    for m in range(1,maxm+1):
        for h in states(m):
            a=next(i+1 for i,v in enumerate(h) if v);es=surplus(h);f=h[-1]
            assert all(e<=f+i-1 for i,e in enumerate(es))
            for d in (2,4):
                g=G(h,d)
                if a<m:
                    assert sum(mult*G(z,d) for _,z,mult in bsteps(h))==m*g
                    harmonic+=1
                for j in range(a+1):
                    z=astep(h,j)
                    if a==m and j==m:continue
                    assert G(z,d)/g==Q(m,j+d)
                    asums+=1
                    lhs=first(z,n,d);rhs=convolution(first(h,n,d),j,n,d)
                    assert lhs==rhs,(h,j,d,lhs,rhs)
                    conv+=1;mass+=len(lhs)
                p={f:Q(1)}
                for e in es:p=convolution(p,e,n,d)
                assert p==first(h,n,d),(h,d,p,first(h,n,d))
                products+=1
                if d==4:
                    assert G(h,2)/g==Q(f+2,2)*prod(Q(e+4,e+2) for e in es)
                    moments+=1
    print(f'PASS {harmonic} B harmonic rows, {asums} A ratios, {conv} regularized convolutions, {mass} exact masses, {products} virtual products, {moments} exact moment identities')

if __name__=='__main__':run()
