#!/usr/bin/env python3
"""Exact weighted Boolean equality via carry-save reduction and binary parity."""
from collections import defaultdict

def weighted_equal(c, terms, target):
    # Move signed weights to positive weights on complementary literals.
    weights=defaultdict(int)
    for w,v in terms:
        if w<0:target-=w;w=-w;v=-v
        if not w or v==c.F:continue
        if v==c.T:target-=w
        else:weights[v]+=w
    # Combine opposite polarities and fixed offsets.
    for v in tuple(weights):
        if v<=0:continue
        q=min(weights[v],weights.get(-v,0))
        if q:weights[v]-=q;weights[-v]-=q;target-=q
    if target<0 or target>sum(weights.values()):c.add();return
    bits=defaultdict(list)
    for v,w in sorted(weights.items()):
        j=0
        while w:
            if w&1:bits[j].append(v)
            w>>=1;j+=1
    def xor(a,b):return c.OR(c.AND(a,-b),c.AND(-a,b))
    j=0
    while j<=max(max(bits,default=0),target.bit_length()):
        col=bits[j]
        while len(col)>=3:
            a,b,d=col.pop(),col.pop(),col.pop()
            x=xor(a,b)
            col.append(xor(x,d))
            bits[j+1].append(c.OR(c.AND(a,b),c.AND(x,d)))
        wanted=(target>>j)&1
        if len(col)==2:
            a,b=col
            c.iff(a,-b if wanted else b)
            bits[j+1].append(c.AND(a,b))
        elif col:c.add(col[0] if wanted else -col[0])
        elif wanted:c.add()
        j+=1
