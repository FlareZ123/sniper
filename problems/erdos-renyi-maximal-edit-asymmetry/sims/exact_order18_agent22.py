"""Exact independent four-isolated-anchor checker for the order-18 witness.
No external packages, numerical tolerances, solver, or unproved census.
Run: python3 exact_order18_agent22.py
"""
from itertools import permutations, combinations, product
from collections import defaultdict, Counter
from math import prod, factorial

R=(171528,99532,20154,121431,62348,221124,260266,177782,119856,
   200893,39335,29805,110585,6352,166268,153051,4970,49889)
n=len(R)
t=(n-2)//2
V=tuple(range(n))
M=(1<<n)-1
assert n==18 and t==8
assert all(0<=r<=M and not (r>>i&1) for i,r in enumerate(R))
assert all((R[i]>>j&1)==(R[j]>>i&1) for i in V for j in V)
assert all(((R[i]^R[j])&~((1<<i)|(1<<j))).bit_count()==t
           for i,j in combinations(V,2))

def data(I):
    mask=sum(1<<i for i in I)
    ind=sum(((R[I[i]]>>I[j])&1)<<(j*(j-1)//2+i)
            for j in range(len(I)) for i in range(j))
    groups=[[] for _ in range(1<<len(I))]
    for v in V:
        if mask>>v&1:
            continue
        groups[sum(((R[a]>>v)&1)<<i for i,a in enumerate(I))].append(v)
    return (ind,tuple(map(len,groups))),groups

D=defaultdict(list)
for J in permutations(V,4):
    key,groups=data(J)
    D[key].append((J,groups))

count=Counter()
minQ=10**9
arg=None
for I in combinations(V,4):
    key,groups=data(I)
    flat=sum(groups,[])
    count['anchor_sets']+=1
    for J,target in D[key]:
        count['anchor_matches']+=1
        # A singleton source/target cell with the same vertex forces it fixed.
        cap=sum(i!=j for i,j in zip(I,J))+sum(
            len(g) for g,h in zip(groups,target) if len(g)>1 or g!=h)
        if cap<=t:
            count['support_pruned_matches']+=1
            count['support_pruned_perms']+=prod(factorial(len(g)) for g in groups)
            continue
        for pieces in product(*(permutations(h) for h in target)):
            P=[-1]*n
            for i,j in zip(I,J):
                P[i]=j
            for i,j in zip(flat,sum((list(p) for p in pieces),[])):
                P[i]=j
            count['enumerated_perms']+=1
            if sum(i!=p for i,p in enumerate(P))<=t:
                count['support_pruned_leaves']+=1
                continue
            # All pairs incident to I have zero discrepancy by construction.
            q=sum((R[i]>>j&1)!=(R[P[i]]>>P[j]&1)
                  for i,j in combinations(flat,2))
            count['discrepancy_checked']+=1
            if q<minQ:
                minQ=q
                arg=P
            assert q>=2*t, (I,J,P,q)
assert count==Counter(anchor_sets=3060,anchor_matches=7650,
    support_pruned_matches=2669,support_pruned_perms=30293,
    enumerated_perms=60007,support_pruned_leaves=16353,
    discrepancy_checked=43654)
assert len(D)==42819 and sum(map(len,D.values()))==73440 and minQ==16
print('PASS',dict(count),'minimum',minQ,'arg',arg,'keys',len(D),
      'tuples',sum(map(len,D.values())))
