#!/usr/bin/env python3
"""Explicit 1863-vertex alpha-six golden-ratio witness; exact clique enumeration."""
from itertools import combinations
N=1863
sizes=(3,3,3,3,3,4)
parts=[];v=0
for s in sizes:
    parts.append(list(range(v,v+s)));v+=s
assert v==19
A,P,C,D,B1,B2=parts
adj=[0]*59
def join(x,y):
    for i in x:
        for j in y:
            assert i!=j
            adj[i]|=1<<j;adj[j]|=1<<i
for x,y in combinations(parts,2):join(x,y)
U=A+list(range(v,v+14));v+=14
L=B1+list(range(v,v+13));v+=13
R=B2+list(range(v,v+12));v+=12
assert (len(U),len(L),len(R),v)==(17,16,16,58)
for x,y in combinations((U,L,R),2):join(x,y)
for p,d,l,r in [(P[0],3,4,8),(P[1],3,15,15),(P[2],17,3,15),(v,1,2,2)]:
    join([p],U[:d]+L[:l]+R[:r])
v+=1
assert v==len(adj)==59
c=[0]*7
def rec(s,k):
    assert k<=6
    c[k]+=1
    while s:
        bit=s&-s;s^=bit;u=bit.bit_length()-1
        rec(s&adj[u],k+1)
rec((1<<v)-1,0)
assert c==[1,59,975,5589,2917,1863,972],c
c[1]+=N-v
q=[1,1863,972];f=[1,0,3,0,1]
want=[sum(f[j]*q[k-j] for j in range(len(f)) if 0<=k-j<len(q)) for k in range(7)]
assert c==want
print('PASS: alpha-six witness',N,'active complement vertices',v,'clique vector',c)
