#!/usr/bin/env python3
"""Independent exact subset transform and literal permutation-law diagnostics.
No reliance on Agent29 code. Standard-library only, exact Fractions.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb, factorial, prod
import random


def binom(x, q):
    if q < 0: return 0
    return prod(x-i for i in range(q)) // factorial(q)


def parts(n, least=1):
    if n == 0:
        yield ()
    else:
        for a in range(least, n+1):
            for tail in parts(n-a, a):
                yield (a,)+tail


def subset_coeff(ds):
    c = [1]
    for d in ds:
        new = c + [0]*d
        for i, v in enumerate(c): new[i+d] -= v
        c = new
    return c


def diff_coeff(values):
    values = list(values)
    while values:
        yield values[0]
        values = [b-a for a,b in zip(values, values[1:])]


@lru_cache(None)
def mark_polynomial(n, alpha):
    k = sum(alpha)
    c = subset_coeff(alpha)
    # X(j) from the discrete antiderivative of the coefficient kernel.
    def S(t):
        return sum(c[b]*binom(t-2,b-2)*binom(n-t,k-b) for b in range(2,k+1))
    base = (1+c[1])*comb(n-1,k-1)
    s_coeff = tuple(diff_coeff(S(t) for t in range(2,k+1)))
    def X(j):
        return base+sum(co*binom(j-1,q+1) for q,co in enumerate(s_coeff))
    # Rising-binomial eigenbasis: v_q=(-1)^q Delta^q X(-1-r)|r=0.
    v = tuple((-1)**q*val for q,val in enumerate(diff_coeff(X(-1-r) for r in range(k))))
    G = sum((-1)**b*c[b]*binom(n-1,k-b) for b in range(k+1))
    assert G == comb(n,k)-X(0)
    P = prod(factorial(b-1) for b in alpha)
    ff = prod(n-i for i in range(k))
    # Verify both basis conversions and the operator identity beyond interpolation points.
    for j in {-k-2,-1,0,1,n//2,n-1,n,n+3}:
        assert X(j) == sum(co*binom(j+q,q) for q,co in enumerate(v))
        def R(t): return sum(Q(co,n+q+1)*binom(t+q,q) for q,co in enumerate(v))
        assert X(j) == (n-j)*R(j)+(j+1)*R(j+1)
    return G, v, P, ff


def transform(n, alpha, mu):
    G,v,P,ff = mark_polynomial(n,alpha)
    dcoeff = subset_coeff(mu)
    def R(d): return sum(Q(c,n+q+1)*binom(d+q,q) for q,c in enumerate(v))
    return Q(P,ff)*(G+sum(Q(n*(-1)**d*c,comb(n,d))*R(d)
                          for d,c in enumerate(dcoeff) if c))


def direct_hook(n, alpha, mu):
    k=sum(alpha); c=subset_coeff(alpha); m=subset_coeff(mu)
    P=prod(factorial(a-1) for a in alpha)
    ff=prod(n-i for i in range(k))
    out=Q(0); H=0
    # Direct unsigned EGF coefficient, not polynomial interpolation.
    for j in range(n):
        H+=m[j]
        X=sum(c[b]*(-1)**r*binom(1-b,r)*binom(n-b-r,k-b)
              for b in range(min(k,j)+1) for r in range(j-b+1))
        out+=Q((-1)**j*H*X,comb(n-1,j))
    return Q(P,ff)*out


def cycle_type(p):
    seen=set(); lengths=[]
    for i in range(len(p)):
        if i not in seen:
            j=i; d=0
            while j not in seen:
                seen.add(j); d+=1; j=p[j]
            lengths.append(d)
    return tuple(sorted(lengths))


@lru_cache(None)
def type_prob(n, alpha, lam):
    # Labelled assignment of the marked blocks to distinct cycles of a fixed
    # product type, using an injective-cycle dynamic program.
    dp={0:1}
    for a in alpha:
        nd={}
        for mask,val in dp.items():
            for i,L in enumerate(lam):
                if mask>>i&1 or L<a: continue
                z=mask|(1<<i)
                nd[z]=nd.get(z,0)+val*prod(L-r for r in range(a))
        dp=nd
    return Q(sum(dp.values()),prod(n-r for r in range(sum(alpha))))


def literal_small():
    count=0
    for n in range(1,9):
        hist={}
        # Sigma is fixed full cycle. Conjugation keeps the product type law.
        for tau in permutations(range(n)):
            mu=cycle_type(tau)
            pi=tuple((x+1)%n for x in tau)
            lam=cycle_type(pi)
            hist.setdefault(mu,Counter())[lam]+=1
        for k in range(1,n+1):
            for alpha in parts(k):
                for mu,counts in hist.items():
                    actual=sum((count*type_prob(n,alpha,lam) for lam,count in counts.items()),Q(0))/sum(counts.values())
                    got=transform(n,alpha,mu)
                    assert actual==got,(n,alpha,mu,actual,got)
                    assert direct_hook(n,alpha,mu)==got
                    count+=1
        print('literal n=',n,'total',count,flush=True)
    return count


def random_composition(n,rng):
    cuts=[0]+[i for i in range(1,n) if rng.random()<0.2]+[n]
    return tuple(b-a for a,b in zip(cuts,cuts[1:]))


def main():
    ct=literal_small()
    rng=random.Random(461029)
    for t in range(1200):
        n=rng.randrange(2,81); k=rng.randrange(1,min(15,n)+1)
        alpha=random_composition(k,rng); mu=random_composition(n,rng)
        assert transform(n,alpha,mu)==direct_hook(n,alpha,mu),(n,alpha,mu)
    for m in range(1,161):
        n=2*m
        val=transform(n,(2,),(m,m))
        exact=Q(1,2)-Q((-1)**m,(n-1)*comb(n,m))
        assert val==exact
        assert transform(n,(1,1),(m,m))==1-exact
    print('PASS',ct,'literal product-law comparisons, 1200 random direct hook comparisons, 320 two-growing-cycle same/distinct examples')

if __name__=='__main__': main()
