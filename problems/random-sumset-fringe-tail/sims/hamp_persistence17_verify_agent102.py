#!/usr/bin/env python3
"""All-n h=17 nondivot via h=16/17 left signs plus literal right counts."""
from hamp_persistence16_verify_agent102 import G, coefficients, cutoff
s,N,_=cutoff(G[17],G[16])
assert (s,N)==(1,99)
a,b=(coefficients(G[h],N) for h in (16,17))
assert [n for n in range(1,N+1) if b[n-1]<a[n-1]]==[17,18,19]
expected={17:(15635,0,0),18:(47474,31304,0),19:(96676,94885,62732)}
for n in (17,18,19):
    c=[0]*max(n,19)
    for mask in range(1,1<<n):
        h=sum(bool(mask&(mask>>k)) for k in range(1,n))
        c[h]+=1
    assert tuple(c[16:19])==expected[n]
    assert c[18]<=c[17]
    print("literal PASS",n,c[16:19])
print("PASS: h=17 is never a strict divot; all n")
