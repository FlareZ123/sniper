#!/usr/bin/env python3
"""Exact 30-vertex golden-ratio root witness; standard-library only."""
from itertools import product
from math import comb

regions = [list(range(0,1)),list(range(1,8)),list(range(8,9)),list(range(9,13))]
L1,L2=list(range(13,18)),list(range(18,22))
types=[((0,1,0,1),2,10,8),((0,2,0,1),1,5,4),((0,6,1,1),2,10,8),
       ((1,0,1,1),1,5,4),((1,1,0,1),1,5,4),((1,6,0,2),1,4,2)]
N=30
adj=[0]*N
def edge(i,j):
    assert i != j
    adj[i]|=1<<j
    adj[j]|=1<<i
for i in range(13):
    for j in range(i+1,13): edge(i,j)
for left,core in [(L1,regions[0]+regions[2]),(L2,regions[1]+regions[2])]:
    for i,j in product(left,core): edge(i,j)
p=22
for counts,m,e1,e2 in types:
    R=list(range(p,p+m)); p+=m
    core=[]
    for a,S in zip(counts,regions):
        assert 0<=a<=len(S)
        core+=S[:a]
    for i,j in product(R,core): edge(i,j)
    for left,e in [(L1,e1),(L2,e2)]:
        assert 0<=e<=m*len(left)
        for i,j in list(product(R,left))[:e]: edge(i,j)
assert p==N
# Enumerate each clique once, at its increasing sequence.
c=[0]*(N+1)
def visit(mask,k):
    c[k]+=1
    while mask:
        bit=mask&-mask
        mask-=bit
        v=bit.bit_length()-1
        visit(mask&adj[v],k+1)
visit((1<<N)-1,0)
while c[-1]==0: c.pop()
f=[1,0,3,0,1]
q=[1,30,224,537,672,512,248,75,13,1]
conv=[sum(f[j]*q[i-j] for j in range(len(f)) if 0<=i-j<len(q)) for i in range(len(f)+len(q)-1)]
assert c==conv,(c,conv)
assert c==[1,30,227,627,1345,2153,2488,2148,1429,738,287,78,13,1]
print("PASS: 30 vertices; clique polynomial =",c)
