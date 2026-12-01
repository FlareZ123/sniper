#!/usr/bin/env python3
"""Three exact order-18 witnesses, independently count every clique of the complement."""
from collections import Counter
def complement_witness(core,rows,out):
    n=core+len(rows);adj=[0]*n
    for i in range(core):adj[i]=(1<<core)-1-(1<<i)
    for i,m in enumerate(rows):
        adj[core+i]=m|(out[i]<<core)
        for j in range(core):
            if m>>j&1:adj[j]|=1<<(core+i)
    for i in range(n):assert not(adj[i]>>i&1) and all(bool(adj[i]>>j&1)==bool(adj[j]>>i&1) for j in range(n))
    good=bytearray(1<<n);good[0]=1;cnt=Counter({0:1})
    for s in range(1,1<<n):
        a=s&(s-1);v=(s&-s).bit_length()-1
        if good[a] and a&adj[v]==a:good[s]=1;cnt[s.bit_count()]+=1
    c=[cnt[i] for i in range(max(cnt)+1)];q=[]
    for i,a in enumerate(c):q.append(a-(2*q[i-2] if i>=2 else 0))
    assert q[-2:]==[0,0];q=q[:-2]
    reach=1;full=(1<<n)-1
    while True:
        old=reach
        for i in range(n):
            if reach>>i&1:reach|=full^(adj[i]|(1<<i))
        if reach==old:break
    assert reach==full
    return c,q
A=complement_witness(10,[511,255,15,112,896,768,768,528],[224,240,240,240,14,15,15,15])
B=complement_witness(10,[513,514,516,520,48,78,510,511],[240]*4+[15]*4)
assert A==([1,18,93,205,356,449,392,232,89,20,2],[1,18,91,169,174,111,44,10,1])
assert B==([1,18,92,205,354,449,392,232,89,20,2],[1,18,90,169,174,111,44,10,1])
cols=[7,28,92,102,108,112,120,120,120,120,124]
rows=[sum(1<<i for i,t in enumerate(cols) if not(t>>j&1)) for j in range(7)]
parts=[{0,1,2},{3,4},{5,6}]
out=[sum(1<<v for v in range(7) if all((u in p)!=(v in p) or u not in p for p in parts)) for u in range(7)]
C=complement_witness(11,rows,out)
assert C==([1,18,106,295,551,803,841,624,321,109,22,2],[1,18,104,259,343,285,155,54,11,1])
print("PASS: three exact 18-vertex connected witnesses",A,B,C,sep="\n")
