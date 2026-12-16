#!/usr/bin/env python3
"""Exact polynomial and Fourier-frequency diagnostics for finite-index lattice sums.

Uses integer polynomial arithmetic and exact rational Chebyshev coefficients.
The proof, not a finite census, establishes the general result.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import gcd, lcm, prod


def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,v in enumerate(a): z[i]+=v
    for i,v in enumerate(b): z[i]+=v
    while len(z)>1 and z[-1]==0: z.pop()
    return tuple(z)


def scale(a,c): return tuple(c*v for v in a)


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    while len(z)>1 and z[-1]==0: z.pop()
    return tuple(z)


@lru_cache(None)
def T(k):
    k=abs(k)
    if k==0:return (1,)
    if k==1:return (0,1)
    return add((0,)+scale(T(k-1),2),scale(T(k-2),-1))


def compose(a,b):
    z=(0,)
    for c in reversed(a): z=add(mul(z,b),(c,))
    return z


def dual_from_basis(V,d):
    # V has the integer lattice basis as columns.
    n=len(V)
    return tuple(a for a in product(range(d),repeat=n)
                 if all(sum(V[i][j]*a[i] for i in range(n))%d==0 for j in range(n)))


def group(e,n,gens):
    G={(0,)*n}
    for a in gens:
        G={tuple((x[i]+k*a[i])%e for i in range(n)) for x in G for k in range(e)}
    return tuple(sorted(G))


def polynomial(G,e):
    out=(0,)
    for a in G:
        u=(1,)
        for b in a:u=mul(u,T(e-2*b))
        out=add(out,u)
    return out


def laurent(G,e):
    C=Counter()
    n=len(G[0])
    for a in G:
        for s in product((-1,1),repeat=n):
            C[sum(x*(e-2*y) for x,y in zip(s,a))]+=1
    assert all(C[k]==C[-k] for k in C)
    return C


def minimal_denominators(G,e):
    n=len(G[0]); C=laurent(G,e)
    assert gcd(e,*(x for a in G for x in a))==1
    g=gcd(e,*C)
    assert g==gcd(e,4,*(2*sum(a) for a in G))
    f0=e//g
    q=(Fraction(C.get(0,0),2**n),)
    for k,c in C.items():
        if k>0:q=add(q,scale(T(k//g),Fraction(2*c,2**n)))
    P=polynomial(G,e)
    assert compose(q,T(g))==P
    f1=f0 if all(x.denominator==1 for x in q) else 2*f0
    assert f1 in (e,e//2,e//4)
    assert f1==f0 or (g==4 and f1==e//2)
    assert f1==f0 or all(x.denominator==1 for x in compose(q,T(2)))
    return f0,f1,q


def main():
    # All source examples (coefficients in ascending powers).
    data=[([[2,0],[0,1]],2,(0,0,-2,0,4)),
          ([[1,1],[1,-1]],2,(2,0,-4,0,4)),
          ([[4,1],[1,1]],3,(0,0,11,0,-24,0,16)),
          ([[3,2],[1,2]],4,(4,0,-24,0,88,0,-128,0,64))]
    for V,d,want in data:
        G=dual_from_basis(V,d);assert len(G)==d
        got=polynomial(G,d);assert got==want,(V,got,want)
    print('four source-polynomial cases PASS')
    cases=0;reduced=0;nonintegral=0
    # Every cyclic generated subgroup for e<=8,n<=4, with exponent exactly e.
    for e in range(1,9):
        for n in range(1,5):
            for a in product(range(e),repeat=n):
                if gcd(e,*a)!=1:continue
                G=group(e,n,[a]);P=polynomial(G,e)
                assert len(P)==n*e+1 and P[-1]==2**(n*(e-1))
                assert sum(P)==len(G)
                assert all(x==0 for i,x in enumerate(P) if i%2!=n*e%2)
                f0,f1,_=minimal_denominators(G,e)
                cases+=1;reduced+=f1<e;nonintegral+=f1!=f0
    G=group(4,4,[(1,1,1,1)])
    f0,f1,q=minimal_denominators(G,4)
    assert (f0,f1)==(1,2) and q==(Fraction(3,2),1,Fraction(1,2),0,1)
    print('cyclic exact cases',cases,'integer denominator reduced',reduced,'rational-only smaller denominator',nonintegral)
    # Check rank-two generated examples including noncyclic groups.
    import random
    rng=random.Random(83);checked=0
    for e in range(2,13):
        for _ in range(40):
            n=rng.randrange(2,5)
            gens=[tuple(rng.randrange(e) for _ in range(n)) for __ in range(2)]
            G=group(e,n,gens)
            if gcd(e,*(x for a in G for x in a))!=1:continue
            f0,f1,q=minimal_denominators(G,e)
            checked+=1
    print('two-generator exact cases',checked)

if __name__=='__main__':main()
