#!/usr/bin/env python3
"""Exact rational diagnostics for rotation Hall gap formulas, no floats."""
from collections import Counter
from fractions import Fraction as F
from math import gcd
from random import Random


def gaps(points):
    p = sorted({x % 1 for x in points})
    assert p
    return [b-a for a,b in zip(p,p[1:]+[p[0]+1])]


def orbit(theta, n, z=(F(0),)):
    return {(a+j*theta)%1 for a in z for j in range(n)}


def moment(points, s):
    return sum(l**(s+1) for l in gaps(points))/(2**s*(s+1))


def cf(theta):
    # Standard convergents of 0 < theta < 1; include (-1,0) indexing.
    a=[]; p=[1,0]; q=[0,1]; x=theta
    while x:
        x=1/x; b=x.numerator//x.denominator; x-=b
        a.append(b); p.append(b*p[-1]+p[-2]); q.append(b*q[-1]+q[-2])
    return a,p,q


def gap_cf(theta,n):
    a,p,q=cf(theta)
    d=[abs(qi*theta-pi) for pi,qi in zip(p,q)]
    for i,b in enumerate(a,1): # i indexes convergent k=i-1
        if q[i]+q[i-1] <= n < q[i+1]+q[i]:
            c,r=divmod(n-q[i-1],q[i]); assert 1<=c<=b
            l1=d[i]; l2=d[i-1]-c*l1; l3=l1+l2
            out=Counter()
            for l,m in [(l1,n-q[i]),(l2,r),(l3,q[i]-r)]:
                if m: assert l>0; out[l]+=m
            return out
    raise AssertionError((theta,n))


def cd(x,z):
    t=(x-z)%1
    return min(t,1-t)


def independent_integral(points,s):
    # Arrange every distance function's affine pieces, then every pairwise
    # crossing. Integrate the lower affine envelope independently of gaps.
    pts=sorted(points)
    knots=sorted({F(0),F(1),*pts,*[(p+F(1,2))%1 for p in pts]})
    ans=F(0)
    for l,r in zip(knots,knots[1:]):
        vals=[(cd(l,z),cd(r,z)) for z in pts]
        splits={F(0),F(1)}
        for i,(a,b) in enumerate(vals):
            for c,d in vals[:i]:
                if (b-a)!=(d-c):
                    t=(c-a)/((b-a)-(d-c))
                    if 0<t<1: splits.add(t)
        splits=sorted(splits)
        for u,v in zip(splits,splits[1:]):
            w=(u+v)/2
            a,b=min(vals,key=lambda ab:ab[0]+w*(ab[1]-ab[0]))
            x=a+u*(b-a); y=a+v*(b-a)
            ans+=(r-l)*(v-u)*sum(x**i*y**(s-i) for i in range(s+1))/(s+1)
    return ans


def phase_profile(z,q,t,s):
    return sum(max(F(0),l-t)**(s+1) for l in gaps(q*x for x in z))/(2**s*(s+1))


def run():
    n_gap=n_int=n_phase=n_grid=0
    for den in range(2,44):
        for num in range(1,den):
            if gcd(num,den)!=1: continue
            theta=F(num,den); pts=set()
            for n in range(1,den+1):
                pts.add((n-1)*theta%1)
                assert Counter(gaps(pts))==gap_cf(theta,n),(theta,n)
                n_gap+=1
    rng=Random(1701)
    for _ in range(90):
        den=rng.randrange(2,29); theta=F(rng.randrange(1,den),den)
        n=rng.randrange(1,9); z=tuple(F(rng.randrange(0,12),12) for _ in range(rng.randrange(1,4)))
        pts=orbit(theta,n,z)
        for s in (1,2,3):
            assert independent_integral(pts,s)==moment(pts,s),(theta,n,z,s)
            n_int+=1
    for _ in range(250):
        den=rng.randrange(3,190); theta=F(rng.randrange(1,den),den)
        _,p,q=cf(theta)
        z=tuple(F(rng.randrange(0,31),31) for _ in range(rng.randrange(1,5)))
        for i in range(1,len(q)-1):
            qi,Q=q[i],q[i+1]
            for n in {qi,Q,rng.randrange(qi,Q+1)}:
                pts=orbit(theta,n,z); t=F(n,Q)
                # For s=1 and 2, the proof gives scaled distance errors
                # <= 2q/Q, and scaled distance sum <= 2 for squares.
                for s in (1,2):
                    real=qi**s*moment(pts,s)
                    pred=phase_profile(z,qi,t,s)
                    assert abs(real-pred)<=2*s*F(qi,Q),(theta,i,n,z,s,real,pred)
                    n_phase+=1
    for size in range(2,24):
        for step in range(1,size):
            # Arbitrary integer cap, exact terminal path bottleneck; no graph
            # optimization assumption. Compare the recurrence pointwise.
            cap=[rng.randrange(0,50) for _ in range(size)]; u=cap[:]
            for h in range(size+1):
                brute=[min(cap[(x-j*step)%size] for j in range(h+1)) for x in range(size)]
                assert u==brute
                n_grid+=1
                u=[min(cap[x],u[(x-step)%size]) for x in range(size)]
            assert u==brute
    print(f'PASS three-gap {n_gap}; independent integrals {n_int}; phase bounds {n_phase}; finite path caps {n_grid}')

if __name__=='__main__': run()
