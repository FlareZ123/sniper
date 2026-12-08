#!/usr/bin/env python3
"""Polynomial-size local valuation test after prime factorization.
Companion to pair_sum_local68.py; uses the same fixed-pair-sum notation.
"""
from fractions import Fraction
from itertools import product
from math import gcd,isqrt
from pair_sum_local68 import (vp, legendre, cross, dot, quadratic,
                              rational_conic, prime_factors, a49,
                              find_direction, witness_from_direction)


def valq(x,p):
    if not x:
        return None  # infinity
    return vp(x.numerator,p)-vp(x.denominator,p)


def local_valuation(C, lam, p):
    """Return a sufficient valuation pattern, or None iff impossible."""
    e=tuple(vp(c,p) for c in C)
    u=tuple(c//p**k for c,k in zip(C,e))
    E=max(e)
    hval=valq(lam,p)
    # Any larger coordinate valuation (even infinity) has the same test data.
    bound=E+2 if p==2 else E+1
    # Enumerate primitive valuation patterns once via their first zero.
    patterns = ((0,b,c) for b,c in product(range(bound+1),repeat=2))
    patterns2 = ((a,0,c) for a,c in product(range(1,bound+1),range(bound+1)))
    patterns3 = ((a,b,0) for a,b in product(range(1,bound+1),repeat=2))
    from itertools import chain
    for a in chain(patterns,patterns2,patterns3):
        s=min(k+t for k,t in zip(e,a))
        if hval is not None and hval+s<0:
            continue
        vals=tuple(k+2*t for k,t in zip(e,a))
        m=min(vals)
        I=[i for i in range(3) if vals[i]==m]
        if p==2:
            A=tuple(int(t==0) for t in a)
            V=tuple(int(k+t==s) for k,t in zip(e,a))
            cpar=tuple(int(k==0) for k in e)
            hpar=int(hval is not None and hval+s==0)
            if not any(tuple(x%2 for x in cross(V,w))==cpar and dot(A,w)%2==hpar
                       for w in product(range(2),repeat=3)):
                continue
            if sum(u[i]*2**(vals[i]-m) for i in range(3) if vals[i]-m<3)%8==0:
                return a
        else:
            if len(I)==2:
                i,j=I
                if legendre(-u[i]*u[j],p)==1:
                    return a
            elif len(I)==3:
                if p>=7:
                    return a
                if any(sum(u[i]*x[i]*x[i] for i in range(3))%p==0
                       for x in product(range(1,p),repeat=3)):
                    return a
    return None


def decide_fast(C,N):
    assert len(C)==3 and all(C)
    P=C[0]*C[1]*C[2]
    Q=Fraction(4*N-sum(c**3 for c in C),3)
    if Q.denominator!=1:
        return False
    D=-P*Q.numerator
    if D<0 or isqrt(D)**2!=D:
        return False
    lam=Fraction(isqrt(D),abs(P))
    if not min(C)<0<max(C):
        return False
    return all(local_valuation(C,lam,p) is not None for p in prime_factors(2*P))


def independent_residue(C,lam,p):
    """Independent exact residue reference, organized by last square residue.
    Same strong-Hensel modulus as the first proof. Uses all square lifts, not
    the normalized valuation-pattern criterion.
    """
    E=max(vp(c,p) for c in C)
    M=2*(E+(p==2))+2
    mod=p**M
    tables=[{} for _ in range(3)]
    for i,c in enumerate(C):
        for x in range(mod):
            y=(c*x*x)%mod
            # Distinct exact residue patterns with identical valuation and
            # parity are equivalent for the finite arithmetic conditions.
            ax=vp(x,p) if x else M
            tables[i].setdefault(y,{})[ax]=x
    for j in range(3):
        i,k=[t for t in range(3) if t!=j]
        for ys,bs in tables[i].items():
            ds=tables[k].get((-C[j]-ys)%mod,{})
            if not ds:
                continue
            for b,d in product(bs.values(),ds.values()):
                a=[0,0,0];a[j]=1;a[i]=b;a[k]=d
                assert quadratic(C,a)%mod==0
                s=min(vp(c*x,p) for c,x in zip(C,a) if x)
                h=lam*p**s
                if h.denominator%p==0:
                    continue
                if p==2:
                    v=tuple((c*x//2**s)%2 for c,x in zip(C,a))
                    if not any(tuple(x%2 for x in cross(v,w))==tuple(c%2 for c in C)
                               and dot(a,w)%2==h.numerator%2 for w in product(range(2),repeat=3)):
                        continue
                return True
    return False


def verify():
    # Permutations are irrelevant, so test all multisets of squareclass unit
    # representatives and coefficient valuations through two. Include zero
    # lambda, positive, and all potentially relevant negative valuations.
    from itertools import combinations_with_replacement
    n=0
    for p,units in [(2,(1,3,5,7)),(3,(1,2)),(5,(1,2)),(7,(1,3))]:
        # For p>=5 use E<=1 so the independent residue table stays small.
        cap=2 if p<=3 else 1
        coeffs=[u*p**e for e in range(cap+1) for u in units]
        for C in combinations_with_replacement(coeffs,3):
            E=max(vp(c,p) for c in C)
            for k in [None,*range(-E-1,2)]:
                lam=Fraction(0) if k is None else Fraction(p**max(k,0),p**max(-k,0))
                got=local_valuation(C,lam,p) is not None
                want=independent_residue(C,lam,p)
                assert got==want,(p,C,k,got,want)
                n+=1
    print('Independent exhaustive residue comparisons:',n)
    count=0
    for t in range(-9999,10000,3):
        C,N=a49(t)
        got=decide_fast(C,N)
        assert got==rational_conic(C),(t,C,N)
        count+=got
    assert count==105
    print('A49 Hilbert-symbol comparisons: 6667, soluble 105')
    # Previously generated exact soluble directions, now using fast solver.
    n=0
    for C in product(range(-4,5),repeat=3):
        if not all(C):continue
        a=find_direction(C,6)
        if not a:continue
        a=tuple(x//gcd(*a) for x in a)
        ca=tuple(c*x for c,x in zip(C,a));g=gcd(*ca);v=tuple(x//g for x in ca)
        for w in product(range(-2,3),repeat=3):
            B=cross(v,w)
            if any((b-c)%2 for b,c in zip(B,C)):continue
            N,r=divmod(sum(c**3 for c in C)+3*quadratic(C,B),4)
            assert r==0 and decide_fast(C,N)
            assert witness_from_direction(C,N,a)
            n+=1
    print('Known soluble lattice cases:',n)

if __name__=='__main__':
    verify()
