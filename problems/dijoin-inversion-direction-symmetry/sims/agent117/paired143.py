#!/usr/bin/env python3
"""Exact joint-Hamiltonian matching recurrence and one-color conditional cap."""
from functools import lru_cache as cache
from fractions import Fraction
from math import prod,factorial,comb
from sieve143 import sieve_ratio as old_sieve
from section143 import ham_ratio

@cache(None)
def ham(n):
    return 1 if n<=1 else (1<<(n-1))*factorial(n-1)

@cache(None)
def joint(parts):
    """Number of V making both A+V,B+V connected, where AB cycle sizes=parts.
    Parts are sorted. A shared pair contracts with 2(n-1) choices.
    """
    n=sum(parts)
    if n==1:return 1
    if not n:return 1
    if parts[0]==1:
        return 2*(n-1)*joint(parts[1:])
    # Fix x in largest cycle (any choice of x is valid).
    s=parts[-1]; rest=parts[:-1]
    result=(s-1)*joint(tuple(sorted(rest+(s-1,))))
    for a in range(1,s-1):
        result+=joint(tuple(sorted(rest+(a,s-1-a))))
    for i,t in enumerate(rest):
        result+=2*t*joint(tuple(sorted(rest[:i]+rest[i+1:]+(s+t-1,))))
    return result

def partitions(n,lo=2):
    if n==0:yield ();return
    for k in range(lo,n//2+1):
        for p in partitions(n-k,k):yield (k,)+p
    if n>=lo:yield (n,)

@cache(None)
def exact_max(k):
    """Max conditional joint probability with k noncommon edges on each side."""
    if k==0:return Fraction(1)
    if k==1:return Fraction(0)
    return Fraction(max(joint(p) for p in partitions(k)),ham(k))

@cache(None)
def max_ratios(n):
    """R[k]: maximum over at least k noncommon edges, on n edges total."""
    out=[Fraction(0)]*(n+1);v=Fraction(0)
    for k in range(n,-1,-1):
        v=max(v,exact_max(k));out[k]=v
    return tuple(out)

@cache(None)
def partial(n,q):
    """Color-1 matchings avoiding internal B cycles, B has 2q exposed vertices."""
    if n==0:return int(q==0)
    if not 1<=q<=n:return 0
    return prod(range(1,2*q,2))*(1<<(n-q))*factorial(n-1)//factorial(q-1)

@cache(None)
def onecolor_ratio(n,C):
    if not 0<C<=2*n or C%2:return Fraction(0)
    q=C//2;k=n-q
    R=max_ratios(n);S=partial(n,q)
    v=R[k];p=Fraction(1)
    for x in range(1,k+1):
        # Fixed color-2 B internal edges pulled back by rainbow A.
        # At least x shared with V1 requires one selected x-subset.
        p=min(p,Fraction(comb(k,x)*partial(n-x,min(q,n-x)),S))
        v+=(R[k-x]-R[k-x+1])*p
    return ham_ratio(n,C)*v

@cache(None)
def sieve_ratio(n,o,C):
    return min(old_sieve(n,o,C),onecolor_ratio(n,C))

if __name__=='__main__':
    import sys,time
    n=int(sys.argv[1]) if len(sys.argv)>1 else 48
    t=time.monotonic();R=max_ratios(n)
    print('max ratios',[(k,float(R[k])) for k in range(n+1)],'seconds',time.monotonic()-t,flush=True)
    print('colored ratios',[(C,float(old_sieve(n,0,C)),float(onecolor_ratio(n,C))) for C in range(2,2*n+1,2)],flush=True)

