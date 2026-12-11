#!/usr/bin/env python3
from itertools import permutations
from collections import Counter
P = [(i,j) for i in range(4) for j in (4,5)]
Q = [(1,3),(2,3),(0,4),(2,4),(0,5),(1,5)]
lP = [6,3,4,1,2,5]
lQ = [5,2,3,1,4,6]
def signature(edges, labels):
    n=len(labels)
    assert sorted(labels)==list(range(1,n+1))
    counts=Counter()
    for p in permutations(range(n)):
        idx={a:i for i,a in enumerate(p)}
        if all(idx[a]<idx[b] for a,b in edges):
            mask=sum(1<<i for i in range(n-1) if labels[p[i]]>labels[p[i+1]])
            counts[mask]+=1
    return tuple(counts[i] for i in range(1<<(n-1)))
s=signature(P,lP); t=signature(Q,lQ)
print(s,t,sep='\n'); assert s==t and sum(s)==48
assert set((a,b) for a,b in Q if a in {0,2,3,4} and b in {0,2,3,4})=={(2,3),(2,4),(0,4)}
print('PASS: identical fundamental signatures; P is A4 ordinal sum A2, Q contains an induced N')
