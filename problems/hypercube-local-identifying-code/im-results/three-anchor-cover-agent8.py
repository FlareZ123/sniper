#!/usr/bin/env python3
"""Exact shared-neighbourhood calculation for three mutually distance-four anchors."""
from itertools import combinations
A=(0,15,51) # X={0,1}, Y={2,3}, Z={4,5}
T=tuple(x for x in range(64) if x.bit_count()%2==0 and sum((x^a).bit_count()<=2 for a in A)>=2)
assert len(T)==16
F=(1<<len(T))-1
I=[]
for inds in combinations(range(len(T)),4):
    if all((T[i]^T[j]).bit_count()>2 for i,j in combinations(inds,2)):
        I.append(sum(1<<i for i in inds))
assert len(I)==7
M=sorted(set(sum(1<<i for i,x in enumerate(T) if (x^y).bit_count()==1) for y in range(64) if y.bit_count()%2))
M=[m for m in M if m]
D=[0]+[99]*F
for s in range(1,F+1):
    bit=s&-s
    D[s]=1+min(D[s&~m] for m in M if bit&m)
counts=[0]*6
for s in range(F+1):
    if any(s&i==i for i in I):continue
    assert D[s]<=4,(s,D[s])
    counts[D[s]]+=1
assert counts==[1,192,5640,34312,7176,0],counts
print('T =',T)
print('independent quadruples:',[tuple(T[i] for i in range(len(T)) if m>>i&1) for m in I])
print('cover-number histogram:',counts)
