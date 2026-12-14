#!/usr/bin/env python3
"""Exact finite extension of MO 518397 beyond 2^32; independent SymPy implementation.

Example: python primeblock_beyond_u32.py 20163 20165
Requires SymPy 1.14.0; uses integer prime counting, sieve, factorization,
modular powering and exact integer determinant on low-order principal matrix.
"""
import sys
from hashlib import sha256
from time import monotonic
from sympy import primerange, primepi, factorint, Matrix

first = int(sys.argv[1]) if len(sys.argv)>1 else 20163
last = int(sys.argv[2]) if len(sys.argv)>2 else first
assert 20163 <= first <= last <= 20172
start = first*(first-1)//2 - 1
end = last*(last+1)//2 - 1
lo, hi = 2**32-750000, 2**32+6000000
anchor = int(primepi(lo-1))
primes = list(primerange(lo,hi))
assert anchor <= start and end <= anchor+len(primes)
print("ANCHOR", lo,hi,anchor,len(primes),"blocks",first,last,flush=True)
digest=sha256(); count=lowcount=maxlow=collisions=bad=0; t0=monotonic()
for n in range(first,last+1):
    s=n*(n-1)//2-1; e=s+n
    P=primes[s-anchor:e-anchor]
    assert len(P)==n and P==sorted(P)
    W=P[-1]-P[0]; low=[]
    for j,p in enumerate(P):
        d=p-1
        for q in factorint(d):
            while d%q==0 and pow(2,d//q,p)==1:
                d//=q
        assert pow(2,d,p)==1
        assert all(pow(2,d//q,p)!=1 for q in factorint(d))
        digest.update(f"{n},{s+j},{p},{d}\n".encode())
        if d<=W: low.append((p,d))
        count+=1
    lowcount+=len(low);maxlow=max(maxlow,len(low))
    for i in range(len(low)):
        for j in range(i+1,len(low)):
            a,b=low[i],low[j]
            if all(((r-1)%a[1]==0)==((r-1)%b[1]==0) for r in P):
                collisions+=1
    # SymPy's zero-dimensional matrix constructor accepts [] as a 0x0 matrix.
    A=Matrix([[int((p-1)%d==0) for _,d in low] for p,_ in low])
    determinant=int(A.det()) if low else 1
    if determinant!=1: bad+=1
    print("BLOCK",n,"zero-based ranks",s,e-1,"primes",P[0],P[-1],
          "W",W,"low",low,"det",determinant,
          "seconds",round(monotonic()-t0,2),flush=True)
print("SUMMARY",first,last,"count",count,"lowcnt",lowcount,
      "maxlow",maxlow,"collisions",collisions,"bad",bad,
      "sha256",digest.hexdigest(),flush=True)
