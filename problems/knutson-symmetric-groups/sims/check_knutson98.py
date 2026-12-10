#!/usr/bin/env python3
"""Independent exact Jacobi-Trudi and geometric border-strip tests.

No dependency on beta-set recurrence or earlier character-table programs.
Finite tests only; the all-n proof is analytic.
"""
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction
from math import factorial, prod

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    cap = min(n, n if cap is None else cap)
    return tuple((a,) + p for a in range(cap, 0, -1) for p in partitions(n-a, a))

@lru_cache(None)
def cells(lam):
    return frozenset((i,j) for i,a in enumerate(lam) for j in range(a))

@lru_cache(None)
def hook_product(lam):
    D=cells(lam)
    return prod(1 + sum((i,jj) in D for jj in range(j+1,lam[i]))
                  + sum((ii,j) in D for ii in range(i+1,len(lam)))
                for i,j in D)

@lru_cache(None)
def border_strips(lam,r):
    if r>sum(lam): return ()
    D=cells(lam); out=[]
    for sub in partitions(sum(lam)-r):
        E=cells(sub)
        if not E<=D: continue
        S=D-E
        if any((i+1,j) in S and (i,j+1) in S and (i+1,j+1) in S for i,j in S): continue
        seen={next(iter(S))}; pending=list(seen)
        while pending:
            i,j=pending.pop()
            for v in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
                if v in S and v not in seen:
                    seen.add(v);pending.append(v)
        if seen==S:
            out.append((sub,(-1)**(len({i for i,j in S})-1)))
    return tuple(out)

@lru_cache(None)
def char(lam,mu):
    if not mu: return int(not lam)
    return sum(sign*char(sub,mu[1:]) for sub,sign in border_strips(lam,mu[0]))

@lru_cache(None)
def jacobi_trudi(lam):
    """Integral h-basis expansion by signed subset determinant DP."""
    L=len(lam)
    @lru_cache(None)
    def suffix(i, cols):
        if not cols: return {():1}
        acc=defaultdict(int)
        for k,j in enumerate(cols):
            v=lam[i]-i+j
            if v<0: continue
            for a,c in suffix(i+1, cols[:k]+cols[k+1:]).items():
                b=tuple(sorted(a+(v,),reverse=True)) if v else a
                acc[b]+=(-1)**k*c
        return {a:c for a,c in acc.items() if c}
    return suffix(0,tuple(range(L)))

@lru_cache(None)
def den(a): return prod(factorial(i) for i in a)

def val_p(a,p):
    assert a>0
    v=0
    while a%p==0: a//=p;v+=1
    return v

@lru_cache(None)
def ptypes(n,p):
    def power(a):
        while a%p==0:a//=p
        return a==1
    return tuple(mu for mu in partitions(n) if all(power(a) for a in mu))

@lru_cache(None)
def inverse_coeffs(n,H,p):
    bound=val_p(H,p)
    vals=[]
    for nu in partitions(n):
        q=sum((Fraction(c*H,den(alpha)) for alpha,c in jacobi_trudi(nu).items()
               if val_p(den(alpha),p)<=bound), Fraction(0))
        assert q.denominator%p!=0
        vals.append(q)
    return tuple(vals)

@lru_cache(None)
def eval_inverse(n,H,p,mu):
    return sum(q*char(nu,mu) for nu,q in zip(partitions(n),inverse_coeffs(n,H,p)))

@lru_cache(None)
def multipartitions(n,c):
    if c==0: return ((),) if n==0 else ()
    return tuple((lam,)+rest for k in range(n+1) for lam in partitions(k)
                 for rest in multipartitions(n-k,c-1))

@lru_cache(None)
def has_supported_coloring(lams,mu):
    """Existence of a color assignment with nonzero factor characters.
    Necessary condition for support, even if colored induced traces cancel.
    """
    counts=tuple(sum(lam) for lam in lams)
    def search(i,rem,buckets):
        if i==len(mu):
            return all(r==0 for r in rem) and all(char(lam,b) for lam,b in zip(lams,buckets))
        a=mu[i]
        for c,r in enumerate(rem):
            if r>=a:
                nr=rem[:c]+(r-a,)+rem[c+1:]
                nb=buckets[:c]+(buckets[c]+(a,),)+buckets[c+1:]
                if search(i+1,nr,nb):return True
        return False
    return search(0,counts,((),)*len(lams))

def primes(n): return [p for p in range(2,n+1) if all(p%d for d in range(2,int(p**0.5)+1))]

def main():
    tests=0; colored=0
    for n in range(13):
        ps=partitions(n); ident=(1,)*n
        for lam in ps:
            H=hook_product(lam)
            assert char(lam,ident)*H==factorial(n)
            for p in primes(n):
                for mu in ptypes(n,p):
                    if not char(lam,mu):continue
                    assert val_p(den(mu),p)<=val_p(H,p)
                    assert eval_inverse(n,H,p,mu)==(H if mu==ident else 0)
                    tests+=1
        # All character columns are orthogonal with centralizer z_mu.
        for mu in ps:
            z=prod(k**mu.count(k)*factorial(mu.count(k)) for k in set(mu))
            assert sum(char(l,mu)**2 for l in ps)==z
    for c,nmax in [(2,8),(3,7)]:
        for n in range(nmax+1):
            ident=(1,)*n
            for lams in multipartitions(n,c):
                H=prod(hook_product(l) for l in lams)
                for p in primes(n):
                    for mu in ptypes(n,p):
                        if not has_supported_coloring(lams,mu):continue
                        assert val_p(den(mu),p)<=val_p(H,p)
                        assert eval_inverse(n,H,p,mu)==(H if mu==ident else 0)
                        colored+=1
    print('PASS ordinary supported (lambda,p,mu) cases:',tests)
    print('PASS colored necessary-support (multipartition,p,mu) cases:',colored)
    print('Exact Fraction Jacobi-Trudi; geometric border strips; n<=12, colors2 n<=8, colors3 n<=7')

if __name__=='__main__':main()
