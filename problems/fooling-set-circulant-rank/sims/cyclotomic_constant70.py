#!/usr/bin/env python3
"""Deterministic finite diagnostics for the conductor-Mantel and exact-rank proofs.
Uses only the Python standard library. All rank tests are integer-polynomial exact.
"""
from functools import lru_cache
from itertools import combinations, product
from math import gcd, lcm, isqrt
from random import Random

@lru_cache(None)
def divisors(n):
    return tuple(sorted({d for k in range(1, isqrt(n)+1) if n % k == 0 for d in (k,n//k)}))

def phi(n):
    return sum(gcd(n,k)==1 for k in range(n))

def remainder(f,g):
    """Integer polynomial remainder; g monic, ascending coefficients."""
    f=list(f)
    while len(f)>=len(g):
        c=f[-1]
        if c:
            j=len(f)-len(g)
            for i,a in enumerate(g): f[j+i]-=c*a
        assert f.pop()==0
    return tuple(f)

def divide(f,g):
    f=list(f)
    q=[0]*(len(f)-len(g)+1)
    for j in reversed(range(len(q))):
        q[j]=f[j+len(g)-1]
        for i,a in enumerate(g): f[j+i]-=q[j]*a
    assert not any(f)
    return tuple(q)

@lru_cache(None)
def cyclo(d):
    f=(-1,)+(0,)*(d-1)+(1,)
    for e in divisors(d):
        if e!=d: f=divide(f,cyclo(e))
    assert f[-1]==1 and len(f)-1==phi(d)
    return f

def rank(f):
    return sum(len(cyclo(d))-1 for d in divisors(len(f)) if any(remainder(f,cyclo(d))))

def validate(f):
    assert f[0]==1 and all(f[i]*f[-i]==0 for i in range(1,len(f)))
    n=len(f)
    ds=[d for d in divisors(n) if any(remainder(f,cyclo(d)))]
    S={i for i in range(n) if n//gcd(i,n) in ds}
    assert len(S)==rank(f)
    assert {(i+j)%n for i in S for j in S}==set(range(n))
    return len(S)

def crt(a,b):
    assert gcd(a,b)==1 and b%2==1
    return tuple(int(k%a==0)-int(1<=k%b<=(b-1)//2) for k in range(a*b))

# 1. The divisor obstruction and the actual weighted covering graph.
num_triples=0
for n in range(1,501):
    ds=divisors(n)
    for d,e,f in product(ds,repeat=3):
        assert lcm(d,e)*lcm(e,f)*lcm(f,d)<=n*d*e*f
        num_triples+=1

# 2. Every triangle-free graph on <=5 vertices, several weightings.
num_graphs=0
rng=Random(70)
for v in range(1,6):
    pairs=list(combinations(range(v),2))
    for m in range(1<<len(pairs)):
        E={p for i,p in enumerate(pairs) if m>>i&1}
        if any((a,b) in E and (a,c) in E and (b,c) in E for a,b,c in combinations(range(v),3)):
            continue
        for _ in range(4):
            w=[rng.randrange(1,10) for _ in range(v)]
            assert 4*sum(w[a]*w[b] for a,b in E)<=sum(w)**2
            num_graphs+=1

# 3. Exhaust all signed normalized fooling functions for small n. No claim
# that this searches all rational coefficients. Test exact conductor ranks.
num_signed=0
for n in range(1,13):
    pairs=[(i,n-i) for i in range(1,(n+1)//2)]
    options=((0,0),(1,0),(-1,0),(0,1),(0,-1))
    best=n
    for vals in product(options,repeat=len(pairs)):
        f=[1]+[0]*(n-1)
        for (i,j),(a,b) in zip(pairs,vals): f[i],f[j]=a,b
        best=min(best,validate(f))
        num_signed+=1
    target={1:1,2:2,3:2,4:3,5:4,6:4,7:6,8:5,9:6,10:6,11:10}.get(n)
    if target is not None: assert best==target,(n,best,target)

# 4. Explicit exact-rank witnesses, including three-prime cases.
num_witnesses=0
for p in (2,3,5,7,11):
    for a in range(1,5):
        n=p**a
        if n>300: break
        if p==2:
            f=[int(i<n//2) for i in range(n)]
            target=n//2+1
        else:
            f=[0]*n; f[0]=1; f[n//p]=-1
            target=n-n//p
        assert validate(f)==target
        num_witnesses+=1
primes=(2,3,5,7,11,13,17)
for p,q in combinations(primes,2):
    assert validate(crt(p,q))==p+q-1
    num_witnesses+=1
for p,q,s in combinations(primes,3):
    if p*q*s>800: continue
    assert validate(crt(p*q,s))==p*q+s-1
    num_witnesses+=1

# 5. All rational-Galois support sets for small divisor counts: the exact
# graph proof works whenever the chosen integer threshold makes triangles
# arithmetically impossible. This checks coverage on actual residue sets.
num_supports=0
for n in range(2,121):
    ds=divisors(n)
    if len(ds)>8: continue
    strata={d:{i for i in range(n) if n//gcd(i,n)==d} for d in ds}
    for mask in range(1,1<<len(ds)):
        chosen=[d for i,d in enumerate(ds) if mask>>i&1]
        S=set().union(*(strata[d] for d in chosen))
        covered={(a+b)%n for a in S for b in S}
        if len(covered)!=n: continue
        D=max(chosen)
        # Smallest integer T with T^3>n*D^3 and T>D.
        T=D+1
        while T**3<=n*D**3: T+=1
        E=[(a,b) for a,b in combinations(chosen,2) if lcm(a,b)>=T]
        good={i for i in range(n) if n//gcd(i,n)>=T}
        sums=set().union(*({(x+y)%n for x in strata[a] for y in strata[b]} for a,b in E))
        w=sum(len(strata[a])*len(strata[b]) for a,b in E)
        assert good<=sums and len(good)<=w and 4*w<=len(S)**2
        num_supports+=1

print(f"PASS divisor triples={num_triples}; weighted graph cases={num_graphs}; signed functions={num_signed}; exact witnesses={num_witnesses}; Galois support covers={num_supports}")
