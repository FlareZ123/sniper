#!/usr/bin/env python3
"""Exact polynomial diagnostics for the variable-order algebraic-section theorem.

Uses the polynomial primitives from quadric_beam42.py (SymPy dependency).
Tests homogeneous and affine products of distinct and repeated linear factors,
including independent grade-expanded commutator/lower-moment identities.
The large-order norm estimates are analytical, not finite tests.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb, prod
from quadric_beam42 import add, scale, mul, power, deriv, harm, linear_pow, ZERO, R2


def plus(a,b):
    return tuple(x+y for x,y in zip(a,b))


def minus(a,b):
    return tuple(x-y for x,y in zip(a,b))


def fall(n,k):
    return prod(range(n-k+1,n+1)) if k<=n else 0


def evalp(p,u):
    return sum(c*prod(x**a for x,a in zip(u,b)) for b,c in p.items())


def diffop(op,p):
    return add(*(scale(deriv(p,a),c) for a,c in op.items()))


def line(normal,offset=0):
    p={tuple(int(i==j) for i in range(3)):F(c) for j,c in enumerate(normal) if c}
    if offset:
        p[ZERO]=-F(offset)
    return p


def unit_circle(axis,height,t):
    radius=F(4,5) if height else F(1)
    pair=radius*(1-t*t)/(1+t*t),radius*2*t/(1+t*t)
    u=list(pair)
    u.insert(axis,F(height))
    return tuple(u)


def diagonal_circle(t):
    den=1+2*t*t
    return 2*t/den,-2*t/den,(1-2*t*t)/den


def test_case(e,k,affine):
    height=F(3,5) if affine else F(0)
    factors=[line((0,0,1),height),line((1,0,0),height),line((0,1,0)),line((1,1,0))]
    factors.append(factors[0])  # deliberate repeated root case
    f={ZERO:F(1)}
    for p in factors[:e]:
        f=mul(f,p)
    qs=[{a:c for a,c in f.items() if sum(a)==j} for j in range(e+1)]
    q=qs[e]
    us=[unit_circle(2,height,F(1,3)),unit_circle(2,height,F(2,7))]
    if e>=2: us.append(unit_circle(0,height,F(-2,5)))
    if e>=3: us.append(unit_circle(1,0,F(3,4)))
    if e>=4: us.append(diagonal_circle(F(1,2)))
    cs=[F(i+1,2*i+3)*(-1)**i for i in range(len(us))]
    for u in us:
        assert sum(x*x for x in u)==1 and evalp(f,u)==0

    @lru_cache(None)
    def moment(l):
        return add(*(scale(linear_pow(u,l),c) for u,c in zip(us,cs)))

    @lru_cache(None)
    def H(l):
        return harm(moment(l),l)

    @lru_cache(None)
    def rad(j):
        return power(R2,j)

    @lru_cache(None)
    def dec(l,t):
        if t==0: return F(1)
        return F(l*(l-1),2*t*(2*l-2*t+1))*dec(l-2,t-1)

    @lru_cache(None)
    def comm(r):
        # (derivatives on radial coefficient, derivatives on argument) -> coefficient
        if r==0: return {(ZERO,ZERO):F(1)}
        out=defaultdict(F)
        for (b,d),c0 in comm(r-1).items():
            for al,c1 in q.items():
                for be in product(*(range(v+1) for v in al)):
                    if be==ZERO: continue
                    out[plus(b,be),plus(d,minus(al,be))]+=c0*c1*prod(comb(x,y) for x,y in zip(al,be))
        return {key:v for key,v in out.items() if v}

    @lru_cache(None)
    def convert(m):
        # Q^m M_l = sum c * (l)_h * partial^g M_(l-h).
        # Falling-factorial multiplication telescopes at each lowering.
        if m==0: return {(0,ZERO):F(1)}
        out=defaultdict(F)
        for (h,g),c0 in convert(m-1).items():
            for v in range(1,e+1):
                for a,c1 in qs[e-v].items():
                    out[h+v,plus(g,a)]-=c0*c1
        return {key:v for key,v in out.items() if v}

    l=3*e*k+1
    check=moment(l)
    for _ in range(k): check=diffop(q,check)
    check2=add(*(scale(deriv(moment(l-h),g),c*fall(l,h)) for (h,g),c in convert(k).items()))
    assert check==check2
    for m in {l,l-2,l-e*k}:
        assert moment(m)==add(*(scale(mul(rad(t),H(m-2*t)),dec(m,t)) for t in range(m//2+1)))

    lhs=H(l)
    for _ in range(k): lhs=diffop(q,lhs)
    rhs={}
    cj=F(1)
    nterms=0
    for j in range(e*k+1):
        if j: cj=-cj/F(2*j*(2*l-2*j+1))
        base=cj*fall(l,2*j)
        for r in range(k+1):
            for (b,d),cb in comm(r).items():
                assert r<=sum(b) and sum(b)+sum(d)==e*r
                radial=deriv(rad(j),b)
                if not radial: continue
                for (h,g),cg in convert(k-r).items():
                    assert k-r<=h<=e*(k-r) and sum(g)+h==e*(k-r)
                    m=l-2*j-h
                    coeff=base*comb(k,r)*cb*cg*fall(l-2*j,h)
                    if not coeff: continue
                    for t in range(min(m//2,e*k-h-j)+1):
                        a=j+t
                        assert r<=2*a and 2*a+h>=k
                        arg=mul(rad(t),H(m-2*t))
                        piece=mul(radial,deriv(arg,plus(d,g)))
                        rhs=add(rhs,scale(piece,coeff*dec(m,t)))
                        nterms+=1
    assert lhs==harm(rhs,l-e*k), (e,k,affine)
    return nterms


def exponent_checks():
    count=0
    for nu,k,h0 in product(range(1,10),range(1,20),range(1,5)):
        beta=max(F(nu,4),F(nu-1,2),F(nu,2*h0))
        for r in range(k+1):
            for a in range((r+1)//2,3*k+1):
                h=h0*(k-r)
                assert beta*(2*a+h)+max(r-a,0)-F(nu*k,2)>=0
                assert 2*a+h>=k
                count+=1
    return count


if __name__=='__main__':
    cases=[(1,1),(1,3),(2,1),(2,2),(3,1),(4,1),(5,1)]
    count=0
    for e,k in cases:
        for affine in [False,True]:
            n=test_case(e,k,affine)
            count+=n
            print(f"PASS e={e} k={k} affine={affine} projected terms={n}",flush=True)
    print(f"PASS {2*len(cases)} exact identities, {count} projected terms; {exponent_checks()} exponent cases")
