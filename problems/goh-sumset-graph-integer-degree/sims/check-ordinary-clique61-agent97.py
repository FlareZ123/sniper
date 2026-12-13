#!/usr/bin/env python3
"""Independent witness and complete-row checker, for the unsharded ordinary run."""
from collections import Counter
import sys
p=61
rows=[(b,c,s) for b in range(1,p) for c in range(1,p-b+1)
      if b+2*c<=33 for s in range(2*b+c-1,p-2*c+4) if 86*b*(c-1)>=234*s]
assert len(rows)==131
def decode(x):
    x=int(x)
    assert 0<=x<1<<p
    return {i for i in range(p) if x>>i&1}
def canon(B,C):
    return min((sum(1<<((d*(x-t))%p) for x in B),
                sum(1<<((d*(x-t))%p) for x in C))
               for d in range(1,p) for t in range(p))
target=canon(set(range(13)),set(range(21,31)))
seen=set(); hits=Counter(); counts=[0]*7; pending=[]
for line in open(sys.argv[1]):
    a=line.split()
    if a[0]=='WIT':
        B,C,S=map(decode,a[1:])
        assert B.isdisjoint(C)
        assert S=={(x+y)%p for x in B for y in B|C}
        assert not S.intersection((x+y)%p for x in C for y in C if x!=y)
        assert (len(B),len(C),len(S))==(13,10,43)
        assert canon(B,C)==target
        pending.append((len(B),len(C),len(S)))
        continue
    assert a[0]=='ROW' and len(a)==13
    k,b,c,s=map(int,a[1:5]); mode=a[5]
    assert 0<=k<len(rows) and rows[k]==(b,c,s)
    assert mode in ('AP3','APFREE') and (k,mode) not in seen
    seen.add((k,mode)); v=list(map(int,a[6:]))
    assert len(pending)==v[-1] and all(x==(b,c,s) for x in pending)
    hits[(b,c,s)]+=v[-1];pending=[]
    counts=[x+y for x,y in zip(counts,v)]
assert not pending and len(seen)==2*len(rows)
assert +hits==Counter({(13,10,43):40})
assert counts==[220029228,25805764,192681482,1532892,3920955,1540189,40]
print("PASS: 131 profiles, 262 completed subrows, 40 equality witnesses in one affine orbit")
