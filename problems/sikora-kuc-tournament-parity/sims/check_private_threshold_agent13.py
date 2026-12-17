#!/usr/bin/env python3
"""Finite diagnostics for the private threshold mixed-resonance theorem.
These verify algebra and exact finite projective Walsh cancellation, not the
measure-theoretic compactness or Poisson concentration proof.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
import cmath
import math
import random


def prod(xs):
    z=1
    for x in xs:
        z*=x
    return z


def mixed_phase(rows, weights, a, ap, b, bp, base):
    def phase(v,w):
        return sum(c*r[v]*r[w]*prod(r[j] for j in base) for c,r in zip(weights,rows))
    lhs=phase(a,b)+phase(ap,bp)-phase(a,bp)-phase(ap,b)
    rhs=sum(c*(r[a]-r[ap])*(r[b]-r[bp])*prod(r[j] for j in base) for c,r in zip(weights,rows))
    assert lhs==rhs
    return rhs


def check_mixed(rng):
    for _ in range(1200):
        n=rng.randrange(2,7); t=rng.randrange(1,8)
        rows=[tuple(F(rng.randrange(-2,3),2) for _ in range(n)) for _ in range(t)]
        weights=[F(rng.randrange(-6,7),3) for _ in range(t)]
        a,ap,b,bp=[rng.randrange(n) for _ in range(4)]
        base=[rng.randrange(n) for _ in range(rng.randrange(7))]
        mixed_phase(rows,weights,a,ap,b,bp,base)


def projective(row):
    return tuple(x*row[0] for x in row)


def check_projective_walsh(rng):
    # Modulus M is an integer surrogate for 2*pi. The finite lemma is:
    # exact lattice mixed moments + close columns force signed cancellation
    # in every projective row class that distinguishes those columns.
    checked=0; resonant=0
    for _ in range(900):
        n=rng.randrange(2,6); e=rng.randrange(2); M=32
        allrows=list(product((-1,1),repeat=n))
        # Include exact paired cancellations as positive cases.
        rows=[]; weights=[]
        if rng.randrange(2):
            for k in range(rng.randrange(1,7)):
                r=rng.choice(allrows); c=rng.randrange(-3,4)
                rows += [r,tuple(-x for x in r)]
                weights += [c,-c*((-1)**e)]
        else:
            rows=rng.sample(allrows,rng.randrange(1,min(9,len(allrows))+1))
            weights=[rng.randrange(-3,4) for _ in rows]
        a,ap=rng.sample(range(n),2)
        diffbound=4*sum(abs(c) for c,r in zip(weights,rows) if r[a]!=r[ap])
        if diffbound>=M: continue
        # All parity-e products are spanned by projective Walsh monomials.
        vals=[]
        for bits in product((0,1),repeat=n-1):
            D=[j for j in range(1,n) if bits[j-1]]
            D += [0]*((e-len(D))%2)
            v=mixed_phase(rows,weights,a,ap,a,ap,D)
            vals.append(v)
        if all(v%M==0 for v in vals):
            resonant+=1
            assert all(v==0 for v in vals)
            grouped=defaultdict(int)
            for c,r in zip(weights,rows):
                if r[a]!=r[ap]: grouped[projective(r)]+=c*r[0]**e
            assert all(v==0 for v in grouped.values())
        checked+=1
    assert resonant>100
    return checked,resonant


def check_threshold_distance(rng):
    for n in range(2,10):
        for _ in range(80):
            row=[F(rng.randrange(-2,3),2) for _ in range(n)]
            weights=[F(rng.randrange(1,5)) for _ in range(n)]
            total=sum(weights); weights=[p/total for p in weights]
            for a in range(n+1):
                for b in range(a,n+1):
                    th=[tuple(-1 if j<t else 1 for j in range(n)) for t in range(a,b+1)]
                    lhs=min(sum(p*abs(x-c*s) for p,x,s in zip(weights,row,t)) for t in th for c in (-1,1))
                    rhs=1-max(abs(sum(p*x*s for p,x,s in zip(weights,row,t))) for t in th)
                    assert lhs==rhs


def check_interactions(rng):
    # Each active variable has four equiprobable alternatives. A test location
    # has at most one private owner, with arbitrary factor; every other
    # variable may have a light touch. Check the full expansion bound.
    for _ in range(300):
        n=rng.randrange(2,6); ny=rng.randrange(2,9)
        fs=[]; rates=[]; factors=[]; touches=[]
        for y in range(ny):
            owner=rng.randrange(-1,n)
            touch={i for i in range(n) if i==owner or rng.random()<0.2}
            zs=[tuple(rng.choice((-1,1)) for _ in range(4)) if i in touch else (1,)*4 for i in range(n)]
            fs.append(rng.choice((-1,1))); rates.append(rng.random()*0.02); factors.append(zs); touches.append(touch)
        core=[[rng.uniform(-math.pi,math.pi) for _ in range(4)] for _ in range(n)]
        local=[[core[i][a]+sum(f*r*(z[i][a]-1) for f,r,z in zip(fs,rates,factors)) for a in range(4)] for i in range(n)]
        moduli=[abs(sum(cmath.exp(1j*x) for x in h)/4) for h in local]
        q=0.93; g=sum(v<=q for v in moduli)
        J=sum(r*len(t)*q**(-len(t)) for r,t in zip(rates,touches) if len(t)>=2)
        val=0j
        for x in product(range(4),repeat=n):
            phase=sum(core[i][a] for i,a in enumerate(x))+sum(f*r*prod(z[i][a] for i,a in enumerate(x)) for f,r,z in zip(fs,rates,factors))
            val+=cmath.exp(1j*phase)
        val=abs(val/4**n)
        assert val<=q**g*math.exp(4*J)+1e-12


def main():
    rng=random.Random(136610)
    check_mixed(rng)
    checked,resonant=check_projective_walsh(rng)
    check_threshold_distance(rng)
    check_interactions(rng)
    print(f'PASS mixed rational=1200; projective lattice/Walsh={checked} ({resonant} resonant); threshold grids=640; owner/light phase expansions=300')


if __name__=='__main__': main()
