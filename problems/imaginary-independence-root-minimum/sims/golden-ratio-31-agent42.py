#!/usr/bin/env python3
"""Exact certificate of the 31-vertex golden-ratio-root graph."""
r=13
L=[5,4]
sets=[list(range(2)),list(range(8))]
regions=[list(range(2)),list(range(2,8)),list(range(8,13))]
types=[((0,4,0),1,5,0),((0,6,3),1,5,2),((1,0,2),5,21,19),
       ((1,6,1),1,0,4),((2,5,1),1,3,4)]
n=r+sum(L)+sum(a for _,a,_,_ in types)
assert n==31
adj=[0]*n
def edge(u,v):
    assert u!=v and not (adj[u]>>v&1)
    adj[u]|=1<<v;adj[v]|=1<<u
for u in range(r):
    for v in range(u):edge(u,v)
starts=[r,r+L[0]]
for i in range(2):
    for u in range(starts[i],starts[i]+L[i]):
        for v in sets[i]:edge(u,v)
u=r+sum(L)
for counts,a,b1,b2 in types:
    assert all(0<=c<=len(R) for c,R in zip(counts,regions))
    D=[v for c,R in zip(counts,regions) for v in R[:c]]
    for j in range(a):
        for v in D:edge(u+j,v)
    for i,b in enumerate((b1,b2)):
        assert 0<=b<=L[i]*a
        for t in range(b):edge(u+t//L[i],starts[i]+t%L[i])
    u+=a
assert u==n
p=[0]*(n+1)
def dfs(mask,k):
    p[k]+=1
    while mask:
        z=mask&-mask;mask-=z;v=z.bit_length()-1
        dfs(mask&adj[v],k+1)
dfs((1<<n)-1,0)
while p[-1]==0:p.pop()
assert len(p)==14
f=[1,0,3,0,1]
q=[1,31,224,537,672,512,248,75,13,1]
prod=[0]*(len(f)+len(q)-1)
for i,a in enumerate(f):
    for j,b in enumerate(q):prod[i+j]+=a*b
assert p==prod
print("31-vertex exact graph certificate:",p)
print("quartic quotient:",q)
