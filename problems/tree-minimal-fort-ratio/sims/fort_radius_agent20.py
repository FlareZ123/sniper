#!/usr/bin/env python3
"""Independent unbounded-knapsack certificate for all radius-two extremizers."""
from collections import defaultdict
from math import comb

N = 81
# (product, sum binom) -> (number of attaining sorted partitions, representative)
D = [dict() for _ in range(N)]
D[0][(1,0)] = (1,())
def insert(d,key,count,witness):
    if key in d:
        d[key] = (d[key][0]+count,d[key][1])
    else:
        d[key] = (count,witness)
def prune(d):
    best=-1
    out={}
    for key in sorted(d,reverse=True):
        if key[1]>best:
            out[key]=d[key]
            best=key[1]
    return out
# At stage m, D[t] includes exactly the nondominated attainable profiles
# for sorted partitions with leaf counts in 2..m, weight sum(m_i+1)=t.
# Ascending t permits repeated copies of the new part; old entries use none.
for m in range(2,N-1):
    for t in range(m+1,N):
        for (p,b),(cnt,w) in D[t-m-1].items():
            insert(D[t],(p*m,b+comb(m,2)),cnt,w+(m,))
        D[t]=prune(D[t])

def check(n):
    L=n-1
    best=-1; winners=[]; total=0
    def candidate(value,cnt,w):
        nonlocal best,winners,total
        if value>best: best=value; winners=[]; total=0
        if value==best: winners.append(w);total+=cnt
    for z in range(L+1):
        for o in range((L-z)//2+1):
            t=L-z-2*o
            prefix=(0,)*z+(1,)*o
            if z<=1:
                for (p,b),(cnt,w) in D[t].items():
                    candidate(p+b+comb(z+o,2),cnt,prefix+w)
            elif t==0 or t>=3:
                # With z>=2 the product vanishes. Merging any two m>=2
                # into m'=m1+m2+1 preserves weight and strictly increases
                # the binomial sum, so exactly one heavy branch if t>0.
                candidate(comb(z+o,2)+(comb(t-1,2) if t else 0),1,prefix+((t-1,) if t else ()))
    if n==1: exp=1; ew=[()]
    elif n==2: exp=1; ew=[(0,)]
    elif n<=18: exp=comb(n-1,2);ew=[(0,)*(n-1),(n-2,)]
    elif n==22: exp=348;ew=[(4,4,4,5)]
    else:
        k=(n+3)//5;a=5*k-(n-1)
        exp=3**a*4**(k-a)+3*a+6*(k-a);ew=[(3,)*a+(4,)*(k-a)]
    assert best==exp,(n,best,exp)
    assert sorted(winners)==sorted(ew) and total==len(ew),(n,winners,total,ew)
    return best,total
for n in range(1,N+1):check(n)
print('PASS radius-two knapsack; orders',N,'stored Pareto vectors',sum(map(len,D)))
