#!/usr/bin/env python3
"""Transfer coefficients for all thresholds, against literal packed words."""
from collections import Counter
from itertools import product

def transfer(k,nmax,primitive=False):
    pairs=tuple((a,b) for a in range(k) for b in range(a+1,k))
    zero=(0,)*len(pairs)
    start=(0,)*k; end=(2,)*k
    D=Counter({(start,-1,zero):1}); out=[]
    for n in range(nmax+1):
        P=Counter()
        for (s,last,c),v in D.items():
            if s==end:P[c]+=v
        out.append(P)
        if n==nmax:break
        E=Counter()
        for (s,last,c),v in D.items():
            for b in range(k):
                if s[b]==2 or (primitive and b==last):continue
                cc=tuple(x+int(j==b and s[i]==1) for (i,j),x in zip(pairs,c))
                for status in (1,2):
                    ss=s[:b]+(status,)+s[b+1:]
                    E[(ss,b if primitive else -1,cc)]+=v
        D=E
    return out

def literal(k,n,primitive=False):
    P=Counter()
    for w in product(range(k),repeat=n):
        if len(set(w))!=k or (primitive and any(a==b for a,b in zip(w,w[1:]))):continue
        f=[w.index(a) for a in range(k)];l=[n-1-w[::-1].index(a) for a in range(k)]
        c=tuple(sum(w[i]==b for i in range(f[a]+1,l[a])) for a in range(k) for b in range(a+1,k))
        P[c]+=1
    return P

if __name__=='__main__':
    checked=0; thresholds=0; words=0
    for k in range(1,5):
        N=8 if k<4 else 7
        for primitive in (False,True):
            D=transfer(k,N,primitive)
            for n,P in enumerate(D):
                Q=literal(k,n,primitive)
                assert P==Q,(k,n,primitive)
                checked+=len(P);words+=sum(P.values())
                for q in range(1,6):
                    a=sum(v for c,v in P.items() if max(c,default=0)<=q)
                    b=sum(v for c,v in Q.items() if max(c,default=0)<=q)
                    assert a==b
                    thresholds+=1
    print('PASS',checked,'distinct weighted coefficients,',words,'literal words,',thresholds,'threshold totals')
