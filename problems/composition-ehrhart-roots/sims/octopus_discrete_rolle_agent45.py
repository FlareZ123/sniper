"""Exact diagnostics for octopus Ehrhart roots, Agent45.
No finite diagnostic is a premise of the analytic proof.
"""
from functools import lru_cache
from math import comb, factorial, prod

def sign(x):
    return (x > 0) - (x < 0)

def fall(x, d, den=1):
    return prod(x-den*j for j in range(d))

@lru_cache(None)
def terms(n,j):
    return [fall((n-i)*j,n,n) for i in range(n+1)]

def val(n,k,j):
    return sum((-1)**i*comb(k,i)*x for i,x in enumerate(terms(n,j)[:k+1]))

def difference(n,k,v,x):
    return sum((-1)**(k-i)*comb(k,i)*prod(x+i-j*v for j in range(n)) for i in range(k+1))

def literal_count(n,k,t):
    return sum((-1)**i*comb(k,i)*comb((n-i)*(t+1),n)
               for i in range(k+1) if (n-i)*(t+1)>=n)

if __name__=="__main__":
    identities=0
    for n in range(1,21):
        for k in range(n+1):
            m=n-k
            assert difference(n,k,1,m)==factorial(n)
            for v in range(1,7):
                # clearing u=1/v denominators from inclusion-exclusion
                assert difference(n,k,v,m)==sum((-1)**i*comb(k,i)*fall(n-i,n,v) for i in range(k+1))
                identities+=1
    grids=0
    for n in range(2,61):
        for k in range(1,n):
            ss=[(-1)**(n-k)]+[sign(val(n,k,j)) for j in range(1,n+1)]
            ss=[s for s in ss if s]
            assert sum(a!=b for a,b in zip(ss,ss[1:]))==n-k
            grids+=1
    print(f"PASS {identities} difference identities and {grids} full-grid sign diagnostics")
