#!/usr/bin/env python3
"""Exact finite integer bounds with correction for repeated block hits."""
from itertools import combinations_with_replacement, product
from collections import Counter

def feasible(c, vals):
    p=[v for v,k in zip(vals,c) for _ in range(k)]
    if len(p)>=2 and p[0]+p[1]<2:return False
    if len(p)>=3 and sum(p[:3])<6:return False
    return p.count(2)<=3

def certify(n,hi,expected):
    count=0
    table={}
    for p in combinations_with_replacement(range(7),n):
        P=sum(p)
        if not 4<=P<hi:continue
        z=Counter(p); vals=sorted(z); m=tuple(z[v] for v in vals)
        rows=[c for c in product(*(range(k+1) for k in m)) if feasible(c,vals)]
        groups=[tuple(c for c in rows if c[j]<m[j]) for j in range(len(m))]
        groups.append(tuple(rows))
        best=4*n
        for w in product(range(3),repeat=len(m)):
            maxima=[max(sum((2-a)*b for a,b in zip(w,c)) for c in g) for g in groups]
            U=4*sum(x*y for x,y in zip(m,w))+sum(x*y for x,y in zip(m,maxima))+(7-n)*maxima[-1]
            best=min(best,U//2)
        assert 3*best<=4*P+26,(n,p,best)
        table[P]=max(table.get(P,0),best)
        count+=1
    assert count==expected,(n,count)
    for P,cap in enumerate((7,7,11,11)):
        assert 3*cap<=4*P+26
    assert 12*n<=4*hi+26
    print("PASS n=",n,"vectors=",count,"table=",table)

if __name__=="__main__":
    certify(5,9,50)
    certify(6,12,136)
    assert 3*6*21==378
    assert 4*6*7+8*26==376
    assert 378>376
    print("OVERLAP_CORRECTED_SIX_WORLD_CERTIFICATE PASS")
