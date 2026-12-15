#!/usr/bin/env python3
"""Independent finite checks for the adjacent-exception tail-budget theorem."""
from itertools import combinations,combinations_with_replacement,product
Q=set(range(8));H=set(range(4));y=4;E=Q-H-{y}
# Independent exhaustive preimage-set census of all 15^4 possibilities.
opts=[list(map(set,combinations(sorted(Q-{h,y}),2))) for h in sorted(H)]
n=cap=nonempty=common=0
for P in product(*opts):
    n+=1
    d={x:sum(x in p for p in P) for x in Q-{y}}
    if any(d[x]>1+(x in E) for x in d):continue
    cap+=1
    C=[Q-(H-{k})-{y}-set().union(*(P[h] for h in H-{k})) for k in sorted(H)]
    if not all(C):continue
    nonempty+=1
    # In every locally possible equality case, all four triples force
    # the very same singleton endpoint; that yields the K4 two-step count.
    assert all(len(c)==1 and c==C[0] for c in C), (P,C)
    common+=1
assert n==15**4
print('four-hub preimage assignments',n,'degree-cap survivors',cap,
      'all-triple endpoint survivors',nonempty,'forced-common',common)
# Scalar lower bound after every triple sum >=6 and no four entries equal 2.
for t in range(7):
    m=100
    for p in combinations_with_replacement(range(7),t):
        if any(p[i]+p[j]<2 for i,j in combinations(range(t),2)):continue
        if any(sum(p[i] for i in ix)<6 for ix in combinations(range(t),3)):continue
        if p.count(2)>3:continue
        m=min(m,sum(p))
        assert sum(p)>=3*t-4+(t>=3)
    print('t',t,'minimum in necessary arithmetic system',m)
    assert m==([0,0,2,6,9,12,15][t]),(t,m)
# Exact aggregate DP over 56 ordered palette pairs.
# Minimize required preimage budget for each possible total miss count.
b=[0,0,2,6,9,12,15]
D={0:0}
for _ in range(56):
    N={}
    for s,c in D.items():
        for t in range(7):
            N[s+t]=min(N.get(s+t,10**9),c+b[t])
    D=N
v=min(c for s,c in D.items() if s>=168)
print('exact aggregate relaxation minimum',v,'available budget',280)
assert v>280
print('PASS: adjacent-exception multiplicity and aggregation checks')
