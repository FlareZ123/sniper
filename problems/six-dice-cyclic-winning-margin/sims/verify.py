#!/usr/bin/env python3
"""Exact reachable-prefix recurrence for the six six-sided dice cycle."""
from itertools import product
N=M=6
L=11
front={((0,)*N,(0,)*N)}
counts=[len(front)]
for depth in range(N*M):
    nxt=set()
    for x,s in front:
        for i in range(N) if depth else (0,):
            c=M-x[(i+1)%N]
            if x[i]==M or s[i]+c>L:
                continue
            y=list(x); t=list(s)
            y[i]+=1; t[i]+=c
            nxt.add((tuple(y),tuple(t)))
    front=nxt
    counts.append(len(front))
assert not front
assert counts[:14]==[1,1,5,16,45,116,272,579,1113,1898,2682,2667,1292,0]
print('prefix-state counts:', counts)
print('total reachable states:', sum(counts))
dice=[(3,4,5,32,33,34),(1,2,28,29,30,31),(22,23,24,25,26,27),(16,17,18,19,20,21),(10,11,12,13,14,15),(6,7,8,9,35,36)]
assert sorted(sum((list(d) for d in dice),[]))==list(range(1,37))
wins=[sum(a>b for a,b in product(dice[i],dice[(i+1)%N])) for i in range(N)]
assert min(wins)==24
print('cyclic win counts:', wins)
