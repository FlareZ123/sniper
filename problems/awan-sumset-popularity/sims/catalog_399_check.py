#!/usr/bin/env python3
"""Exact certificate of the 399/100 uniform quartic collision coefficient.
Run with Python 3 (standard library only), adjacent to catalog_399.json.
Discovery search is irrelevant to completeness: check the listed identities,
nonlisted witnesses and every residue mod 30030, with conservative tail bounds.
"""
from pathlib import Path
import json
from math import isqrt, prod

S=10**12
P0=(2,3,5,7,11,13)
M=prod(P0)
T=10000
LIMIT=S//200

def prime_list(n):
    sieve=bytearray(b'\x01')*(n+1);sieve[0:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if sieve[p]:sieve[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if sieve[p]]

PRIMES=prime_list(T)

def B(a):return (a+1)*(a+2)*(a+3)*(a+4)//24

def up(n,d):return (S*n+d-1)//d

def lp(p,m):return up(1,p*p) if m==2 else 0

def li(p,m):
    if m==0:return 0
    if m==1:return up(p,p**4-p+1)
    assert m==2
    return up(2*p*p-1,p*(p**4-p+1))

def decode(entry):
    if 'base' in entry:
        a,b,c,d=entry['base']
    else:
        P,Q,K,a,b,c,d,s,r,u,v,w,z=entry['family']
        p=a**3*b-c*d**3;q=c**3*d-a*b**3;k=5*(a*b-c*d)
        assert min(P,Q,a,b,c,d,s,r,u,v,w,z)>0 and p*Q==q*P and p*K==k*P
        assert P*s*s-Q*r*r==K and u==z and u*z-v*w==1 and P*v==Q*w
        assert isinstance(entry['n'],int) and entry['n']>=0
        for _ in range(entry['n']):s,r=u*s+v*r,w*s+z*r
        assert P*s*s-Q*r*r==K
        xx=[abs(x) for x in (a*s-b*r,c*r+d*s,a*s+b*r,c*r-d*s)]
        assert all(x>=5 and x%2==1 for x in xx)
        a,b,c,d=((x-5)//2 for x in xx)
    assert min(a,b,c,d)>=0 and len({a,b,c,d})==4
    E=B(a)+B(b);assert E==B(c)+B(d)
    p=entry['prime'];assert p in PRIMES and p>=5
    assert E%p not in {B(x)%p for x in range(p)}
    return (a,b,c,d)

def tail(a,b,c,d):
    # Odd integer tail bounds: sum n^-2 <= 1/(2*(T-1)),
    # sum 3*n^-3 <= 3/(4*(T-1)^2), n odd > T.
    P=2*up(1,2*(T-1));I=2*up(3,4*(T-1)**2)
    for p in PRIMES:
        if p<=P0[-1]:continue
        for x,y in ((a,b),(c,d)):
            m=2 if (x-y)%p==0 else 1
            P+=lp(p,m);I+=li(p,m)
    return P,I

def main():
    entries=json.loads(Path(__file__).with_name('catalog_399.json').read_text())
    # Independent exhaustive residue loop, not the discovery bitset cover.
    rows=[]
    for e in entries:
        a,b,c,d=decode(e);P,I=tail(a,b,c,d)
        tab=[]
        for p in P0:
            cost=[]
            for h in range(p):
                m=int(h==a%p)+int(h==b%p);n=int(h==c%p)+int(h==d%p)
                cost.append((lp(p,m)+lp(p,n),li(p,m)+li(p,n)))
            tab.append(cost)
        rows.append((P,I,tab))
    worst=0;worst_h=None
    for h in range(M):
        best=10*S
        for P,I,tab in rows:
            for p,tt in zip(P0,tab):
                x,y=tt[h%p];P+=x;I+=y
            best=min(best,max(P,I))
        assert best<=LIMIT,(h,best,LIMIT)
        if best>worst:worst=best;worst_h=h
    print(f'{len(entries)} exact globally unlisted double collisions; {M} residue classes PASS')
    print(f'largest minimized combined rounded loss: {worst}/{S} at h={worst_h}; limit={LIMIT}/{S}')
    print(f'certified coefficient >= {4*S-2*worst}/{S} >= 399/100')

if __name__=='__main__':main()
