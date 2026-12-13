"""Exact coefficient tests for simultaneous interval truncation.
No test is used as a premise of the analytic proof."""
from math import comb
from random import Random

def conv(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:z[i+j]+=x*y
    return z

def row(alpha,d,n,r,s):
    return [comb(d-alpha*n+alpha*k,k) if r<=k<=n-s else 0 for k in range(n+1)]

def check(alpha,d,n,r,s):
    a,b,c=(row(alpha,d,j,r,s) for j in (n-1,n,n+1))
    D=[u-v for u,v in zip(conv(b,b),conv(a,c))]
    assert min(D)>=0,(alpha,d,n,r,s,D)
    return len(D)

cases=coeffs=0
for alpha in range(1,11):
    for N in range(2,11):
        for remainder in range(alpha):
            d=alpha*N+remainder
            for n in range(1,N):
                for r in range(n+1):
                    for s in range(n-r+1):
                        coeffs+=check(alpha,d,n,r,s);cases+=1
rng=Random(4513)
for _ in range(5000):
    alpha=rng.randrange(1,101);N=rng.randrange(2,81);d=alpha*N+rng.randrange(alpha)
    n=rng.randrange(1,N);r=rng.randrange(n+1);s=rng.randrange(n-r+1)
    coeffs+=check(alpha,d,n,r,s);cases+=1
print(f'PASS: {cases} exact truncated triples, {coeffs} coefficients')
