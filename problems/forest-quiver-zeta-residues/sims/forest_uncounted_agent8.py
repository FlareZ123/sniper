#!/usr/bin/env python3
"""Literal good-face tests for the modular-flow uncounted forest refinement."""
from collections import defaultdict
from random import Random
from forest_cut_discount_agent8 import data, sample

def effective_forest(E,adj,ct,V,R):
    F=[[(v,k) for v,k in adj[i] if not ct[k]] for i in range(len(adj))]
    U={i for i in V if len(F[i])>=2}
    A=set()
    for i in U:
        leaves=[v for v,k in F[i] if v not in U]
        inner=[v for v,k in F[i] if v in U]
        for mask in range(1<<len(leaves)):
            if len(inner)+len(leaves)-mask.bit_count()<2:continue
            if (E[i]+sum(vv for j,vv in enumerate(E[v] for v in leaves) if mask>>j&1))%R==0:A.add(i)
    return F,U,A

def forest_cap(U,A,inner):
    I=sorted(U-A);t=len(I)
    es=[(a,b) for a,b in inner if a not in A and b not in A]
    tau=min(mask.bit_count() for mask in range(1<<t) if all(mask>>I.index(a)&1 or mask>>I.index(b)&1 for a,b in es))
    return max(0,len(A)+tau-1)

def check_forest(w,edges,n,R):
    m=len(w); E,adj,ct,U,A,old=data(w,edges,n,R);e=sum(ct)
    inner=[(a,b) for k,(a,b) in enumerate(edges) if a in U and b in U]
    iu=[(a,b) for k,(a,b) in enumerate(edges) if a in U and b in U and not ct[k]]
    F,UF,AF=effective_forest(E,adj,ct,set(range(m)),R)
    inf=[(a,b) for k,(a,b) in enumerate(edges) if a in UF and b in UF and not ct[k]]
    oldb=forest_cap(U,A,inner); ub=forest_cap(U,A,iu); fb=forest_cap(UF,AF,inf)
    assert ub<=oldb
    cnt=0;goodblock=0
    for zmask in range(1<<m):
        z={i for i in range(m) if zmask>>i&1}
        if any(a in z and b not in z for a,b in edges):continue
        pp=[k for k,(a,b) in enumerate(edges) if a not in z and b not in z]
        for eq in range(1<<len(pp)):
            parent=list(range(m))
            def find(x):
                while parent[x]!=x:x=parent[x]
                return x
            def union(a,b):parent[find(a)]=find(b)
            for a,b in edges:
                if a in z and b in z:union(a,b)
            for j,k in enumerate(pp):
                if eq>>j&1:union(*edges[k])
            blocks=defaultdict(list)
            for i in range(m):blocks[find(i)].append(i)
            zero={i for i,v in blocks.items() if v[0] in z};good=set(blocks)-zero
            if any(sum(E[v] for v in blocks[i])%R for i in good):continue
            cnt+=1;g=len(good)
            assert g-1-e<=ub and g-1-e<=fb
            for i in good:
                nonzero=sum(not ct[k] for a in blocks[i] for b,k in adj[a] if find(b)!=i)
                assert nonzero!=1
                goodblock+=1
    return cnt,goodblock,ub<oldb,fb<ub
if __name__=='__main__':
    rng=Random(812072); checks=faces=blocks=better=fbetter=0
    for _ in range(250):
        w,edges=sample(rng)
        if len(w)>9:continue
        n=rng.choice([2,3,4]);M=sum(w)
        for R in range(2,min(30,M*n)):
            if M*n%R or R%M==0:continue
            f,b,a,c=check_forest(w,edges,n,R);checks+=1;faces+=f;blocks+=b;better+=a;fbetter+=c
    print('PASS',checks,'moduli,',faces,'literal faces,',blocks,'good-block conservation checks,',better,'strict uncounted-cover gains,',fbetter,'additional uncounted-forest gains')
