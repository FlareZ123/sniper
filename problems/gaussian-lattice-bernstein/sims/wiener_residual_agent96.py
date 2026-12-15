#!/usr/bin/env python3
"""Finite regressions of the exact identities in A96's Wiener residual proof.
Not a numerical proof of the Fourier-measure or asymptotic estimates.
Uses only Python's standard library.
"""
import cmath
import math
import random
from fractions import Fraction

rng = random.Random(961215)
dot = lambda a,b: sum(x*y for x,y in zip(a,b))
sq = lambda a: sum(x*x for x in a)
sub = lambda a,b: tuple(x-y for x,y in zip(a,b))

def solve(A,b):
    A=[list(map(complex,r))+[complex(v)] for r,v in zip(A,b)]
    n=len(A)
    for k in range(n):
        i=max(range(k,n), key=lambda i: abs(A[i][k]))
        A[k],A[i]=A[i],A[k]
        d=A[k][k]
        assert abs(d)>1e-12
        A[k]=[v/d for v in A[k]]
        for j in range(n):
            if j!=k:
                d=A[j][k]
                A[j]=[u-d*v for u,v in zip(A[j],A[k])]
    return [r[-1] for r in A]

max_phase_error=max_interp_error=0.0
for _ in range(120):
    n=rng.randrange(2,7)
    a=rng.sample([(3*x,3*y) for x in range(-2,3) for y in range(-2,3)],n)
    y=(rng.uniform(-1,1),rng.uniform(-1,1))
    eta=(rng.uniform(-2,2),rng.uniform(-2,2))
    sig=rng.uniform(.15,1)
    s=[tuple((v-u+1j*t)/math.sqrt(2) for v,u,t in zip(x,y,eta)) for x in a]
    q=[sum(abs(v)**2 for v in w) for w in s]
    G0=[[math.exp(-sig*sq(sub(x,z))/4) for z in a] for x in a]
    # Matrix row b evaluates coherent kernel centered at column a.
    G=[[cmath.exp(sig*dot(w,tuple(v.conjugate() for v in z))-sig*(q[i]+q[j])/2)
        for j,z in enumerate(s)] for i,w in enumerate(s)]
    D=[cmath.exp(-1j*sig*dot(eta,x)/2) for x in a]
    for i in range(n):
        for j in range(n):
            err=abs(G[i][j]-D[i]*G0[i][j]*D[j].conjugate())
            # Direct sign convention: correct D is checked below if this fails.
            max_phase_error=max(max_phase_error,err)
    invcols=[solve(G0,[i==j for i in range(n)]) for j in range(n)]
    for w in s:
        val=0j
        for i in range(n):
            for j in range(n):
                ph=cmath.exp(-1j*sig*dot(eta,sub(a[i],a[j]))/2)
                amp=math.exp(-sig*(sq(sub(a[i],y))+sq(sub(a[j],y))+2*sq(eta))/4)
                val+=invcols[j][i]*ph*amp*cmath.exp(sig*dot(tuple(v.conjugate() for v in s[i]),w))
        max_interp_error=max(max_interp_error,abs(val-1))
assert max_phase_error<2e-12, max_phase_error
assert max_interp_error<2e-9, max_interp_error

# Exact normalized affine factors and union identity over Gaussian rationals.
def C(x,y=0): return (Fraction(x),Fraction(y))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[0],-a[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def div(a,b):
    d=b[0]**2+b[1]**2
    return mul(a,(b[0]/d,-b[1]/d))
one=C(1); zero=C(0)
count=0
for _ in range(500):
    e=rng.choice([(1,0),(0,1),(3,4),(-4,3)])
    tangent=(-e[1],e[0])
    c=(rng.randrange(-5,6),rng.randrange(-5,6))
    a=tuple(c[i]+rng.randrange(-5,6)*tangent[i] for i in range(2))
    # Use one common tangent displacement, not independently chosen coordinates.
    k=rng.randrange(-5,6); a=tuple(c[i]+k*tangent[i] for i in range(2))
    y=(Fraction(rng.randrange(-10,11),3),Fraction(rng.randrange(-10,11),3))
    eta=(Fraction(rng.randrange(-10,11),7),Fraction(rng.randrange(1,11),7))
    w=tuple(C(a[i]-y[i],eta[i]) for i in range(2))  # sqrt(2)*s
    ellnum=add(mul(C(e[0]),w[0]),mul(C(e[1]),w[1]))
    den=C(dot(e,sub(c,y)),dot(e,eta))
    if den!=zero:
        assert div(ellnum,den)==one
        factor=add(one,neg(div(ellnum,den)))
        assert factor==zero
        count+=1
    # individual-coordinate factor
    assert div(w[1],C(a[1]-y[1],eta[1]))==one
    # product union of arbitrary residuals, one exactly 1
    vals=[C(Fraction(rng.randrange(-4,5),3),Fraction(rng.randrange(-4,5),7)) for j in range(8)]
    vals[rng.randrange(len(vals))]=one
    prod=one
    for v in vals: prod=mul(prod,add(one,neg(v)))
    assert add(one,neg(prod))==one

# Factorial line-cardinal bound, exact integer version.
for s in range(1,101):
    for B in (1,2,7,100,10000):
        prod=math.prod(B+j for j in range(1,s+1))
        assert prod<=(B+s)**s

# Canonical product scalar coefficient majorant:
# (1-u)e^u-1 = sum_{k>=2}(1-k)u^k/k!
# positive coefficient sum plus 1 <= exp(2*r*r).
for i in range(1,2000):
    r=i/200
    logmajor=math.log(2+(r-1)*math.exp(r))
    assert logmajor<=2*r*r+1e-12

print("PASS: 120 shifted coherent Gram/interpolation tests;",
      "max phase error",max_phase_error,"max value error",max_interp_error)
print("PASS:",count,"exact Gaussian-rational line factors; 500 union identities;")
print("PASS: 500 exact factorial comparisons and 1999 canonical-majorant samples.")
