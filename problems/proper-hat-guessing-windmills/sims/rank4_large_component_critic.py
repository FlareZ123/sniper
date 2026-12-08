#!/usr/bin/env python3
"""Exact rank-four cap obstruction, bipartite branch; Python stdlib only."""
from collections import Counter
from itertools import combinations, product

N = 13
# Each eligible connected component may be completed to its bipartition.
TYPES = [(0, 1)] + [(a,b) for a in range(1,5) for b in range(a,6) if a+b<=8]
TYPES.sort(key=lambda t:(sum(t),t))

def partitions(n, start=0):
    if n==0:
        yield ()
    else:
        for i in range(start,len(TYPES)):
            a,b=TYPES[i]
            if a+b<=n:
                for rest in partitions(n-a-b,i):
                    yield ((a,b),)+rest

def mergeable(P):
    S={(0,0,0,0)}
    for a,b in P:
        S={tuple(v[i]+inc[i] for i in range(4))
           for v in S for inc in ((a,b,0,0),(b,a,0,0),(0,0,a,b),(0,0,b,a))
           if all(v[i]+inc[i]<=5 for i in range(4))
           and v[0]+v[1]+inc[0]+inc[1]<=8
           and v[2]+v[3]+inc[2]+inc[3]<=8}
    return bool(S)

P=list(partitions(N))
assert len(P)==225 and all(mergeable(p) for p in P)
print('PASS component multisets',len(P),flush=True)

W=list(product(range(4),repeat=3))
adj=[sum(1<<j for j,v in enumerate(W) if any(x^y==1 for x,y in zip(w,v))) for w in W]
ALL=(1<<64)-1

def cliques(P,k):
    if k==0:
        yield ();return
    while P.bit_count()>=k:
        low=P&-P;P-=low;v=low.bit_length()-1
        for C in cliques(P&adj[v],k-1):yield (v,)+C

def common(S):
    P=ALL
    for v in S:P &= adj[v]
    return P

def valid(S):
    for i in range(3):
        c=Counter(W[v][i] for v in S)
        for j in (0,2):
            x,y=sorted((c[j],c[j+1]))
            if x>4 or y>5 or x+y>8:return False
    return True

profiles=[(4,3,3,3),(4,3,4,2),(5,2,3,3),(4,4,3,2),(4,4,4,1),(5,3,3,2)]
all_profiles={(a,b,c,d) for a,b,c,d in product(range(6),repeat=4)
              if a>=b and c>=d and a+b>c+d and a+b<=8 and c+d<=8
              and a+b+c+d==13 and a+c<=8}
assert set(profiles)==all_profiles
expected=[(13020,830100,214660),(3255,41196,960),(3255,152475,27835),
          (13020,470100,2880),(3255,10299,0),(3255,207525,1200)]
for (a,b,c,d),target in zip(profiles,expected):
    n=nb=nd=0
    for K in cliques(adj[0],a+c-1):
        for A0 in combinations(K,a-1):
            A=(0,)+A0; C=tuple(v for v in K if v not in A0)
            n+=1
            for B in cliques(common(C),b):
                nb+=1
                if not valid(A+B+C):continue
                for D in cliques(common(A+B),d):
                    nd+=1
                    assert not valid(A+B+C+D),('cover',A,B,C,D)
    assert (n,nb,nd)==target
    print((a,b,c,d),n,nb,nd,flush=True)
print('PASS no four bipartite eligible-component covers')
