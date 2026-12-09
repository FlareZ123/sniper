#!/usr/bin/env python3
"""Exact Gaussian-rational regression for the graph/product error bounds.

No finite test is used to prove the asymptotic theorem.  Default covers every
labelled graph on <=5 vertices without isolates and 512 seeded larger graphs.
Use --full-six to include every labelled graph on six vertices as well.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial, prod
import random
import sys

ZERO = (Q(0), Q(0))
ONE = (Q(1), Q(0))

def add(a,b): return (a[0]+b[0], a[1]+b[1])
def sub(a,b): return (a[0]-b[0], a[1]-b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
def norm2(a): return a[0]*a[0]+a[1]*a[1]

def powers(a,n):
    p=[ONE]
    for _ in range(n): p.append(mul(p[-1],a))
    return p


def test(n, es, points):
    adj=[0]*n
    for u,v in es:
        adj[u]|=1<<v; adj[v]|=1<<u
    if not all(adj): return False
    independent=[True]*(1<<n)
    for J in range(1,1<<n):
        bit=J&-J; v=bit.bit_length()-1; K=J^bit
        independent[J]=independent[K] and not (adj[v]&K)
    I=max((J for J in range(1<<n) if independent[J]),key=int.bit_count)
    k=I.bit_count(); C=((1<<n)-1)^I; s=C.bit_count()
    cv=[v for v in range(n) if C>>v&1]
    iv=[i for i in range(n) if I>>i&1]
    w=[(adj[v]&I).bit_count()-1 for v in cv]
    assert min(w,default=0)>=0
    d=[(adj[i]&C).bit_count() for i in iv]
    ec=sum((C>>u&1) and (C>>v&1) for u,v in es)
    surplus=len(es)-k
    assert surplus==ec+sum(x-1 for x in d)
    pair_sum=sum(comb(x,2) for x in d)
    assert 2*pair_sum<=s*sum(x-1 for x in d)
    p=[sum(adj[i]==1<<v for i in iv) for v in cv]
    assert sum(wj+1-pj for wj,pj in zip(w,p))==sum(x for x in d if x>=2)<=2*surplus
    submasks=[]; J=C
    while True:
        if independent[J]:
            nbr=0
            for v in cv:
                if J>>v&1:nbr|=adj[v]&I
            j=J.bit_count(); neigh=nbr.bit_count(); W=neigh-j
            assert W>=0
            hits=[(adj[i]&J).bit_count() for i in iv]
            overlap=sum(max(0,x-1) for x in hits)
            assert sum(w[q] for q,v in enumerate(cv) if J>>v&1)==W+overlap
            assert overlap<=sum(comb(x,2) for x in hits)
            assert W>=sum(p[q]-1 for q,v in enumerate(cv) if J>>v&1)
            submasks.append((j,W))
        if J==0:break
        J=(J-1)&C
    histogram=[0]*(k+1)
    for J,good in enumerate(independent):
        if good: histogram[J.bit_count()]+=1
    for z,q,b in points:
        y=sub(ONE,z)
        assert norm2(z)==q*q and norm2(y)==b*b and 0<b<=1
        zp=powers(z,k+s); yp=powers(y,k)
        F=ZERO
        for j,W in submasks: F=add(F,mul(zp[j],yp[W]))
        direct=ZERO
        for j,number in enumerate(histogram):
            term=mul(zp[j],yp[k-j]); direct=add(direct,(number*term[0],number*term[1]))
        assert F==direct
        P=ONE
        for a in w: P=mul(P,add(ONE,mul(z,yp[a])))
        err=norm2(sub(F,P))
        assert norm2(P)>0 # q<1 implies each factor nonzero.
        if s<2: assert err==0
        else:
            bound=(1+q)**(s-2)*q*q*(ec+q*pair_sum)
            assert err<=bound*bound,(n,es,z,err,bound)
        B=[q*b**(x-1) for x in p]
        weighted=prod(1+x for x in B)*q*q/(b*b)*(ec+q*pair_sum)
        assert err<=weighted*weighted,(n,es,z,err,weighted)
    return True


def constants():
    elo,ehi=Q(7389,1000),Q(73891,10000)
    def bracket(x,n):
        S=sum(Q(x**j,factorial(j)) for j in range(n+1))
        return S,S+Q(x**(n+1),factorial(n+1))/(1-Q(x,n+2))
    E0,E1=bracket(2,11)
    assert elo<E0<E1<ehi
    assert bracket(3,12)[1]<Q(201,10)
    assert bracket(1,3)[0]==Q(8,3)
    a0,a1=Q(567,2500),Q(57,250); lo,hi=Q(41,10),Q(118,25)
    assert a0+Q(1,1000)<1/(ehi-3) and 1/(elo-3)<a1
    assert lo<1/a0<hi
    assert min(a0*t*t-2*t+elo-3 for t in (lo,hi))>0
    dlo=(elo-1-hi+a0*hi**2)/hi**3
    dhi=(ehi-1-lo+a1*lo**2)/lo**3
    assert 0<dlo<dhi and 1/a0<3*(elo-1)
    assert 1+(1+a1)/dlo<Q(9,2)**2
    assert a0/(2*dhi)+1/(2*(1+a1+dhi))>Q(3,2)
    assert 2*Q(9,2)/3<=3 and 2*Q(9,2)*(1-Q(1,3)**2)/Q(8,3)<=3
    assert Q(1,1000)*Q(729,16)*Q(201,10)/(1-Q(81,2000))<1


def main():
    constants()
    pts=[((Q(1,5),Q(0)),Q(1,5),Q(4,5)),
         ((Q(1,2),Q(3,8)),Q(5,8),Q(5,8))]
    total=0
    upto=6 if '--full-six' in sys.argv else 5
    for n in range(2,upto+1):
        edges=list(combinations(range(n),2)); count=0
        for mask in range(1<<len(edges)):
            es=[e for j,e in enumerate(edges) if mask>>j&1]
            count+=test(n,es,pts)
        print(f'n={n}: {count} isolate-free graphs, {len(pts)*count} exact checks',flush=True)
        total+=count
    rng=random.Random(6108)
    random_count=0
    for it in range(512):
        n=6+it%7
        es=list(combinations(range(n),2)); density=Q(1+it%8,10)
        chosen=[e for e in es if rng.random()<float(density)]
        # Add an incident edge for any isolate, without imposing connectivity.
        have={v for e in chosen for v in e}
        for v in range(n):
            if v not in have:
                u=rng.choice([w for w in range(n) if w!=v]); chosen.append(tuple(sorted((u,v))));have|={u,v}
        random_count+=test(n,chosen,pts)
    print(f'PASS: exact constants; {total+random_count} graphs, {len(pts)*(total+random_count)} evaluations')

if __name__=='__main__': main()
