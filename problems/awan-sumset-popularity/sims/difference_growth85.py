#!/usr/bin/env python3
"""Independent exact checks for the Q3 review and growing-h companion.

Uses direct coefficient enumeration and a separate affine-line interval solver
for triples. The grid estimate is checked with exact rational arithmetic;
its universal proof is analytic, not inferred from these tests.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd, factorial, prod


def directions(h, k):
    out = []
    for tail in product(range(-h, h + 1), repeat=k - 1):
        d = (-sum(tail),) + tail
        if 0 < sum(max(x, 0) for x in d) <= h:
            out.append(d)
    return out


def spline(b, x):
    r = len(b)
    total = sum(
        (-1)**sum(mask) * max(Fraction(0), x-sum(v for v, m in zip(b,mask) if m))**(r-1)
        for mask in product((0, 1), repeat=r)
    )
    return total / (factorial(r-1)*prod(b))


def single_count(d, q):
    """Independent convolution, including zero-coordinate multiplicities."""
    c = Counter({0:1})
    for x in d:
        nxt = Counter()
        for t, m in c.items():
            for a in range(1, q+1):
                nxt[t+x*a] += m
        c = nxt
    return c


def ceildiv(a, b):
    assert b > 0
    return -((-a)//b)


def triple_fiber(h,u,v,T):
    """Count nonzero directions with u*y+v*z=T in the hexagon."""
    assert 0 < u < v and gcd(u,v) == 1
    y0=(T*pow(u,-1,v)) % v
    z0=(T-u*y0)//v
    lows=[ceildiv(-h-y0,v), ceildiv(z0-h,u), ceildiv(-h-y0-z0,v-u)]
    highs=[(h-y0)//v, (z0+h)//u, (h-y0-z0)//(v-u)]
    size=max(0,min(highs)-max(lows)+1)
    return size-int(T==0)


def triple_profile(h,q):
    out=Counter()
    incidence=Counter()
    error_bound=Counter()
    for v in range(2,q):
        for u in range(1,v):
            if gcd(u,v) != 1:
                continue
            for delta in range(1,(q-1)//v+1):
                translation_count=q-delta*v
                for T in range(-h*v,h*v+1):
                    m=triple_fiber(h,u,v,T)
                    if m:
                        t=delta*T
                        out[t]+=translation_count
                        incidence[t]+=translation_count*m
                # Nonzero t only. If there are multiple hits, v<=2h;
                # m-1 <= floor(2h/v). This checks the arithmetic bound.
                if v<=2*h:
                    for T in range(-h*v,h*v+1):
                        if T:
                            error_bound[delta*T]+=translation_count*(2*h//v)
    return out,incidence,error_bound


def literal_profiles(h,k,q):
    ds=directions(h,k)
    counts=Counter()
    incidence=Counter()
    cardinalities=Counter()
    for a in combinations(range(1,q+1),k):
        local=Counter(sum(x*y for x,y in zip(d,a)) for d in ds)
        counts.update(local.keys())
        incidence.update(local)
        cardinalities[len(set(local)|{0})]+=1
    return counts,incidence,cardinalities


def main():
    fibers=profiles=single=cardinal=0
    max_grid_ratio=Fraction(0)
    for h in range(1,8):
        D=directions(h,3)
        for v in range(2,18):
            for u in range(1,v):
                if gcd(u,v)!=1: continue
                exact=Counter(u*d[1]+v*d[2] for d in D)
                for T in range(-h*v-1,h*v+2):
                    m=triple_fiber(h,u,v,T)
                    assert m==exact[T],(h,u,v,T,m,exact[T])
                    if T and m>1:
                        assert v<=2*h and m-1<=2*h//v
                    fibers+=1
        for q in range(3,18):
            p,inc,err=triple_profile(h,q)
            b,binc,_=literal_profiles(h,3,q)
            assert p==b and inc==binc,(h,q)
            for t in p:
                if t: assert 0<=inc[t]-p[t]<=err[t]
            profiles+=1
    # Verify a deterministic, diverse set of full-box single-equation counts
    # against the exact normalized section volume. The bound is deliberately
    # loose: the proof uses boundary blocks, not these observed constants.
    for k in (3,4,5):
        for h in (2,3,5):
            ds=directions(h,k)
            for d in ds[::max(1,len(ds)//35)]:
                g=gcd(*d)
                m=max(abs(x) for x in d)//g
                b=[abs(x) for x in d if x]
                w=sum(x for x in d if x>0)
                for q in (h,2*h+1,3*h+2):
                    c=single_count(d,q)
                    for t in range(-h*q,h*q+1):
                        pred=q**(k-1)*g*spline(b,Fraction(w)+Fraction(t,q)) if t%g==0 else 0
                        ratio=abs(Fraction(c[t])-pred)/q**(k-2)
                        max_grid_ratio=max(max_grid_ratio,ratio)
                        assert ratio<=100*k*k,(d,q,t,ratio)
                        if t%g: assert c[t]==0
                        single+=1
    # Check the rank-one difference-set edge formula directly for all tested
    # distinct tuples whose short homogeneous directions span a single line.
    for h,k,q in ((2,3,18),(3,3,15),(2,4,13),(3,4,11),(2,5,9)):
        D0=set(directions(h,k))|{(0,)*k}
        R=[r for r in directions(2*h,k) if gcd(*r)==1 and next(x for x in r if x)>0 and sum(x!=0 for x in r)>=3]
        assert all(next(x for x in r if x)>0 for r in R)
        J={r:sum(tuple(x+y for x,y in zip(d,r)) in D0 for d in D0) for r in R}
        assert all(J.values())
        for a in combinations(range(1,q+1),k):
            act=[r for r in R if sum(x*y for x,y in zip(r,a))==0]
            if len(act)>1: continue
            actual=len({sum(x*y for x,y in zip(d,a)) for d in D0})
            expected=len(D0)-(J[act[0]] if act else 0)
            assert actual==expected,(h,k,a,act,actual,expected)
            cardinal+=1
    print(f'PASS {fibers} triple fibers, {profiles} complete triple profiles, {single} single-equation section tests, {cardinal} rank<=1 cardinality checks')
    print(f'max observed normalized single-equation error = {max_grid_ratio}')

if __name__=='__main__':
    main()
