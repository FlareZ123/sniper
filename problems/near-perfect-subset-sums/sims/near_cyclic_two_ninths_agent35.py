#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the highest-carry and near-power bounds."""
from collections import defaultdict
from fractions import Fraction
from math import comb, isqrt
from random import Random

def primes(n):
    return [p for p in range(2,n+1)
            if all(p%q for q in range(2,isqrt(p)+1))]

def vq(n,q):
    v=0
    while n%q==0:
        n//=q
        v+=1
    return v

def carry_info(m,r,q):
    x,y=r,m-r
    carry=0; pos=0; j=-1; k=-1; v=0
    while x or y or carry:
        h=x%q+y%q
        if h>=q:
            j=pos
        if h+carry>=q:
            carry=1; k=pos; v+=1
        else:
            carry=0
        x//=q; y//=q; pos+=1
    if not v:
        return 0,-1,0
    assert 0<=j<=k and v<=k+1 and q**(k+1)<=m
    J=1+m%q**(k+1)
    assert J==1+m%q**(j+1)
    return v,k,J

def iroot(n,e):
    lo,hi=0,1
    while hi**e<=n:
        hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**e<=n:
            lo=mid
        else:
            hi=mid
    return lo

def near_power_blocks(m,e,Q):
    # All literal integer candidates at this dyadic scale.
    points=[(x,m//x**e) for x in range(Q,min(2*Q,iroot(m,e)+1))
            if m%x**e<2*x**(e-1)]
    assert len({k for x,k in points})==len(points)
    # Exact floor of the short interval length used in the proof.
    h=iroot(Q**(e+2)//m,3)//16
    if h>=1:
        blocks=defaultdict(list)
        for x,k in points:
            blocks[(x-Q)//h].append((x,k))
        for P in blocks.values():
            assert len(P)<=20
            if len(P)>=3:
                x0,y0=P[0]; x1,y1=P[1]
                assert all((x1-x0)*(y-y0)==(x-x0)*(y1-y0)
                           for x,y in P[2:])
    if e==2 and Q**3<=m:
        h=iroot(Q**5//m,6)//16
        if h>=1:
            blocks=defaultdict(list)
            for x,k in points:
                blocks[(x-Q)//h].append((x,k))
            for P in blocks.values():
                assert len(P)<=60
                if len(P)>=4:
                    x0,y0=P[0];x1,y1=P[1];x2,y2=P[2]
                    d01=Fraction(y1-y0,x1-x0)
                    d12=Fraction(y2-y1,x2-x1)
                    a=Fraction(d12-d01,x2-x0)
                    assert all(y0+d01*(x-x0)+a*(x-x0)*(x-x1)==y
                               for x,y in P[3:])
    return len(points)

def main():
    ps=primes(180)
    checks=compatible=excluded=lowq_excluded=0
    for m in range(2,181):
        for r in range(1,m//2+1):
            N=comb(m,r)
            for q in ps:
                if q>m:
                    break
                v,k,J=carry_info(m,r,q)
                assert v==vq(N,q)
                if v:
                    j=0
                    while comb(m-j,r-j)%q==0:
                        j+=1
                    assert J==j
                if v>=2:
                    if J<=q**(v-1)+q-2:
                        assert m%q**v==J-1
                        compatible+=1
                    else:
                        excluded+=1
                        lowq_excluded+=q**3<=m
                checks+=1
    rng=Random(35229)
    samples=0
    for _ in range(20000):
        m=rng.randrange(2,10**18)
        r=rng.randrange(1,m)
        q=rng.choice(ps)
        v,k,J=carry_info(m,r,q)
        if v:
            # Independent greedy cap on lower base-q digits.
            x,y=r,m-r; top=1; rr=[];bb=[]
            while x or y:
                rr.append(x%q);bb.append(y%q);x//=q;y//=q
            j=max(i for i,(a,b) in enumerate(zip(rr,bb)) if a+b>=q)
            u=sum((rr[i] if i>j else q-1-bb[i])*q**i
                  for i in range(len(rr)))
            assert J==r-u
            if v>=2 and J<=q**(v-1)+q-2:
                assert m%q**v==J-1
        samples+=1
    scales=points=0
    for m in [*range(2,250),*(rng.randrange(1000,10**10) for _ in range(80))]:
        for e in (2,3,4):
            Q=1
            while Q**e<=m:
                points+=near_power_blocks(m,e,Q)
                scales+=1
                Q*=2
    print(f"PASS {checks} literal carry triples; {compatible} noncyclic-compatible, "
          f"{excluded} excluded by partition cap ({lowq_excluded} with q^3<=m); "
          f"{samples} seeded greedy checks; {scales} dyadic scales, {points} near-power points.")

if __name__=="__main__":
    main()
