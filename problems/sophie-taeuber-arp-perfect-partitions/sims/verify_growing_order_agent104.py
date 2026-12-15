#!/usr/bin/env python3
"""Finite diagnostics for the growing-order corridor proof; not proof premises."""
from cmath import exp
import mpmath as mp
from decimal import Decimal, localcontext
from fractions import Fraction
from functools import lru_cache
from math import comb, pi

def reference(x, h, r, depth, real=False):
    """Evaluate Q^depth and its cap on shifted arguments via memoization."""
    scalar = Decimal if real else mp.mpc
    root = (lambda z: z.sqrt()) if real else mp.sqrt
    a = scalar(6)/r
    delta = h*a
    def arg(k):
        return x+k*delta
    @lru_cache(None)
    def clip(l,k):
        U,V=vec(l,k),vec(l,k-1)
        return [scalar(0)]+[u-v for u,v in zip(U,V)]+[scalar(0)]
    @lru_cache(None)
    def cap(l,k):
        u=vec(l,k)
        c=clip(l,k)[1:h]
        t=arg(k)
        corr=2*sum(v*w for v,w in zip(c,u))-sum(v*v for v in c)
        assert abs(corr/t)<1/2
        return root(t)*root(1+corr/t)
    @lru_cache(None)
    def fields(l,k):
        u=[scalar(0)]+list(vec(l,k))+[(cap(l,k)+cap(l,k+1))/2]
        c=clip(l,k)
        cp=clip(l,k+1)
        Y=[u[j+1]-u[j] for j in range(h)]
        F=[(c[j+1]**2+cp[j]**2)/(2*Y[j]) for j in range(h)]
        return u,Y,F
    @lru_cache(None)
    def vec(l,k):
        t=arg(k)
        if l==0:
            return tuple(root(t)*j/h for j in range(1,h))
        u,Y,F=fields(l-1,k)
        v,w=vec(l-1,k-1),vec(l-1,k+1)
        a0=a*h*h/(2*t)
        rhs=[]
        for j in range(1,h):
            aj=a/(2*Y[j]*Y[j-1])
            N=(a0-aj)*(u[j+1]+u[j-1]-2*u[j])
            rhs.append((F[j]-F[j-1]+N-(v[j-1]+w[j-1]-2*u[j]))/a0)
        first=-sum((h-j)*rhs[j-1] for j in range(1,h))/h
        return tuple(j*u[-1]/h+j*first+sum((j-s)*rhs[s-1] for s in range(1,j)) for j in range(1,h))
    u,Y,F=fields(depth,0)
    v,w=vec(depth,-1),vec(depth,1)
    residual=max(abs(v[j-1]+w[j-1]-2*u[j]+a/(2*Y[j]*Y[j-1])*(u[j+1]+u[j-1]-2*u[j])-F[j]+F[j-1]) for j in range(1,h))
    return cap(depth,0),residual

def exact_checks():
    coef=Fraction(1,2)
    for p in range(1,501):
        assert abs(coef)==Fraction(comb(2*p,p),4**p*(2*p-1))
        assert abs(coef)>=Fraction(1,(2*p+1)*(2*p-1))
        coef*=Fraction(1-2*p,2*(p+1))
    for P in range(2,31):
        r=P**200
        n=r*r
        assert P**26*P**174<=r
        assert P**80*P**120<=r
        assert P**12*P**188<=r
        assert (P**41*r)**8<=n**5
    def mul(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,v in enumerate(a):
            for j,w in enumerate(b): c[i+j]+=v*w
        return c
    def power(a,p):
        b=[1]
        for _ in range(p): b=mul(a,b)
        return b
    for p in (1,2,7,15):
        for d in (1,3,9):
            assert power([-1]+[0]*(d-1)+[1],p)==mul(power([-1,1],p),power([1]*d,p))
    print('EXACT COEFFICIENT AND POWER GATES PASS',flush=True)

def reference_checks():
    # Modest diagnostic parameters, not the very large theorem gate.
    with localcontext() as ctx:
        ctx.prec=80
        for h in (2,4,8):
            for r in (100000,10000000):
                values=[reference(Decimal('1.5'),h,r,l,True)[1] for l in range(6)]
                assert values[0]>0 and all(y<x for x,y in zip(values,values[1:]))
                print(f'h={h} r={r} residuals:', ' '.join(f'{v:.3E}' for v in values),flush=True)
    # Approximate Cauchy-coefficient diagnostic; no numerical error bound is claimed.
    # High precision is necessary: subtractive cancellation defeats double precision.
    rho=.98
    M=1024
    mp.mp.dps=70
    for h in (2,4):
        r=1000000
        samples=[]
        for j in range(M):
            x=mp.mpc(1+rho*exp(2j*pi*j/M))
            z,_=reference(x,h,r,4)
            samples.append(complex(z-mp.sqrt(x)))
        err=max(map(abs,samples))
        assert err<.02
        ratios=[]
        for p in (1,5,20,50,100):
            coeff=sum(v*exp(-2j*pi*p*j/M) for j,v in enumerate(samples))/M/rho**p
            expected=float(Fraction(comb(2*p,p),4**p*(2*p-1)))
            ratio=abs(coeff)/expected
            assert ratio<.25,(h,p,ratio)
            ratios.append(ratio)
        print(f'h={h} complex cap max error={err:.4g}; derivative relative errors={ratios}',flush=True)
    print('REFERENCE DIAGNOSTICS PASS',flush=True)

if __name__=='__main__':
    exact_checks()
    reference_checks()
