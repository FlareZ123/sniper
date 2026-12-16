#!/usr/bin/env python3
"""Exact small-instance diagnostics; standard library only.

Checks CRT conflict identity, prime-power separation, signed partial-permutation
CSP reduction, and the anchored all-one nearest-codeword reduction. These tests
illustrate, rather than replace, the mathematical proofs.
"""
from itertools import product, combinations
from math import gcd, lcm
from random import Random

rng = Random(12012026)

def crt_score(congs, t):
    return sum(t % m == a % m for m, a in congs)

def compatible(c, d):
    m,a = c; n,b = d
    return (a-b) % gcd(m,n) == 0

def independent_opt(congs):
    return max((len(S) for k in range(len(congs)+1)
                for S in combinations(congs,k)
                if all(compatible(c,d) for c,d in combinations(S,2))))

for _ in range(250):
    congs = [(m := rng.randint(1,10), rng.randrange(m)) for _ in range(rng.randint(0,9))]
    L = lcm(*(m for m,a in congs))
    assert max(crt_score(congs,t) for t in range(L)) == independent_opt(congs)
print('CRT conflict/MIS identity: 250 cases')

families = ((2,4,8),(3,9),(5,))
for _ in range(150):
    blocks = [[(m := rng.choice(F), rng.randrange(m)) for _ in range(rng.randrange(6))]
              for F in families]
    congs = [c for B in blocks for c in B]
    L = lcm(*(m for m,a in congs))
    opt = sum(max(crt_score(B,t) for t in range(lcm(*(m for m,a in B)))) for B in blocks)
    assert opt == max(crt_score(congs,t) for t in range(L))
print('Prime-power separation: 150 cases')

primes = (5,7,11,13)
# Binary-label constraints on two to four variables, nonempty arbitrary relations.
# Directly evaluate the two swap samples from each tuple-cycle for every exponent.
checked_exponents = 0
for _ in range(120):
    n = rng.randrange(2,5)
    edges = [(i,j,{(a,b) for a,b in product((1,2),repeat=2) if rng.random()<.6})
             for i,j in combinations(range(n),2)]
    tuples = []
    for i,j,R in edges:
        p,q = primes[i],primes[j]
        for a,b in R:
            h = next(t for t in range(p*q) if t%p==a and t%q==b)
            assert h != 0 and h != (-h)%(p*q)
            tuples.append((i,j,p*q,h))
    def source_score(labels):
        return sum((labels[i],labels[j]) in R for i,j,R in edges)
    source_opt = max(source_score(labels) for labels in product((1,2),repeat=n))
    opt = 0
    for residues in product(*(range(p) for p in primes[:n])):
        labels = [min(t,p-t) if min(t,p-t) in (1,2) else 1
                  for p,t in zip(primes,residues)]
        score = 0
        for i,j,L,h in tuples:
            p,q=primes[i],primes[j]
            # Score of (0,h),(h,0) under rotation by the compatible exponent.
            score += (residues[i]==h%p and residues[j]==h%q)
            score += (residues[i]==(-h)%p and residues[j]==(-h)%q)
        assert score <= source_score(labels)
        opt = max(opt,score)
        checked_exponents += 1
    assert opt == source_opt
print(f'Signed cyclic CSP reduction: 120 cases, {checked_exponents} residue assignments')

def parity(x): return x.bit_count() & 1

def code_err(rows,x): return sum(parity(a&x)!=b for a,b in rows)
checked_shears=0
for _ in range(220):
    n = rng.randrange(0,5)
    rows=[(rng.randrange(1<<n),rng.randrange(2)) for _ in range(rng.randrange(1,9))]
    m=len(rows)
    L=1 << ((2*m).bit_length())
    s=1<<n
    anchors=[s|(z<<(n+1)) for z in range(L)]
    data=[a|((1-b)*s)|(i<<(n+1)) for i,(a,b) in enumerate(rows,1) if a or b]
    vectors=anchors+data
    assert len(set(vectors))==len(vectors) and all(vectors)
    target_opt=min(code_err(rows,x) for x in range(1<<n))
    optimum=len(vectors)
    for lam in range((1<<(n+1))*L):
        err=sum(parity(v&lam)==0 for v in vectors)
        proper=(lam&s and lam>>(n+1)==0)
        if proper: assert err==code_err(rows,lam&((1<<n)-1))
        else: assert err>=L//2>m
        optimum=min(optimum,err)
        checked_shears+=1
    assert optimum==target_opt
print(f'Anchored nearest-codeword reduction: 220 cases, {checked_shears} shears')
