#!/usr/bin/env python3
"""Exact additional rows for the raw 1/19 clique deficit bound."""
from pathlib import Path
from hashlib import sha1
from math import gcd
import clique_nineteen10 as base

source=Path(base.__file__).read_bytes()
assert sha1((f'blob {len(source)}\0').encode()+source).hexdigest()=='f2c3754e30429b18ed59147c260a321429ffd696'

def relaxed_profiles():
    for n in range(19,180):
        if gcd(n,255255)!=1 or n%4==0:
            continue
        divs=[j for j in range(1,n) if n%j==0]
        for c in range(1,n):
            for b in range(1,(n+3-4*c)//2+1):
                hi=min(n-2*c+1,(209*b*c+11)//(12*n))
                if hi<2*b+c-1:
                    continue
                L=min(n//2+2*b-1 if 2*k==n else
                      (2*base.ceil(b,j)-1)*j+(base.ceil(b,k)+base.ceil(c,k)-1)*k
                      for j in divs for k in divs if gcd(j,k)==1 and
                      2*j!=n and (2*k!=n or j==1))
                lo=max(2*b+c-1,min(b+2*c+int(b>=4),L))
                if lo<=hi:
                    yield n,b,c,lo,hi,n+3-2*b-4*c

def main():
    base.main()
    old={(n,b,c):(lo,hi,z) for n,b,c,lo,hi,z in base.profiles()}
    new=list(relaxed_profiles())
    extra=[(n,b,c,lo,hi,z) for n,b,c,lo,hi,z in new
           if (n,b,c) not in old or lo<old[n,b,c][0] or hi>old[n,b,c][1]]
    assert len(new)==44
    assert extra==[(67,15,10,39,39,0),(73,16,11,42,42,0),(79,15,13,42,43,0)]
    for n,b,c,lo,hi,z in extra:
        assert n%2==1 and z==0 and min(b,c)>=2 and b+c-1<=n-2
        C=base.ap(n,0,c)
        assert all(not base.good(n,base.ap(n,i,b),C,lo,hi) for i in range(n))
    print('PASS relaxed profiles',len(new),'extra interval rows',extra)

if __name__=='__main__':
    main()
