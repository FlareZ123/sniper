"""Seeded numerical diagnostics of the analytic unimodality/search theorem."""
import math, random

def hill(lo, hi, f, maximize=True):
    sign=1 if maximize else -1
    while lo < hi:
        m=(lo+hi)//2
        if sign*f(m) < sign*f(m+1):
            lo=m+1
        else:
            hi=m
    return lo

def two_cliques(n,k,a,b,r):
    s=n-r
    return 2.0**b*k*(r**a+s**a)+3.0**b*((r-k)*(r-1)**a+(s-k)*(s-1)**a)

def check(n,k,a,b,lo,maximize):
    hi=n//2
    if hi<lo:return False
    f=lambda r:two_cliques(n,k,a,b,r)
    z=hill(lo,hi,f,maximize)
    v=f(z); vals=[f(r) for r in range(lo,hi+1)]
    want=(max if maximize else min)(vals)
    assert abs(v-want) <= 1e-10*max(1.,abs(want)),(n,k,a,b,z,v,want)
    return True

rng=random.Random(860913)
counts=[0,0,0,0]
for _ in range(12000):
    n=rng.randrange(6,500); k=rng.randrange(1,max(2,n//2)); a=rng.uniform(.0001,.9999); b=-rng.uniform(.0001,30)
    counts[0]+=check(n,k,a,b,max(k+1,16),True)
    counts[1]+=check(n,1,a,b,3,True)
    p=rng.uniform(.0001,.9999); b=rng.uniform(.0001,30)
    counts[2]+=check(n,1,-p,b,5,False)
    p=rng.uniform(1,10)
    if n//2>=3:
        f=lambda r:two_cliques(n,1,-p,b,r)
        v=f(n//2); want=min(f(r) for r in range(3,n//2+1))
        assert abs(v-want) <= 1e-10*max(1.,abs(want))
        counts[3]+=1
print('PASS cases (general positive, one-bridge positive, one-bridge fractional negative, one-bridge a<=-1):',counts)
