#!/usr/bin/env python3
"""Exact high-deletion-prime remainder for square constant discriminant.

SymPy is used only to propose factorizations. Products and primality are
checked by exact recursive Lucas certificates (full factorization of n-1).
No probabilistic prime claims are used in the coverage.
"""
from sympy import factorint
from functools import lru_cache
from math import gcd, isqrt, prod
import sys

@lru_cache(None)
def factors(n):
    assert n >= 1
    fs=tuple(sorted((int(q),int(e)) for q,e in factorint(n).items()))
    assert all(q>=2 and e>=1 for q,e in fs)
    assert prod(q**e for q,e in fs)==n
    return fs

@lru_cache(None)
def prime_certificate(n):
    if n==2:
        return True
    assert n>2 and n%2==1
    fs=factors(n-1)
    for q,_ in fs:
        assert q<n and prime_certificate(q)
        # For each prime divisor q of n-1, exhibit an element whose
        # order modulo every prime divisor of n contains the full q-part.
        for a in range(2,min(n,10000)):
            if pow(a,n-1,n)==1 and gcd(pow(a,(n-1)//q,n)-1,n)==1:
                break
        else:
            raise AssertionError(('no prime certificate',n,q))
    # Every prime divisor of n is 1 mod n-1, hence is n.
    return True

def run(Kmax):
    assert 2<=Kmax<=256
    nf=large=shapes=0
    for K in range(2,Kmax+1,2):
        z=K*K-1
        for k in (K,-K):
            for r in range(9):
                L=8*k**3-2*k+r
                for sigma in (1,-1):
                    a=32*sigma*k**3-48*k*k+16
                    b=32*k*(sigma-k)*z+L
                    R=b*b+a*b-z*a*a
                    assert R!=0,('zero resultant',K,k,r,sigma)
                    nf+=1
                    for d,e in factors(abs(R)):
                        assert prime_certificate(d)
                        if d<max(2049,512*K**3):
                            continue
                        large+=1
                        delta=4*d+4*K*K-3
                        t=isqrt(delta)
                        if t*t!=delta:
                            continue
                        s=(1+t)//2
                        assert s*(s-1)+1-K*K==d
                        shapes+=1
                        print('unresolved high shape',K,k,r,sigma,d,s)
                        raise AssertionError('high shape requires further exact solving')
        if K%20==0 or K+2>Kmax:
            print('K<=',K,'resultants=',nf,'large_prime_factors=',large,
                  'high_shapes=',shapes,'certified_primes=',prime_certificate.cache_info().currsize,flush=True)

if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 100)
