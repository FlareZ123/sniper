#!/usr/bin/env python3
"""Exhaustive first-column-normalized canonical R core completion, GF(2), d=3."""
from collections import Counter

def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&8:a^=11
    return c

def tr(a):return a^mul(a,a)^mul(mul(a,a),mul(a,a))
for a in range(1,8):assert len({mul(a,b) for b in range(8)})==8
W=[x for x in range(8) if tr(x)==0]
w1,w2=W[1:3]
assert (W,w1,w2)==([0,2,4,6],2,4)
def R(a,v):
    x=(w1 if v&1 else 0)^(w2 if v&2 else 0);y=v>>2
    return (mul(a,x)^mul(mul(a,a),y))|((mul(a,y)>>1)<<3)
F=[0]*32
for v in range(1,32):
    for a in range(8):F[v]|=1<<R(a,v)
    assert F[v].bit_count()==8
opts={v:[sum(1<<z for z in range(32) if not (F[v]>>(z^s))&1) for s in range(32)] for v in range(1,32)}
res=[];counts=[0]*6
def rec(c,vals):
    j=len(c);counts[j]+=1
    if j==5:
        assert all(not ((F[v]>>vals[v])&1) for v in range(1,32))
        res.append(tuple(c));return
    m=(1<<32)-1
    for v in range(1<<j):m&=opts[(1<<j)|v][vals[v]]
    if j==0:m&=sum(1<<z for z in range(0,32,8))
    while m:
        b=m&-m;m-=b;z=b.bit_length()-1
        rec(c+[z],vals+[s^z for s in vals])
rec([], [0])
blocks=Counter((a[0]>>3,a[1]>>3) for a in res)
assert counts==[1,3,48,486,1354,168]
assert blocks==Counter({(2,3):84,(3,1):84})
for a,b in blocks:
    assert a!=1 and b!=2 and (a^b)!=3
print("prefix counts",counts,"blocks",blocks,"missing evaluations verified")
