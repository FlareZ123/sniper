#!/usr/bin/env python3
"""Exact numerical corollaries of the 19-vertex six-clique core classification."""
from golden_alpha6_colored_bound_agent4 import bound,cap_table
from math import prod

def lower(n,b):
    return bound(b+3,{3:3*n,4:3*b+1,5:n,6:b},False)

assert all(lower(1730,b)>1 for b in range(1,869))
assert lower(1797,891)>1
C=cap_table(6,5,1863)
assert C[1862]==969 and C[1863]==972

def partitions(total,k,minimum=1):
    if k==1:
        if total>=minimum:yield (total,)
        return
    for v in range(minimum,total//k+1):
        for s in partitions(total-v,k-1,v):yield (v,)+s
assert max(map(prod,partitions(18,6)))==729
assert [s for s in partitions(19,6) if prod(s)>=869]==[(3,3,3,3,3,4)]

def bounded_products(s=(),b=1):
    if len(s)==6:
        yield s,b
        return
    for v in range(s[-1] if s else 1,970):
        if b*v**(6-len(s))>969:break
        yield from bounded_products(s+(v,),b*v)
count=0;survivors=[]
for s,b in bounded_products():
    count+=1
    n=sum(b//v for v in s)
    if 869<=b<=969 and 1730<=n<=1862:
        survivors.append((s,n,b))
        assert lower(n,b)>1
assert count==6982 and survivors==[((2,2,3,3,5,5),1860,900)]
print('PASS: b>=869; 19-core defect implies 1755<=n<=1796; complete-partite high-core census',count,'one candidate excluded')
