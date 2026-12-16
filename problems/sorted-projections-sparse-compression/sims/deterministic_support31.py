#!/usr/bin/env python3
"""Exact conditional-expectation support construction (Agent 31).
Basis columns are numbered 0,...,nk-1; rows and other columns are arbitrary.
Run without arguments for eight diagnostic cases, or supply n k m.
"""
import math
import itertools
import functools
from fractions import Fraction as F

def C(n, r):
    return math.comb(n, r) if 0 <= r <= n else 0

def row_expect(d, q, t, draws):
    return sum((C(d,j)*C(q,j-1)*F(j-1,q)**(draws*j)
                for j in range(2,t+1)),F(0))

def col_expect(p,d,b,c,ell):
    P=d*c
    return sum((C(p,s)*C(d,s-1)*F(C(c*(s-1),s),C(P,s))**ell
                for s in range(2,b+1)),F(0))

def masks_of_size(u,j):
    for a in itertools.combinations(range(u),j):
        yield sum(1<<i for i in a),a

def elementary(weights,t):
    e=[1]+[0]*t
    for w in weights:
        if w:
            for j in range(t,0,-1):
                e[j]+=w*e[j-1]
    return e[t]

def deterministic_row(d,q,t0,draws):
    sets=[(mask,items,a,q**(draws*(t0-a-1)))
          for a in range(1,t0) for mask,items in masks_of_size(q,a)]
    selected=[0]*d
    used=[0]*d
    for i in range(d):
        for h in range(draws):
            scores=[0]*q
            for mask,items,a,scale in sets:
                if selected[i]&~mask:
                    continue
                weights=[a**(draws-used[j])*q**used[j]
                         if not selected[j]&~mask else 0
                         for j in range(d) if j!=i]
                weight=elementary(weights,a)*a**(draws-h-1)*q**(h+1)*scale
                for j in items:
                    scores[j]+=weight
            j=min(range(q),key=lambda j:(scores[j],j))
            selected[i]|=1<<j
            used[i]+=1
    return selected

def hypergeom_count(a,b,u,v,s):
    return sum((C(a,s-h)*C(b,h)*F(C(u,h),C(v,h))
                for h in range(max(0,s-a),min(s,b,v)+1)),F(0))

def deterministic_col(p,d,b,c,ell):
    P=d*c
    colmask=[0]*p
    rowsets=[(mask,items,s) for s in range(2,b+1)
             for mask,items in masks_of_size(d,s-1)]
    for l in range(ell):
        states=[]
        for mask,items,s in rowsets:
            elig=sum(1<<j for j in range(p) if not colmask[j]&~mask)
            states.append([mask,items,s,elig,0,elig.bit_count(),c*(s-1)])
        future={s:F(C(c*(s-1),s),C(P,s))**(ell-l-1)
                for s in range(2,b+1)}
        free=[c]*d
        for j in range(P):
            v=P-j
            scores=[F(0)]*d
            hc=functools.lru_cache(None)(hypergeom_count)
            for mask,items,s,eligible,a,b0,u in states:
                if not 0<u<v or not future[s]:
                    continue
                e=(eligible>>j)&1
                delta=(hc(a+e,b0-e,u-1,v-1,s)
                       -hc(a,b0-e,u,v-1,s))*future[s]
                for r in items:
                    if free[r]:
                        scores[r]+=delta
            r=min((r for r in range(d) if free[r]),
                  key=lambda r:(scores[r],r))
            free[r]-=1
            if j<p:
                colmask[j]|=1<<r
            for st in states:
                e=(st[3]>>j)&1
                inside=(st[0]>>r)&1
                st[4]+=e*inside
                st[5]-=e
                st[6]-=inside
    return colmask

def verify(d,q,p,t0,b,rowmask,colmask):
    for t in range(1,t0+1):
        for _,items in masks_of_size(d,t):
            x=0
            for i in items:
                x|=rowmask[i]
            assert x.bit_count()>=t
    # C equivalent to <=s wholly-contained columns for each s-row set.
    for s in range(b):
        for mask,_ in masks_of_size(d,s):
            assert sum(not a&~mask for a in colmask)<=s
    rows=rowmask[:]
    for j,mask in enumerate(colmask):
        for r in range(d):
            if (mask>>r)&1:
                rows[r]|=1<<j
    # Additionally verify Hall for every B plus d-q extra columns:
    # each row set's worst number of touched columns in such a basis
    # is nb+max(0,nc-(p-d)).
    B=(1<<q)-1
    for mask in range(1<<d):
        touched=0
        for r in range(d):
            if (mask>>r)&1:
                touched|=rows[r]
        nb=(touched&B).bit_count()
        nc=(touched&~B).bit_count()
        assert nb+max(0,nc-(p-d))>=mask.bit_count()
    return rows

def build(n,k,m):
    if n<2 or k<2 or m<k:
        raise ValueError("need n,k>=2 and m>=k")
    q=n*k
    d=(2*n-1)*k
    p=n*m
    if p<=d:
        return [1<<i if i<p else 0 for i in range(d)],(0,0)
    t0=q//2
    b=d-t0
    c=(p+d-1)//d
    rr=next(i for i in range(1,11) if row_expect(d,q,t0,i)<1)
    ell=1
    while col_expect(p,d,b,c,ell)>=1:
        ell+=1
    R=deterministic_row(d,q,t0,rr)
    CC=deterministic_col(p,d,b,c,ell)
    return verify(d,q,p,t0,b,R,CC),(rr,ell)

if __name__=="__main__":
    import sys
    cases=[(2,2,4),(2,2,5),(2,2,8),(2,3,5),(2,3,7),
           (3,2,4),(3,2,5),(3,2,7)]
    if len(sys.argv)>1:
        if len(sys.argv)!=4:
            raise SystemExit("usage: deterministic_support31.py [n k m]")
        cases=[tuple(map(int,sys.argv[1:]))]
    for n,k,m in cases:
        rows,(g,ell)=build(n,k,m)
        print((n,k,m),(g,ell),max(r.bit_count() for r in rows),
              sum(r.bit_count() for r in rows),"PASS")
