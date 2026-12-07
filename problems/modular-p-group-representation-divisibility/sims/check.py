#!/usr/bin/env python3
"""Independent diagnostics; proof is analytic."""
from functools import lru_cache

@lru_cache(None)
def gaussian(n,k,q):
    if k < 0 or k > n: return 0
    if n == 0: return 1
    return q**k*gaussian(n-1,k,q) + gaussian(n-1,k-1,q)

def coeff(k,r,q):
    return (-1)**(k-r)*q**((k-r)*(k-r+1)//2)*gaussian(k-1,r-1,q)

def bound(n,d):
    if n == 0: return 0
    r=(n+d-1)//d
    return min((k-r)*(k-r+1)//2 + k*(((d-1)*(n-k)+d-1)//d)
               for k in range(r,n+1))

if __name__=='__main__':
    tests=0
    for q in (2,3,4,5,7,9,16):
        for s in range(1,51):
            for r in range(1,s+1):
                assert sum(coeff(k,r,q)*gaussian(s,k,q) for k in range(r,s+1))==1
                for k in (r,s):
                    assert coeff(k,r,q)==sum((-1)**j*q**(j*(j-1)//2)*gaussian(k,j,q) for j in range(k-r+1))
                tests+=1
    print('Gaussian identities:',tests,'PASS')
    for d in range(2,101):
        for n in range(1,301):
            r=(n+d-1)//d
            assert 2*d*bound(n,d)>=min(2*(d-1)*r*(n-r),d*(n-r)*(n-r+1))
    print('Endpoint bound: 29700 PASS')
