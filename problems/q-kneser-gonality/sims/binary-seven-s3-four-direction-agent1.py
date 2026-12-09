#!/usr/bin/env python3
"""Relaxed high-nullity census and exact four-direction capacity bound."""
from itertools import product, permutations, combinations
from collections import Counter
from functools import lru_cache

# 18 indices: cross direction (a,b), nonzero a,b in F2^2, then p bit.
def ix(a,b,p):
    return 2*((a-1)*3+(b-1))+p
ks=[]
for perm in permutations((1,2,3)):
    for p1,p2 in product(range(2),repeat=2):
        ks.append(tuple(ix(a,b,p) for a,b,p in zip(range(1,4),perm,(p1,p2,p1^p2))))
assert len(set(ks))==24
patterns=set()
for seven in combinations(ks,7):
    cnt=Counter(x for k in seven for x in k)
    if len(cnt)!=15 or Counter(cnt.values())!={1:12,3:3}:continue
    a=[i for i in cnt if cnt[i]==3]
    if len({x//6 for x in a})!=3 or len({x//2%3 for x in a})!=3:continue
    patterns.add(tuple({0:0,1:1,3:2}[cnt[i]] for i in range(18)))
assert len(patterns)==504
const={tuple(3 if i in k else 0 for i in range(18)) for k in ks}
assert len(const)==24

@lru_cache(None)
def cell(h0,h1,d0,d1,cap):
    # n,m are total nullities for the two T-lifts of one p-choice.
    vals=[]
    for h,d in ((h0,d0),(h1,d1)):
        lo=max(h,d)
        hi=min(cap,6,h+d+1)
        vals.append([(n,m,(1<<n)+(1<<m)-2*(1<<h))
                     for n in range(lo,hi+1) for m in range(lo,n+1)
                     if n+m<=min(7+min(h,d),4+h+d)])
    # Different p-choices differ by p or p+T, hence nonsingular.
    return max((a[2]+b[2] for a in vals[0] for b in vals[1] if a[0]+b[0]<=7), default=-100000)
def adjacent(i,j):
    return i!=j and (i//3==j//3 or i%3==j%3)
def caps(mask):
    vs=[i for i in range(9) if mask>>i&1]
    for n in range(4):
        for high in combinations(vs,n):
            if any(adjacent(i,j) for i,j in combinations(high,2)):continue
            for c in product(range(4,7),repeat=n):
                ds=dict(zip(high,c))
                yield tuple(ds.get(i,min([3]+[7-v for j,v in ds.items() if adjacent(i,j)])) for i in vs)

# Four directions in two disjoint adjacent pairs (canonical mask 78).
mask=78
vs=[i for i in range(9) if mask>>i&1]
absent=[i for i in range(18) if not(mask>>(i//2)&1)]
ds={}
for p in patterns|const:
    ds.setdefault(tuple(p[i] for i in absent),[]).append(p)
pairs=[(p,q) for p in patterns for q in ds.get(tuple(p[i] for i in absent),[])]
assert len(pairs)==1480 and all(q not in const for p,q in pairs)
cs=list(caps(mask))
assert len(cs)==49
hist=Counter()
equality=Counter()
for h,d in pairs:
    table=[[cell(*h[2*i:2*i+2],*d[2*i:2*i+2],cap) for cap in range(7)] for i in vs]
    best=max(sum(t[c] for t,c in zip(table,cap)) for cap in cs)
    hist[best]+=1
    for cap in cs:
        if sum(t[c] for t,c in zip(table,cap))!=120:continue
        assert h==d
        expected=[(3,(1,1),24),(3,(1,1),24),(4,(1,2),36),(4,(1,2),36)]
        assert sorted((c,tuple(sorted(h[2*i:2*i+2])),t[c]) for i,c,t in zip(vs,cap,table))==expected
        equality[sum(i%2 for i,x in enumerate(h) if x==2)%2]+=1
assert hist=={68:128,76:192,84:192,92:336,96:40,100:208,104:128,112:128,120:128}
assert equality=={0:32,1:96}
print('high profiles',len(patterns),'compatible primal/dual pairs',len(pairs))
print('capacity maxima',sorted(hist.items()))
print('equality rank-one triples, parity counts',equality)
print('All four-direction capacity assertions passed; the equality cases are excluded analytically.')
