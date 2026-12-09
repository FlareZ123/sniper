#!/usr/bin/env python3
"""Independent checks of the original bounded-deficit offset lemma.

Direct floor-digit evaluation is compared with the independently derived
affine coefficient. A second check uses an actual squarefree slope and
composite CRT period, including negative signed slopes and both signs.
All all-order conclusions remain analytic, not finite-experiment claims.
"""
from itertools import product
from math import gcd,lcm,prod


def normals(d):
    for v in product((-1,0,1),repeat=d):
        nz=[i for i,a in enumerate(v) if a]
        if nz and v[nz[0]]==1: yield v


def local_digits():
    maps=points=0
    for d in (2,3,4):
        m=d-1
        for p in (2,3):
            mod=p**m
            for v in normals(d):
                h=next(i for i,a in enumerate(v) if a)
                if h==0: continue
                g=p**h
                for k in range(mod):
                    constant=sum(a*(k//p**(m-i)) for i,a in enumerate(v))%g
                    for U in range(1,g):
                        if U%p==0: continue
                        for r in range(0,g,p):
                            for sign in (-1,1):
                                coefficient=U*sum(v[i]*p**(i-h) for i in range(h,d))+sign*r
                                assert coefficient%p
                                values=[]
                                for t in range(g):
                                    kp=(k+p**(m-h)*U*t)%mod
                                    value=(sum(a*(kp//p**(m-i)) for i,a in enumerate(v))+sign*r*t)%g
                                    assert value==(constant+coefficient*t)%g
                                    values.append(value)
                                assert len(set(values))==g
                                maps+=1;points+=g
    return maps,points


def actual_composite_crt():
    # d=2, R=4, B=6, T=1 gives a=(1,78).
    # The four absolute signed slopes are 1,77,78,79, all squarefree.
    a=(1,78); V=list(normals(2))
    slopes={v:sum(x*y for x,y in zip(v,a)) for v in V}
    M=lcm(*map(abs,slopes.values()))
    assert M==474474
    primes=(2,3,7,11,13,79)
    assert prod(primes)==M
    coeff={p:(M//p)*pow(M//p,-1,p) for p in primes}
    residues=[prod(p for p,flag in zip(primes,flags) if flag)%M for flags in product((False,True),repeat=6)]
    assert len(set(residues))==64
    bases=(0,1,2,3,5,6,7,12,13,78,79,M-1)
    maps=points=0
    for r in residues:
        def offset(k):
            out=[0,0]
            for p in primes:
                if r%p: continue
                kp=k%p
                local=(0,kp) if p<=4 else (kp,2*kp)
                for i in range(2): out[i]+=coeff[p]*local[i]
            return tuple(x%M for x in out)
        for k in bases:
            for v,c in slopes.items():
                g=abs(c);sigma=1 if c>0 else -1
                for epsilon in (-1,1):
                    values=[]
                    for t in range(g):
                        b=offset((k+(M//g)*t)%M)
                        values.append((sum(x*y for x,y in zip(v,b))+epsilon*sigma*r*t)%g)
                    assert len(set(values))==g,(r,k,v,epsilon)
                    maps+=1;points+=g
    return maps,points


if __name__=='__main__':
    a,b=local_digits()
    print(f'PASS local top-digit affine identity/permutations: {a} maps, {b} residue evaluations, d=2..4, p=2,3')
    a,b=actual_composite_crt()
    print(f'PASS actual composite slope/CRT permutations: {a} maps, {b} residue evaluations, 64 active-prime patterns, both signs')
