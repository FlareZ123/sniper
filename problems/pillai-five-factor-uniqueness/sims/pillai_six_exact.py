#!/usr/bin/env python3
"""Global six-factor Pillai census, no bound on n.
Requires Python 3 and SymPy (factorint only as untrusted factor producer).
All factor claims checked by product and recursive Lucas primality certificates.
"""
from bisect import bisect_left, bisect_right
from collections import Counter
from functools import lru_cache
from math import gcd, isqrt, prod
from sympy import factorint


def prime_sieve(n):
    s = bytearray(b'\x01')*(n+1)
    s[:2] = b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if s[p]: s[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if s[p]]


def factors(n):
    f={int(p):int(e) for p,e in factorint(n).items()}
    assert all(p>=2 and e>=1 for p,e in f.items())
    assert prod(p**e for p,e in f.items())==n
    return f


@lru_cache(maxsize=None)
def lucas(n):
    """Prove prime, or abort. Complete factorization of n-1 is certified recursively."""
    if n==2: return True
    assert n>2 and n%2==1
    f=factors(n-1)
    assert all(lucas(p) for p in f)
    for a in range(2,min(n,10000)):
        if pow(a,n-1,n)==1 and all(gcd(pow(a,(n-1)//p,n)-1,n)==1 for p in f):
            return True
    raise AssertionError(('no Lucas certificate',n))


def prime(n):
    if n<2: return False
    if n%2==0: return n==2
    if any(pow(a,n-1,n)!=1 for a in (2,3,5) if a<n): return False
    f=factors(n)
    if f!={n:1}:
        assert any(1<p<n for p in f)
        return False
    return lucas(n)


def divisors(f):
    d=[1]
    for p,e in f.items():
        old=d[:]
        for k in range(1,e+1):d.extend(p**k*x for x in old)
    return d


def tasks():
    counts=Counter(); records=[]
    # This is a sieve capacity, NOT a search cutoff: every derived cap is checked.
    P=prime_sieve(100000)
    def dfs(A,B,r,ps,c=None):
        counts[r]+=1
        m=ps[-1]+1 if ps else 2
        # All quotients even, and if all primes odd then c=2 mod 8.
        step,res=(8,2) if ps and ps[0]>2 else (2,0)
        U=(B*2**r-1)//A;U-=(U-res)%step
        L=B*(2*m-1)**r//(A*m**r)+1;L+=(res-L)%step
        if c is not None:
            if c<L or c>U or c%step!=res:return
            L=U=c
        if L>U:return
        for c0 in range(L,U+1,step):
            # Six factors, c=62 impossible: odd case mod 8; even case c<48.
            if c0==62:continue
            D=2**r*B-c0*A
            assert D>0
            if r==2:
                K=4*B*B-D*(B+1)
                if K>0:records.append((ps,A,B,c0,D,K))
                continue
            # The post-extension strict upper bound requires q>2^(r-1)*B/D.
            low=max(m,(2**(r-1)*B)//D+1)
            cap=(r*2**(r-1)*B-1)//D
            if low>cap:continue
            if B*(2*low-1)**r>=c0*A*low**r:continue
            a,b=low,cap+1
            while a+1<b:
                x=(a+b)//2
                if B*(2*x-1)**r<c0*A*x**r:a=x
                else:b=x
            cap=a
            assert cap<=100000,('increase sieve capacity',cap)
            for q in P[bisect_left(P,low):bisect_right(P,cap)]:
                if B%q==0 or gcd(A,2*q-1)>1:continue
                dfs(A*q,B*(2*q-1),r-1,ps+(q,),c0)
    dfs(1,1,6,())
    assert len(set(records))==len(records)
    print('PREFIXES',sorted(counts.items()),'TASKS',len(records),'MAX K',max(rec[-1] for rec in records),flush=True)
    return records


def solve():
    counts=Counter();hits=[]
    for ps,A,B,c,D,K in tasks():
        f=factors(K)
        assert all(lucas(p) for p in f)
        counts[c,'tasks']+=1
        for u in divisors(f):
            if u*u>=K:continue
            v=K//u
            counts[c,'pairs']+=1
            x,rx=divmod(u+2*B,D);y,ry=divmod(v+2*B,D)
            if rx or ry or x<=ps[-1]:continue
            counts[c,'integral']+=1
            if not prime(x) or not prime(y):continue
            pp=ps+(x,y);n=prod(pp)
            assert len(pp)==len(set(pp))==6
            assert prod(2*p-1 for p in pp)+1==c*n
            hits.append((n,pp,c));print('HIT',hits[-1],flush=True)
    print('COUNTS',sorted(counts.items()),flush=True)
    print('LUCAS',lucas.cache_info(),flush=True)
    assert hits==[(8193613126657808805087106,(2,13,151,34649,64783,929765438293),46)]
    print('PASS: global classification for omega(n)=6')

if __name__=='__main__':solve()
