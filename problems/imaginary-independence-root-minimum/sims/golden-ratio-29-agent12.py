#!/usr/bin/env python3
"""Exact 29-vertex witness for Issue #587, no external dependencies."""
from math import comb
from collections import Counter

R=14
N=29
B=list(range(9))
D=list(range(9,14))
L1=list(range(14,17))
L2=list(range(17,21))
TYPES=[(0,4,2,4,1),(1,3,3,4,2),(2,2,3,4,1),
       (2,5,2,4,1),(8,0,3,3,1),(8,0,3,4,1),(8,2,3,4,1)]
adj=[0]*N
def edge(i,j):
    assert i!=j and not (adj[i]>>j&1)
    adj[i]|=1<<j
    adj[j]|=1<<i
for j in range(R):
    for i in range(j):
        edge(i,j)
for i in L1:
    for j in L2:
        edge(i,j)
for i in L2:
    for j in B:
        edge(i,j)
v=21
terms=Counter({(0,14):1,(1,0):3,(1,9):4,(2,0):12})
for b,d,p,q,m in TYPES:
    assert 0<=b<=len(B) and 0<=d<=len(D)
    assert 0<=p<=len(L1) and 0<=q<=len(L2)
    terms[1,b+d]+=m
    terms[2,0]+=m*p
    terms[2,b]+=m*q
    terms[3,0]+=m*p*q
    for _ in range(m):
        for j in B[:b]+D[:d]+L1[:p]+L2[:q]:
            edge(v,j)
        v+=1
assert v==N and terms[3,0]==85
formula=[0]*(N+1)
for (s,k),m in terms.items():
    if m:
        assert s+k<=R
        for j in range(k+1):
            formula[s+j]+=m*comb(k,j)
actual=[0]*(N+1)
def cliques(rest,size):
    actual[size]+=1
    while rest:
        bit=rest&-rest
        rest-=bit
        i=bit.bit_length()-1
        cliques(rest&adj[i],size+1)
cliques((1<<N)-1,0)
assert actual==formula
p=[1,29,241,851,1936,3511,4662,4657,3592,2173,1026,365,91,14,1]
q=[1,29,238,764,1221,1190,761,323,88,14,1]
assert actual==p+[0]*(N+1-len(p))
assert p==[sum(f*q[j-k] for k,f in enumerate((1,0,3,0,1))
               if 0<=j-k<len(q)) for j in range(len(p))]
print("PASS",N,"vertices, clique number",R,"outside triangles",terms[3,0])
print("clique polynomial:",p)
print("exact quotient:",q)
