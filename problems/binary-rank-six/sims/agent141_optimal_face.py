#!/usr/bin/env python3
"""Independent exact regressions for the signed-slice optimal-face theorem.
Rational elimination checks small exceptional matrices. Modular ranks give
lower bounds on rational ranks, with matching analytic upper bounds.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb

def tight_types(k,q):
    b=(q+k)//(k+1)
    types={(0,b)}
    if q%(k+1)==0:
        types.add((0,b+1))
    switch={2:10,3:9,4:9,5:10}.get(k,k+4)
    boundary=(k,q) in ((4,9),(6,10))
    if q>=switch:
        types.add((1,0))
    if q<switch or boundary:
        types.add((1,1))
    if k==2 and 3<=q<=6:
        types.add((1,2))
    if k==q==2:
        types.add((2,2))
    return types

def audit_capacity():
    profiles=cases=0
    for d in range(4,61):
        for k in range(2,d//2+1):
            q=d-k
            p,z=comb(d-1,k-1),comb(d-1,k)
            b=(q+k)//(k+1)
            y=1/max(F(j*comb(d-j,k),z) for j in range(1,q+1))
            x=min(F(1),F(d-1-k*y,q))
            switch={2:10,3:9,4:9,5:10}.get(k,k+4)
            assert (x==1)==(q>=switch)
            assert (k*y==k-1)==((k,q) in ((4,9),(6,10)))
            assert y==F(z,b*comb(d-b,k))
            tight=set()
            for a in range(k+1):
                for c in range(q+1):
                    if a+c==0:
                        continue
                    w=comb(d-a-c,k-a)*(a*x/p+c*y/z)
                    assert w<=1,(d,k,a,c,w)
                    if w==1:
                        tight.add((a,c))
                    profiles+=1
            assert tight==tight_types(k,q),(d,k,tight,tight_types(k,q))
            cases+=1
    print(f"PASS: {cases} slice cases, {profiles} exact rectangle-type inequalities and tight-type classifications")

def masks(d,k):
    return [sum(1<<j for j in c) for c in combinations(range(d),k)]

def incidence_rows(d,k,types):
    cols=[]
    for a,b in sorted(types):
        for P in masks(d,a):
            for N in masks(d,b):
                if not P&N:
                    cols.append((P,N))
    def rows():
        for S in masks(d,k):
            for j in range(d):
                bit=1<<j
                yield {i:1 for i,(P,N) in enumerate(cols)
                       if (P|N)&bit and S&P==P and not S&N}
    return rows(),len(cols)

def rank(rows,prime=None,stop=None):
    piv={}
    for raw in rows:
        row={i:(F(v) if prime is None else v%prime) for i,v in raw.items()}
        while row:
            j=min(row)
            c=row[j]
            if j not in piv:
                inv=1/c if prime is None else pow(c,-1,prime)
                piv[j]={i:(v*inv if prime is None else v*inv%prime)
                        for i,v in row.items()}
                if stop is not None and len(piv)>=stop:
                    return len(piv)
                break
            for i,v in piv[j].items():
                x=row.get(i,0)-c*v
                if prime is not None:
                    x%=prime
                if x:
                    row[i]=x
                elif i in row:
                    del row[i]
    return len(piv)

def pointed_rank_formula(d,k,sizes):
    ans=0
    for r in range(k+2):
        multiplicity=sum(r<=min(s,d-s) for s in sizes)
        cap=1 if r in (0,k+1) else 2
        h=comb(d,r)-(comb(d,r-1) if r else 0)
        ans+=min(cap,multiplicity)*h
    return ans

def pointed_rows(d,k,sizes):
    cols=[N for s in sizes for N in masks(d,s)]
    full=(1<<d)-1
    def rows():
        for K in masks(d,k):
            T=full^K
            for j in range(d):
                if not T>>j&1:
                    continue
                yield {i:1 for i,N in enumerate(cols) if N>>j&1 and not N&K}
    return rows(),len(cols)

def audit_ranks():
    for q,dim in [(2,3),(3,15),(4,15),(5,21),(6,84)]:
        d=q+2
        types=tight_types(2,q)
        if q==2:
            types=types-{(0,1)}
        rows,n=incidence_rows(d,2,types)
        got=rank(rows)
        assert n-got==dim,(d,n,got,dim)
        print(f"PASS: k=2 q={q}: exact rational rank {got}/{n}; face dimension {dim}")
    for d,k,sizes in [(7,3,(1,2)),(8,2,(1,2,3)),(9,3,(2,)),
                      (10,3,(2,3,4)),(11,2,(3,4)),(12,2,(4,)),
                      (13,2,(4,)),(12,3,(2,3))]:
        rows,n=pointed_rows(d,k,sizes)
        expected=pointed_rank_formula(d,k,sizes)
        got=rank(rows,1009,stop=expected)
        assert got==expected,(d,k,sizes,got,expected)
        print(f"PASS: pointed d={d} k={k} sizes={sizes}, rank lower {got}/{n} matches analytic upper")

if __name__=="__main__":
    audit_capacity()
    audit_ranks()
