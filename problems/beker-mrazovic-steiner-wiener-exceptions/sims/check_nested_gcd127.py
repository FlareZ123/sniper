#!/usr/bin/env python3
"""Exact finite regression for nested cyclotomic gcd descent (Agent 127).
Requires Python 3.10+ and SymPy. The asymptotic theorem is proved in prose;
these tests independently check the identities, integral inverse denominators,
gcd descent, shift divisibility, and balanced segment discrepancy.
"""
from fractions import Fraction
from functools import reduce
from math import comb, gcd, lcm
import random
import sympy as sp

X = sp.Symbol("X")
T = sp.Symbol("T")

def mul(a,b,cap=None):
    n=len(a)+len(b)-1
    if cap is not None: n=min(n,cap+1)
    c=[0]*n
    for i,x in enumerate(a):
        if not x or i>=n: continue
        for j,y in enumerate(b[:n-i]):
            c[i+j]+=x*y
    return c

def coeffs(p,x=X):
    return [int(z) for z in reversed(sp.Poly(p,x).all_coeffs())]

def gcdlist(xs):
    return reduce(gcd,xs,0)

def s_step(d):
    return [comb(d,j+1) for j in range(d)]

def xdiff(d):
    return [-1]+[0]*(d-1)+[1]

def f(n,k,a):
    return comb(n-1,k)-comb(a,k)-comb(n-a,k)

def values(poly,n,k,r):
    return [sum(c*f(n,k,a+j) for j,c in enumerate(poly))
            for a in range(1,k-r+2)]

def balanced_period(D):
    return [d for _,d in sorted((Fraction(2*j-1,2*(D+1-d)),d)
             for d in range(1,D+1) for j in range(1,D+2-d))]

def exact_content(steps,extras,k,cycloT):
    r=len(steps)
    h=[2,1]
    for d in steps: h=mul(h,s_step(d),k-r)
    for m in extras: h=mul(h,cycloT[m],k-r)
    return gcdlist(h[:k-r+1])

def x_profile(steps,extras,cycloX):
    h=[1]
    for d in steps: h=mul(h,xdiff(d))
    for m in extras: h=mul(h,cycloX[m])
    return h

def check_denominators():
    checked=0
    for D in range(2,31):
        ps={m:sp.Poly(sp.cyclotomic_poly(m,X),X,domain=sp.QQ)
            for m in range(2,D+1)}
        for m,P in ps.items():
            C=m*lcm(*range(1,D//m+1))
            R=P.diff().rem(P)
            for j,Q in ps.items():
                if j!=m: R=(R*Q.rem(P)).rem(P)
            inverse=sp.invert(R,P)
            assert all((C*z).q==1 for z in inverse.all_coeffs()),(D,m)
            assert (R*inverse).rem(P)==sp.Poly(1,X,domain=sp.QQ)
            checked+=1
        assert lcm(*range(1,D+1))==reduce(lambda a,b:a*b,
                  (int(P.eval(1)) for P in ps.values()),1)
    return checked

def check_gcd_descent():
    rng=random.Random(12720261214)
    profiles=transitions=scales=0
    for k in range(4,42,2):
        for D in range(2, min(k,9)):
            cycloX={m:coeffs(sp.cyclotomic_poly(m,X)) for m in range(2,D+1)}
            cycloT={m:coeffs(sp.cyclotomic_poly(m,1+T),T) for m in range(2,D+1)}
            period=balanced_period(D)
            offset=rng.randrange(len(period))
            steps=[period[(offset+j)%len(period)] for j in range(k)]
            Q0=lcm(*range(1,D+1))
            n=10000+2*rng.randrange(100)
            old=exact_content(steps,[],k,cycloT)
            assert old==2*reduce(lambda a,b:a*b,steps,1)
            for r in range(k-1,1,-1):
                d=steps[r]
                sub=steps[:r]
                extras=[m for m in range(2,d+1) if d%m==0]
                s=k-r
                M=exact_content(sub,extras,k,cycloT)
                assert old%M==0 and (Q0*s)%(old//M)==0
                transitions+=1
                while True:
                    p=x_profile(sub,extras,cycloX)
                    for n0 in (n,n+2):
                        assert gcdlist(values(p,n0,k,r))==M,(k,D,r,extras)
                        profiles+=1
                    if not extras: break
                    m=extras[0]
                    multiplicity=(1 if m==2 else 0)+sum(x%m==0 for x in sub)+1
                    C=m*lcm(*range(1,D//m+1))
                    new=exact_content(sub,extras[1:],k,cycloT)
                    assert M%new==0
                    assert (Q0*(s+1)*C*multiplicity)%(M//new)==0,(k,D,r,m)
                    M=new
                    extras=extras[1:]
                    transitions+=1
                old=M
                scaled=[d*(2 if j<r//2 else 1) for j,d in enumerate(sub)]
                assert all(z%M==0 for z in values(x_profile(scaled,[],{}),n,k,r))
                scales+=1
            if k-2>=2*D-1:
                assert old==1
    return profiles,transitions,scales

def check_balanced():
    rng=random.Random(127)
    count=0
    for D in range(2,81):
        seq=balanced_period(D)
        b=len(seq)
        for _ in range(50):
            start=rng.randrange(2*b)
            length=rng.randrange(3*b+1)
            counts=[0]*(D+1)
            for j in range(length): counts[seq[(start+j)%b]]+=1
            assert all(abs(b*counts[d]-length*(D+1-d))<=6*b for d in range(1,D+1))
            count+=1
    return count

def check_residue_groups():
    rng=random.Random(5127)
    checked=0
    for q in range(1,25):
        for _ in range(20):
            ws=[rng.randint(1,80) for __ in range(rng.randint(1,5))]
            g=gcdlist([q]+ws)
            found={0}
            for w in ws:
                found={(a+j*w)%q for a in found for j in range(q//g)}
            assert found==set(range(0,q,g))
            checked+=1
    return checked

if __name__=="__main__":
    print("integral inverse denominator cases:",check_denominators())
    print("fixed-divisor / descent / scaled-profile cases:",check_gcd_descent())
    print("balanced segment cases:",check_balanced())
    print("residue group cases:",check_residue_groups())
