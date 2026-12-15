#!/usr/bin/env python3
"""Exact finite checks for the centered character sieve (Agent 39, #6353).
No numerical Fourier approximations: character identities are compared in Z[C_m].
This is a regression test, not a proof of the analytic bounds.
"""
from collections import Counter
from itertools import combinations
from math import gcd, lcm, isqrt

def primes(n):
    return [p for p in range(2,n+1)
            if all(p%d for d in range(2,isqrt(p)+1))]

def chi(a,p):
    a %= p
    if not a:
        return 0
    return 1 if pow(a,(p-1)//2,p)==1 else -1

def primitive_root(p):
    for g in range(2,p):
        if len({pow(g,k,p) for k in range(p-1)})==p-1:
            return g
    raise AssertionError(p)

def order2(p):
    return next(d for d in range(1,p) if pow(2,d,p)==1)

def xi(z,lam,p):
    f=(z*z+lam*z+1)%p
    return chi(f,p)+int(f==0)

def main():
    good=[p for p in primes(113) if p%8==5]
    rows=jacobi=rfibers=pairchecks=0
    for p in good:
        d=order2(p)
        assert d%4==0
        g=primitive_root(p)
        units=[pow(g,k,p) for k in range(p-1)]
        logs={v:k for k,v in enumerate(units)}
        J=[chi(v+1,p) for v in units]
        # All character identities at once, as coefficient vectors in Z[C_(p-1)].
        for z in range(1,p):
            if (z*z+1)%p==0:
                continue
            A=(z+pow(z,-1,p))%p
            a=logs[A]
            lhs=[chi(z*z+lam*z+1,p) for lam in units]
            rhs=[chi(z,p)*chi(A,p)*J[(k-a)%(p-1)] for k in range(p-1)]
            assert lhs==rhs,(p,z)
            assert sum((z*z+lam*z+1)%p==0 for lam in units)==1
            jacobi+=1
        for a in range(d):
            lam=pow(2,a+1,p)
            if a%2:
                assert lam not in (2,p-2)
            for t in (-1,1):
                for r in range(p):
                    vals=[xi(2*x*(r*x+t),lam,p) for x in range(p)]
                    total=sum(vals)
                    assert sum(p*v-total for v in vals)==0
                    if a%2:
                        assert max(0,abs(total)-4)**2<=9*p,(p,a,t,r,total)
                    rows+=1
                if a%2:
                    for x in range(1,p):
                        vals=[xi(2*x*(r*x+t),lam,p) for r in range(p)]
                        assert sum(vals)==chi(lam*lam-4,p),(p,a,t,x)
                        rfibers+=1
        # The subgroup extension restriction has exactly (p-1)/d solutions
        # for each character of <2>, because 2 has exact order d.
        k=logs[2]
        for v in range(d):
            assert sum((j*k-v*((p-1)//d))%(p-1)==0
                       for j in range(p-1))==(p-1)//d
    for p,q in combinations(good,2):
        if q>=2*p:
            continue
        d,e=order2(p),order2(q)
        D=lcm(d,e)
        assert gcd(p*q,D)==1
        # Map of exponent frequencies after passing to common period.
        counts=Counter((v*(D//d)+w*(D//e))%D
                       for v in range(d) for w in range(e))
        assert len(counts)==D and set(counts.values())=={gcd(d,e)}
        pairchecks+=1
    # Arithmetic bridge checked on arbitrary integer parameters, not assuming
    # primality (the implication used in the proof is purely algebraic).
    bridge=0
    for e in range(1,40,2):
        for k in range(1,20):
            p=1+2*e*k
            q=p+2*e
            for t in (-1,1):
                for r in range(1,10,2):
                    D=2*(e*r+t)
                    n=r*p+t*(p-1)//e
                    m=n+D
                    X=n*q+t
                    assert m*p-t==X
                    z=e*D
                    v=D*((p+q)//2)-t
                    assert v*v==z*z+1+2*z*X
                    bridge+=1
    print(f"PASS: primes={len(good)}, centered rows={rows}, Jacobi identities={jacobi}, "
          f"r-fibers={rfibers}, CRT pairs={pairchecks}, arithmetic identities={bridge}")

if __name__=="__main__":
    main()
