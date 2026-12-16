"""Deterministic recursive full-factor Pocklington certificates for large primes."""
from functools import lru_cache
from math import gcd,prod
import sympy as S
@lru_cache(None)
def prove_prime(n):
    n=int(n)
    if n<2**64:return n>1 and bool(S.isprime(n))
    fac={int(q):int(e) for q,e in S.factorint(n-1).items()}
    assert prod(q**e for q,e in fac.items())==n-1 and all(prove_prime(q) for q in fac)
    for q in fac:
        for a in range(2,10000):
            if pow(a,n-1,n)==1 and gcd(pow(a,(n-1)//q,n)-1,n)==1:break
        else:raise AssertionError(('Pocklington witness not found',n,q))
    return True
@lru_cache(None)
def factorcert(n):
    fac={int(q):int(e) for q,e in S.factorint(n).items()}
    assert prod(q**e for q,e in fac.items())==n and all(prove_prime(q) for q in fac)
    return fac
