#!/usr/bin/env python3
"""Exact finite certificate for the degree-six 18-vertex body."""
from itertools import combinations
B=[ [1,2,13,15,16],[0,3,4,8,14],[0,6,10,11,17],[1,7,11,13,15],
    [1,9,10,12,13],[6,7,8,12,13],[2,5,8,12,15],[3,5,10,16,17],
    [1,5,6,9,16],[4,8,11,15,17],[2,4,7,14,15],[2,3,9,14,16],
    [4,5,6,16,17],[0,3,4,5,14],[1,10,11,13,17],[0,3,6,9,10],
    [0,7,8,11,12],[2,7,9,12,14] ]
G=[set(range(0,4)),set(range(4,8)),set(range(8,13)),set(range(13,18))]
assert all(len(row)==len(set(row))==5 and i not in row and all(0<=j<18 and i in B[j] for j in row) for i,row in enumerate(B))
closed=[set(row)|{i} for i,row in enumerate(B)]
for r in range(5):
    num=maximum=0
    for X in combinations(range(18),r):
        num+=1
        covered=set().union(*(closed[x] for x in X))
        m=sum(g<=covered for g in G)
        assert m<=max(0,r-1),(X,m)
        maximum=max(maximum,m)
    print(r,num,maximum)
T={0,1,5}
assert G[0]|G[1] <= set().union(*(closed[x] for x in T))
assert T&G[0] and T&G[1]
assert all(set(B[x])-T for x in set(range(18))-T)
assert 4 in B[1] and 8 in B[1] and 13 in B[0]
print('PASS: all literal checks')
