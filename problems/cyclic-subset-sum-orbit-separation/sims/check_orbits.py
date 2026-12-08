from math import gcd, comb, isqrt
from functools import lru_cache

@lru_cache(None)
def divisors(n):
    return tuple(sorted({d for i in range(1, isqrt(n)+1) if n%i==0 for d in (i,n//i)}))

@lru_cache(None)
def mobius(n):
    return 1 if n==1 else -sum(mobius(d) for d in divisors(n) if d<n)

@lru_cache(None)
def ram(d,l):
    return sum(e*mobius(d//e) for e in divisors(gcd(d,l)))

def value(n,k,l):
    s=sum((-1)**(k+k//d)*comb(n//d,k//d)*ram(d,l) for d in divisors(gcd(n,k)))
    assert s%n==0
    return s//n

# Independent literal subset recurrence, all sizes and residues.
dp_cases=0
for n in range(2,81):
    dp=[[0]*n for _ in range(n+1)]; dp[0][0]=1
    for a in range(n):
        for k in range(a+1,0,-1):
            for l in range(n):
                dp[k][l]+=dp[k-1][(l-a)%n]
    for k in range(1,n):
        for l in range(n):
            assert dp[k][l]==value(n,k,l),(n,k,l)
            dp_cases+=1

# Exact comparison and first-divisor sign, not just numerical distinctness.
cases=pairs=0
for n in range(2,501):
    for k in range(1,n//2+1):
        ds=divisors(gcd(n,k))
        if len(ds)==1: continue
        vals=[value(n,k,l) for l in ds]
        for i,a in enumerate(ds):
            for j in range(i):
                b=ds[j]
                d=next(d for d in ds if ram(d,a)!=ram(d,b))
                delta=ram(d,a)-ram(d,b)
                assert abs(delta)==d
                assert (vals[i]-vals[j])*((-1)**(k+k//d))*delta>0,(n,k,a,b)
                pairs+=1
        cases+=1
print(f'PASS: {dp_cases} literal DP entries; {cases} noncoprime parameter pairs; {pairs} signed orbit comparisons')
