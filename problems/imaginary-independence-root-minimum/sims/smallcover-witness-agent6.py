"""Independent exact subset check of the two pinned order-18 witnesses and third cover-seven witness."""
from collections import Counter
from math import comb

def complement(adj):
    n=len(adj);return [((1<<n)-1) ^ (1<<i) ^ adj[i] for i in range(n)]

def check(H,expected):
    n=len(H);assert n==18
    assert all(not(H[i]>>i&1) and all(bool(H[i]>>j&1)==bool(H[j]>>i&1) for j in range(n)) for i in range(n))
    clique=bytearray(1<<n);clique[0]=1;c=Counter({0:1})
    for S in range(1,1<<n):
        bit=S&-S;i=bit.bit_length()-1;T=S^bit
        if clique[T] and not(T&~H[i]):clique[S]=1;c[S.bit_count()]+=1
    p=[c[i] for i in range(max(c)+1)];assert p==expected
    q=[]
    for i,a in enumerate(p):q.append(a-(2*q[i-2] if i>=2 else 0))
    assert q[-2:]==[0,0] and q[-3]>0
    assert [((q[i] if i<len(q)-2 else 0)+(2*q[i-2] if i>=2 else 0)) for i in range(len(p))]==p
    G=complement(H);seen=1
    while True:
        nxt=seen
        for i in range(n):
            if seen>>i&1:nxt|=G[i]
        if nxt==seen:break
        seen=nxt
    assert seen==(1<<n)-1
    print('PASS n=18 alpha=',len(p)-1,'cover=',n-len(p)+1,'P=',p,'Q=',q[:-2])

def first(core_masks,ext_masks):
    H=[((1<<10)-1)^(1<<i) for i in range(10)]+[m|(e<<10) for m,e in zip(core_masks,ext_masks)]
    for j,m in enumerate(core_masks):
        for i in range(10):
            if m>>i&1:H[i]|=1<<(10+j)
    return H

check(first([511,255,15,112,896,768,768,528],[224,240,240,240,14,15,15,15]),[1,18,93,205,356,449,392,232,89,20,2])
check(first([513,514,516,520,48,78,510,511],[240]*4+[15]*4),[1,18,92,205,354,449,392,232,89,20,2])
G=[0]*18
for S in [(0,1,2),(3,4),(5,6)]:
    for i in S:
        for j in S:
            if i!=j:G[i]|=1<<j
for j,m in enumerate([7,28,92,102,108,112,120,120,120,120,124],7):
    G[j]=m
    for i in range(7):
        if m>>i&1:G[i]|=1<<j
check(complement(G),[1,18,106,295,551,803,841,624,321,109,22,2])
