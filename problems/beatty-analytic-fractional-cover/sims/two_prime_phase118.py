#!/usr/bin/env python3
"""Exact rational checks of the {2,p} phase law and power-multiplier maxima.
No external libraries. The finite checks supplement, not replace, the proof.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, floor
import argparse


def dist(x):
    z=x-floor(x)
    return min(z,1-z)


def nearest(x):
    return floor(x+F(1,2))


def phase(p,b,U):
    """Closed-form scaled cutoff for base 2p, U=2p*theta."""
    g=gcd(b,2*p)
    d=dist(U)
    if g==1:
        return F(p,2)+ (min(d,F(1,6)+d/3) if p==3 else d)
    if g==p:
        return F(p-1,2)+p*dist(U/p)
    if g==2:
        if p>=7 or nearest(U)%2:
            return F(p+1,2)-d
        if p==5:
            return min(3-d,F(14,5)-d/5)
        return max(1+d,F(4,3)-d/3)
    assert g==2*p
    v=U/p; d=dist(v)
    if nearest(v)%2:
        return p*(1-d)
    return max(p*d,p*(1-d)-1)


def exhaustive_base(p,b,U):
    """Try every legal pair sum and solve the final one-dimensional box."""
    theta=U/(2*p)
    a=[theta+F(b*i,p) for i in range(p)]
    choices=[]
    for ai in a:
        t=2*ai+F(b,2)
        s=t-floor(t)
        options=[(s/2,s/2), ((1+s)/2,(1-s)/2)]
        # s=0 also admits pair sum 2, which has zero margin.
        choices.append(options)
    best=F(0)
    for opts in product(*choices):
        mids,cs=zip(*opts)
        rho=dist(sum(mids)-sum(a))
        q=min(min(cs),(sum(cs)-rho)/p)
        best=max(best,q)
    return 2*p*best


def grid_formula(p,g,L):
    """Closed-form maximum of min_i phase(p,g,U+g*i/L)."""
    if g==1:
        d=F(1,2*L)
        return F(p,2)+(min(d,F(1,6)+d/3) if p==3 else d)
    if g==p:
        return F(p-1,2)+F(p,2*L)
    if g==2:
        if p>=7:
            m=L//gcd(L,2)
            return F(p,2)+F(1,2*m)
        if p==5:
            if L==1:return F(3)
            if L==2:return F(14,5)
            m=L//gcd(L,2)
            return F(5,2)+F(1,2*m)
        assert p==3
        if L==1:return F(2)
        if L%2==0:
            m=L//2
            if m==1:return F(3,2)
            return F(5,4)+(F(1,6*m) if m%2==0 else F(1,4*m))
        return F(5,4)+(F(5,12*L) if L%4==1 else F(1,4*L))
    assert g==2*p
    if L%2==0:
        m=L//2
        return F(p-1,2)+F(p,2*m)*(1-dist(F(m,p)))
    return F(p-1,2)+F(p,L)*(1-dist(F(L*(p+1),2*p)))


def breakpoints(p,g):
    if g==1:
        return [F(0),F(1,4),F(1,2),F(3,4),F(1)] if p==3 else [F(0),F(1,2),F(1)]
    if g==p:
        return [F(0),F(p,2),F(p)]
    if g==2:
        # Extra quarter points harmless for p>=7.
        return [F(i,4) for i in range(9)]
    return [F(0),F(p-1,2),F(p,2),F(p),F(3*p,2),F(3*p+1,2),F(2*p)]


def exact_grid(p,g,L):
    """Optimize the affine lower envelope on the exact arrangement cells."""
    h=F(g,L)
    bp=sorted(set([F(0),h]+[x%h for x in breakpoints(p,g)]))
    best=F(0)
    for a,b in zip(bp,bp[1:]):
        # On each interval the L functions are affine. Keep the lowest
        # intercept for each slope; their lower envelope is concave.
        lines={}
        for i in range(L):
            ya=phase(p,g,a+i*h); yb=phase(p,g,b+i*h)
            slope=(yb-ya)/(b-a)
            lines[slope]=min(lines.get(slope,ya),ya)
        lines=list(lines.items())
        candidates=[F(0),b-a]
        for k,(s,y) in enumerate(lines):
            for t,z in lines[k+1:]:
                x=(z-y)/(s-t)
                if 0<x<b-a:candidates.append(x)
        for x in candidates:
            best=max(best,min(y+s*x for s,y in lines))
    return best


def verify(max_L):
    n=0
    for p in (3,5,7):
        for b in range(2*p):
            for k in range(16*p+1):
                U=F(k,8)
                a=phase(p,b,U); e=exhaustive_base(p,b,U)
                assert a==e,(p,b,U,a,e)
                n+=1
    print('base exhaustive exact checks:',n,flush=True)
    n=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,43,59,101):
        for g in (1,2,p,2*p):
            for L in range(1,max_L+1):
                a=grid_formula(p,g,L); e=exact_grid(p,g,L)
                assert a==e,(p,g,L,a,e)
                n+=1
    print('grid exact lower-envelope maxima:',n,flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--max-L',type=int,default=64)
    verify(ap.parse_args().max_L)
