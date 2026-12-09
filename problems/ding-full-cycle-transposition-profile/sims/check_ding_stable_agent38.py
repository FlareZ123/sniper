#!/usr/bin/env python3
"""Exact all-level stable Pieri/Charlier diagnostics, no external dependencies."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import comb, factorial, prod
import sys

@lru_cache(None)
def partitions(n, top=None):
    if n == 0:
        return ((),)
    if n < 0:
        return ()
    if top is None:
        top = n
    return tuple((a,)+p for a in range(min(n, top), 1-1, -1)
                 for p in partitions(n-a, a))

@lru_cache(None)
def rim_hooks(lam, r):
    """Independent literal skew-cell definition of a removable rim hook."""
    ans = []
    for mu in partitions(sum(lam)-r):
        if len(mu)>len(lam) or any(b>a for a,b in zip(lam,mu)):
            continue
        cells={(i,j) for i,a in enumerate(lam)
               for j in range(mu[i] if i<len(mu) else 0,a)}
        if len(cells)!=r or not cells:
            continue
        if any((i+1,j) in cells and (i,j+1) in cells and
               (i+1,j+1) in cells for i,j in cells):
            continue
        seen={next(iter(cells))}; todo=list(seen)
        while todo:
            i,j=todo.pop()
            for z in ((i-1,j),(i+1,j),(i,j-1),(i,j+1)):
                if z in cells and z not in seen:
                    seen.add(z); todo.append(z)
        if seen==cells:
            ans.append((mu,(-1)**(len({i for i,j in cells})-1)))
    return tuple(ans)

@lru_cache(None)
def chi(lam, typ):
    if sum(lam)!=sum(typ):
        raise ValueError((lam,typ))
    if not typ:
        return 1
    return sum(s*chi(mu,typ[1:]) for mu,s in rim_hooks(lam,typ[0]))

@lru_cache(None)
def lower_tails(nu):
    ranges=[range(nu[i+1] if i+1<len(nu) else 0,b+1)
            for i,b in enumerate(nu)]
    return tuple(tuple(a for a in row if a) for row in product(*ranges)
                 if row!=nu)

def check(nmax=14):
    valid_checks = high_checks = energies = 0
    for n in range(1,nmax+1):
        for typ in partitions(n):
            x=Counter(typ)
            @lru_cache(None)
            def K(nu):
                j=sum(nu)
                I=0
                for sub in partitions(j):
                    y=Counter(sub)
                    if all(y[i]<=x[i] for i in y):
                        I+=chi(nu,sub)*prod(comb(x[i],a) for i,a in y.items())
                return I-sum(K(tail) for tail in lower_tails(nu))
            for lam in partitions(n):
                j=sum(lam[1:]); a=K(lam[1:]); b=chi(lam,typ)
                assert a==b, (n,typ,lam,a,b)
                valid_checks+=1
                if j>n//2:
                    high_checks+=1
            # Compare squared stable-character energy with independent
            # product normalized Charlier square energy at every degree.
            energy=[Fraction(0)]*(n+1); energy[0]=Fraction(1)
            for i in range(1,n+1):
                lam=Fraction(1,i); factors=[]
                for a in range(n//i+1):
                    C=sum(Fraction((-1)**(a-b)*comb(a,b))*lam**(a-b)*
                          prod(range(x[i]-b+1,x[i]+1))
                          for b in range(min(a,x[i])+1))
                    factors.append(C*C/(factorial(a)*lam**a))
                new=[Fraction(0)]*(n+1)
                for j,v in enumerate(energy):
                    if v:
                        for a,w in enumerate(factors[:(n-j)//i+1]):
                            new[j+i*a]+=v*w
                energy=new
            for j in range(n+1):
                stable=sum(K(nu)**2 for nu in partitions(j))
                assert energy[j]==stable,(n,typ,j,energy[j],stable)
                energies+=1
    print(f'PASS {valid_checks} admissible character identities; '
          f'{high_checks} above n/2; {energies} exact energy identities (n<= {nmax})')

if __name__=='__main__':
    check(int(sys.argv[1]) if len(sys.argv)>1 else 14)
