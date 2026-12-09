#!/usr/bin/env python3
"""Exact degree-nine subfield-invariant binary trace quotient census."""
from collections import Counter
N,Q,K=511,512,73
POLY=0x211
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&Q:a^=POLY
    return z
def power(a,b):
    z=1
    while b:
        if b&1:z=mul(z,a)
        a=mul(a,a);b>>=1
    return z
def trace(a):
    z=0
    for _ in range(9):z^=a;a=mul(a,a)
    assert z in (0,1)
    return z
assert all(power(x,N)==1 for x in range(1,Q))
xs=[power(2,7*i)for i in range(K)]
assert len(set(xs))==K and power(2,73)!=1 and power(2,511)==1
G=[(1<<K)-1]
for d in (3,6):
    for b in range(9):G.append(sum(trace(mul(1<<b,power(x,(1<<d)-1)))<<i for i,x in enumerate(xs)))
# Verify restriction rank 19, so every word is visited exactly once.
piv={}
for a in G:
    while a:
        h=a.bit_length()-1
        if h in piv:a^=piv[h]
        else:piv[h]=a;break
assert len(piv)==19
H=Counter();w=0;best=K;cs=[]
for i in range(1<<19):
    if i:w^=G[(i&-i).bit_length()-1]
    k=w.bit_count();H[k]+=1
    if k and k<=best:
        if k<best:best=k;cs=[]
        cs.append(i^(i>>1))
assert sum(H.values())==1<<19 and H[0]==1 and best==19 and len(cs)==73
assert all(H[k]==H[K-k]for k in H)
print('histogram',sorted(H.items()))
print('minimum',best,'full',best*7,'mincount',len(cs),'witness',hex(cs[0]))
