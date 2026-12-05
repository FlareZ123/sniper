#!/usr/bin/env python3
"""Exact local-geometry regression for the sparse c=6 binomial gauges."""
from collections import Counter
from itertools import product

def mult(P,Q):
    R=Counter()
    for i,a in P.items():
        for j,b in Q.items():R[i+j]+=a*b
    return {i:a for i,a in R.items() if a}

def check(L,t):
    b=L*t;w=t+L-1
    K=mult({i:1 for i in range(L)},{0:1,t:1})
    accepted=0;signed=0;single=0;tests=0
    for a,v in product(range(1,w+1),repeat=2):
        W={0:1,b-a:1,b:-1,b+v:1,2*b:1}
        p=mult(K,W)
        good=all(x==1 for x in p.values())
        allowed=(a+v<=2*L) if t==L else ((a==v==t) or (a+v<=min(L,t-L)))
        assert good==allowed,(L,t,a,v,good,allowed)
        tests+=1
        if not good:continue
        accepted+=1
        assert len(p)==6*L and min(p)==0 and max(p)==(2*L+1)*t+L-1
        U=mult(W,{0:1,t:1})
        V=mult(W,{0:1,b:1})
        assert sum(V.values())==6 and min(V.values())>=0
        assert mult(U,{0:1,b:1})==mult(V,{0:1,t:1})
        neg=[j for j,x in U.items() if x<0]
        assert len(neg)==(a!=t)+(v!=t)
        if neg:signed+=1
        if len(neg)==1:single+=1
    want=L*(2*L-1)-1 if t==L else min(L,t-L)*(min(L,t-L)-1)//2
    assert signed==want and accepted==want+1
    assert single==(2*(L-1) if t==L else 0)
    return tests,signed,single

if __name__=='__main__':
    n=s=o=0
    for L in (7,8,9,10,12,16,21):
        for t in (L,L+1,L+2,L+3,2*L-1,2*L,2*L+1,3*L):
            a,b,c=check(L,t);n+=a;s+=b;o+=c
    print('PASS',n,'offset geometries;',s,'signed masks;',o,'one-negative masks')
