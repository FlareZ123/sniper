#!/usr/bin/env python3
"""Finite audit of the exact shear-magnitude/diameter theorem for compatible splits."""
from itertools import combinations
import random

def cuts(n):
    return [frozenset(range(a+1,b+1)) for a,b in combinations(range(n),2) if 2<=b-a<=n-2]
def compatible(A,B,U):
    return not (A&B and A-B and B-A and U-(A|B))
def audit(n,L):
    D=max(sum((a in C)!=(b in C) for C in L) for a,b in combinations(range(n),2))
    maximum=0
    for a,b,c,d in combinations(range(n),4):
        x=y=0
        for C in L:
            ca,cb,cc,cd=[i in C for i in (a,b,c,d)]
            x+=ca==cb and cc==cd and ca!=cc
            y+=ca==cd and cb==cc and ca!=cb
            assert not(ca==cc and cb==cd and ca!=cb)
        assert min(x,y)==0
        maximum=max(maximum,abs(x-y))
    assert D==maximum,(n,L,D,maximum)
    return D

count=0
for n in range(4,9):
    U=frozenset(range(n));S=cuts(n)
    def dfs(i,L):
        global count
        audit(n,L);count+=1
        if len(L)>=2:
            assert any(sum(sum(v in C for v in q)==2 for C in L)==2 for q in combinations(range(n),4))
        for j in range(i,len(S)):
            if all(compatible(S[j],C,U) for C in L):dfs(j+1,L+[S[j]])
    dfs(0,[])
    print(n,count)
rng=random.Random(16120603)
for _ in range(1000):
    n=rng.randrange(4,22);S=cuts(n);rng.shuffle(S);U=frozenset(range(n));L=[]
    for C in S:
        if rng.random()<0.5 and all(compatible(C,A,U) for A in L):L.extend([C]*rng.randrange(1,4))
    audit(n,L);count+=1
print('all compatible families checked',count)
