#!/usr/bin/env python3
"""Exact regression of the multipole transfer, not evidence for the analytic bounds.
Uses Fraction and sparse polynomials; no third-party dependency."""
from fractions import Fraction as Q
from math import factorial, comb
from random import Random
from collections import defaultdict


def add(a,b):
    z=defaultdict(Q,a)
    for e,c in b.items(): z[e]+=c
    return {e:c for e,c in z.items() if c}


def scale(a,c):
    return {e:c*v for e,v in a.items() if c*v}


def mul(a,b):
    z=defaultdict(Q)
    for e,c in a.items():
        for f,v in b.items(): z[tuple(i+j for i,j in zip(e,f))]+=c*v
    return {e:c for e,c in z.items() if c}


def powers(a,k,d):
    z=[{(0,)*d:Q(1)}]
    for _ in range(k): z.append(mul(z[-1],a))
    return z


def var(d,j,k=1):
    return {tuple(k if i==j else 0 for i in range(d)):Q(1)}


def rise(x,k):
    z=Q(1)
    for i in range(k): z*=x+i
    return z


def exterior(P,atoms,l,d):
    # Expand the exact l-th homogeneous numerator in all d variables.
    rad={next(iter(var(d,i,2))):Q(1) for i in range(d)}
    rp=powers(rad,l//2,d)
    out={}
    for c,w,b in atoms:
        A2=w*w+sum(x*x for x in b)
        lin={next(iter(var(d,i))):v for i,v in enumerate(b) if v}
        lp=powers(lin,l,d)
        for j in range(l//2+1):
            v=c*(-1)**j*2**(l-2*j)*rise(P,l-j)*A2**j/(factorial(j)*factorial(l-2*j))
            out=add(out,scale(mul(lp[l-2*j],rp[j]),v))
    return out


def transfer(PM,M,N,l,d,k):
    # Keep one normal coordinate; use it as an independent square variable t.
    h=d-k
    f={e[:h]+(e[h]//2,):c for e,c in PM.items()
       if all(x==0 for x in e[h+1:]) and e[h]%2==0}
    assert all(all(x%2==0 for x in e[h:]) for e in PM)
    # Expand t=T-|u|^2, then apply the diagonal Pochhammer ratio in T.
    negu={next(iter(var(h+1,i,2))):Q(-1) for i in range(h)}
    shift=add(var(h+1,h),negu)
    sp=powers(shift,l//2,h+1)
    traced={}
    for e,c in f.items():
        traced=add(traced,scale(mul({e[:h]+(0,):Q(1)},sp[e[-1]]),c))
    shifted={}
    rad={next(iter(var(d,i,2))):Q(1) for i in range(d)}
    rp=powers(rad,l//2,d)
    for e,c in traced.items():
        j=e[-1]
        assert sum(e[:-1])+2*j==l
        ratio=rise(N,l-j)/rise(M,l-j)
        assert 0<ratio<=2**l
        shifted=add(shifted,scale(mul({e[:-1]+(0,)*k:Q(1)},rp[j]),c*ratio))
    return shifted


def main():
    rng=Random(426585)
    tests=0
    for d in range(2,6):
        for k in range(1,d+1):
            for run in range(3):
                M=Q(1+run)
                N=M+Q(1+run,5)
                atoms=[]
                for i in range(4):
                    c=Q(rng.randrange(-4,5),rng.randrange(1,4))
                    w=Q(rng.randrange(1,6),rng.randrange(1,5))
                    b=tuple(Q(rng.randrange(-4,5),rng.randrange(1,5)) for _ in range(d-k))+(Q(0),)*k
                    atoms.append((c,w,b))
                # Include one exact collision with opposite coefficient.
                c,w,b=atoms[0]
                atoms.append((-c,w,b))
                for l in range(11):
                    PM=exterior(M,atoms,l,d)
                    PN=exterior(N,atoms,l,d)
                    assert transfer(PM,M,N,l,d,k)==PN,(d,k,run,l)
                    tests+=1
    print(f"PASS: {tests} exact rational polynomial transfers, d=2..5, all positive codimensions, l=0..10")


if __name__=='__main__': main()
