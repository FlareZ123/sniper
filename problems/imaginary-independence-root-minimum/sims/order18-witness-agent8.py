#!/usr/bin/env python3
"""Independent exact subset verifier of the order-18 witness."""
n,r=18,10
rows=[511,255,15,112,896,768,768,528]
outside=[224,240,240,240,14,15,15,15]
adj=[0]*n
for i in range(r):
    for j in range(i):
        adj[i]|=1<<j
        adj[j]|=1<<i
for i in range(n-r):
    for j in range(r):
        if rows[i]>>j&1:
            adj[r+i]|=1<<j
            adj[j]|=1<<(r+i)
    adj[r+i]|=outside[i]<<r
for i in range(n):
    assert not(adj[i]>>i&1)
    for j in range(n):
        assert (adj[i]>>j&1)==(adj[j]>>i&1)
c=[0]*(n+1)
cl=[False]*(1<<n)
cl[0]=True
c[0]=1
for mask in range(1,1<<n):
    bit=mask&-mask
    i=bit.bit_length()-1
    rest=mask^bit
    if cl[rest] and rest&adj[i]==rest:
        cl[mask]=True
        c[mask.bit_count()]+=1
while not c[-1]:
    c.pop()
assert c==[1,18,93,205,356,449,392,232,89,20,2],c
q=[1,18,91,169,174,111,44,10,1]
p=[0]*(len(q)+2)
for i,a in enumerate(q):
    p[i]+=a
    p[i+2]+=2*a
assert c==p
G=[((1<<n)-1)^adj[i]^(1<<i) for i in range(n)]
seen=1
while True:
    nxt=seen
    for i in range(n):
        if seen>>i&1:
            nxt|=G[i]
    if nxt==seen:
        break
    seen=nxt
assert seen==(1<<n)-1
print("exact connected order-18 witness, alpha=10:", c)
