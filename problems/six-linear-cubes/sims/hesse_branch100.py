"""Finite diagnostics for the singular Hesse branch (Agent 100).
Analytic proofs of counting bounds are in the accompanying manuscript.
"""
from math import isqrt, gcd
from itertools import product


def norm(u,v):
    return u*u-u*v+v*v


def divisors(n):
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            yield d
            if d*d!=n:
                yield n//d


def candidates(N):
    """Necessary pair sums, no bound on slopes/intercepts. Not all are soluble."""
    if N<=0:
        raise ValueError('N must be positive')
    for S in divisors(4*N):
        R=4*N//S
        if (S+3)**2>4*R:
            continue
        for u in range(-isqrt(4*R//3),isqrt(4*R//3)+1):
            disc=4*R-3*u*u
            t=isqrt(disc)
            if t*t!=disc:
                continue
            for w in set((t,-t)):
                if (u+w)%2:
                    continue
                v=(u+w)//2
                if (S-u-v)%3:
                    continue
                c=(S-u-v)//3
                C=(c+u,c+v,c)
                if 0 not in C and min(C)<0<max(C):
                    assert sum(C)==S and norm(u,v)==R
                    yield C


def anisotropic_line(C,p):
    for i in range(3):
        x,y,z=C[i],C[(i+1)%3],C[(i+2)%3]
        if x%p==0 and x%(p*p)!=0 and y%p and z%p:
            if pow((-y*pow(z,-1,p))%p,(p-1)//2,p)==p-1:
                return True
    return False


def counts(p,S):
    m=p*p
    # Count bad reductions and exact-val-one lifts, not all p^4 tuples.
    a=b=both=0
    for x,y in product(range(p),repeat=2):
        C=(x,y,(S-x-y)%p)
        n_bad=norm(C[0]-C[2],C[1]-C[2])%p==0
        b+=m*n_bad
        for i in range(3):
            c,d,e=C[i],C[(i+1)%3],C[(i+2)%3]
            if c==0 and d and e and pow((-d*pow(e,-1,p))%p,(p-1)//2,p)==p-1:
                a+=p*(p-1)
                both+=p*(p-1)*n_bad
    return a,b,both


def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))


def main():
    A=(5,6,9); C=(-18,8,2); B=(-18,-18,-42)
    assert sum(c*a*a for c,a in zip(C,A))==0
    assert sum(c*a*b for c,a,b in zip(C,A,B))==0
    assert sum(c*b*b for c,b in zip(C,B))==-C[0]*C[1]*C[2]
    assert 4*(-1112)==sum(c**3+3*c*b*b for c,b in zip(C,B))
    assert tuple(-c for c in C) in set(candidates(1112))
    for p in (5,7,11,13,17,19,23,29,31,37,41,43):
        for S in range(1,p):
            a,b,both=counts(p,S)
            assert a==3*p*(p-1)**2//2
            assert b==p*p*(2*p-1 if p%3==1 else 1)
            assert both<=6*p*(p-1)
        # Independent brute-force lift check at smaller primes.
        if p<=7:
            S=1; m=p*p; aa=bb=ab=0
            for x,y in product(range(m),repeat=2):
                C=(x,y,S-x-y)
                l=anisotropic_line(C,p)
                r=norm(C[0]-C[2],C[1]-C[2])%p==0
                aa+=l;bb+=r;ab+=l and r
            assert (aa,bb,ab)==counts(p,S)
    for p in range(5,10000):
        if prime(p) and p%3==2:
            assert not list(candidates(p)),p
    print('Witness, residue counts, overlap bounds, inert-prime candidate exclusion through 10000: PASS')


if __name__=='__main__':
    main()
