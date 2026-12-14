"""Finite diagnostics for the exact lattice cover and small-direction sieve."""
from itertools import product
from math import gcd, prod
import random


def valuation(n,p):
    if n==0: return float('inf')
    n=abs(n); j=0
    while n%p==0: n//=p; j+=1
    return j


def F(form,x,y):
    a,b,c,d=form
    return a*y**3+b*x*y*y+c*x*x*y+d*x**3


def disc(form):
    a,b,c,d=form
    return b*b*c*c-4*a*c**3-4*b**3*d-27*a*a*d*d+18*a*b*c*d


forms=[(1,0,0,2),(2,0,0,1),(3,1,1,1),(1,1,-1,2),(-2,3,4,-1),(3,0,-1,0),(6,2,-3,1)]
lattice_cases=pair_cases=0
for form,(p,e) in product(forms,[(2,j) for j in range(1,7)]+[(3,j) for j in range(1,5)]+[(5,j) for j in range(1,4)]+[(7,j) for j in range(1,3)]):
    delta=disc(form); assert delta!=0
    b=valuation(delta,p)//2
    q=p**e; J=(e+2)//3
    lattices=[(p**J,1,0,0)]
    for j in range(J):
        g=p**j; m=p**(e-3*j)
        for orient in [0,1]:
            roots=[r for r in range(m) if (F(form,1,r) if orient==0 else F(form,r,1))%m==0]
            assert len(roots)<=3*p**b
            lattices.extend((g,m,orient,r) for r in roots)
    for g,m,orient,r in lattices:
        assert g*g*m>=p**(e-e//3)
        assert q%g==0 and q%(g*m)==0
        # All coefficients after the lattice basis substitution are divisible by q.
        for s,t in [(1,0),(0,1),(1,1),(2,-3),(5,8)]:
            x,y=g*s,g*(r*s+m*t)
            if orient: x,y=y,x
            assert F(form,x,y)%q==0
        lattice_cases+=1
    for x,y in product(range(q),repeat=2):
        def contains(L):
            g,m,orient,r=L
            u,v=(y,x) if orient else (x,y)
            return u%g==v%g==0 and (v-r*u)%(g*m)==0
        assert any(contains(L) for L in lattices)==(F(form,x,y)%q==0)
        pair_cases+=1

# Small-direction construction for arbitrary normalized gradients, incl. small primes.
rng=random.Random(9602)
direction_cases=0
for n in range(2,7):
    for _ in range(80):
        ps=rng.sample([2,3,5,7,11,13,17,19,23,29,31],rng.randint(1,8))
        gradients={}
        for p in ps:
            while not any(g:=tuple(rng.randrange(p) for _ in range(n))): pass
            gradients[p]=g
        small=[p for p in ps if p<=n-1]
        big=[p for p in ps if p>n-1]
        C=prod(small); bs=[0]*(n-1)
        for p in small:
            g=gradients[p]; target=[0]*(n-1)
            if not g[0]: target[next(i-1 for i in range(1,n) if g[i])]=1
            for i,b in enumerate(target):
                k=C//p; bs[i]=(bs[i]+b*k*pow(k,-1,p))%C
        N=2*n**(2*len(big))
        for t in range(N):
            v=(1,)+tuple(b+C*t**(i+1) for i,b in enumerate(bs))
            if all(sum(a*x for a,x in zip(gradients[p],v))%p for p in ps): break
        else: raise AssertionError((n,ps,gradients))
        direction_cases+=1

# Generalized Hensel root classes, with e>2n0 and derivative valuation <=n0.
hensel_cases=0
for p,e,d in product([2,3,5,7],range(1,5),[2,3,4]):
    q=p**e
    for _ in range(25):
        cs=[rng.randint(-25,25) for _ in range(d)]+[rng.randint(1,10)]
        for n0 in range((e-1)//2+1):
            roots=[x for x in range(q) if sum(c*x**i for i,c in enumerate(cs))%q==0 and valuation(sum(i*c*x**(i-1) for i,c in enumerate(cs) if i),p)<=n0]
            assert len({x%p**(e-n0) for x in roots})<=d
            hensel_cases+=1

print(f'lattice covers={lattice_cases}; exact residue pairs={pair_cases}; direction systems={direction_cases}; Hensel fibers={hensel_cases}; PASS')
