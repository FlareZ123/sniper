"""Exact lower-bound packing using the verified small-component bounds."""
from itertools import combinations
from math import comb,ceil
from fractions import Fraction as Q
import sys
N,D,T=1287,360360,71
last=int(sys.argv[1]) if len(sys.argv)>1 else 14
assert 7<=last<=14
triples=sorted(sum(1<<i for i in c) for c in combinations(range(8),3))
opts=[]
for m in range(2,15):
    L=[255^x for x in triples[:m-1]]
    star=2*sum(Q(comb(12-r,4),N)*Q(sum(any(s&a==a for a in L)
        for s in [sum(1<<i for i in c) for c in combinations(range(8),r)]),comb(8,r))
        for r in range(5,9))
    opts.append((m,1,star))
opts += [(4,2,Q(1,66)),(5,2,Q(17,924)),(5,3,Q(30,1001)),
         (6,2,Q(103,5148)),(6,3,Q(43,2002)),
         (7,2,Q(7560,D)),(7,3,Q(8320,D)),(7,4,Q(12100,D))]
for m in range(8,last+1):
    for t in range(2,m-(5*m+12)//13+1):
        v=ceil((Q(127,49)*m+Q(95,56)*t)*D/N)
        if (m,t)==(10,5): v=9400
        opts.append((m,t,Q(v,D)))
inf=10**100
dp=[[inf]*(T+1) for _ in range(497)]
dp[0][0]=0
for m in range(497):
    for t in range(T+1):
        if dp[m][t]==inf: continue
        for v,c,w in opts:
            if m+v>496: continue
            assert (D*w).denominator==1
            z=min(T,t+c)
            dp[m+v][z]=min(dp[m+v][z],dp[m][t]+int(w*D))
best=min((Q(dp[496-I][T],D)+Q(2*I,N)
          +Q(I*max(0,7*(I-165)),33*150150),I) for I in range(496))
print(last,best)
assert best[0]>1
