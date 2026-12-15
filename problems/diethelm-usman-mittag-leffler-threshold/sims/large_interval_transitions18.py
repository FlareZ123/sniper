#!/usr/bin/env python3
"""Floating-point diagnostics for large negative-beta positive-root folds.
No mathematical claim is based on these finite tests. Requires scipy/numpy.
Uses a gamma-centered signed Laplace quadrature, not a cancellation-prone ML series.
"""
import math
from functools import lru_cache
import numpy as np
from scipy.special import roots_legendre
from scipy.optimize import brentq

PI=math.pi
U=brentq(lambda u: math.log(u)-1-1/u, 2, 5, xtol=1e-14)
LAM=1+U

@lru_cache(None)
def quadrature(n):
    # For diagnostic quadrature only, drop the tails outside this large window.
    # For the stated n>=20, the upper gamma tail is tiny even at x=24.
    xx,ww=roots_legendre(600)
    lo=max(-math.sqrt(n),-24.0); hi=24.0
    x=(hi+lo)/2+(hi-lo)*xx/2
    r=x/math.sqrt(n)
    kernel=np.exp(n*(np.log1p(r)-r))
    return 1+r, ww*(hi-lo)/2*kernel

def gs(a,s,u):
    h=a-1
    p=u**a
    den=1-2*p*math.cos(PI*a)+p*p
    # Express B-A*p around the exact sign-change location.
    # At s=0 use the original expression.
    A=math.sin(PI*s); B=math.sin(PI*(h-s))
    if A>0 and B>0:
        l=math.log(B/A)/a
        d=-B*np.expm1(a*(np.log(u)-l))
    else:
        d=B-A*p
    return u**(a-s)*d/den

def H(v): return math.log(v)-1-1/v

def calc(a,s,n,v):
    r,w=quadrature(n)
    u=v*r
    g=gs(a,s,u)
    # F = (a/pi)*v/sqrt(n)*exp(n H(v))* integral of g times kernel.
    # The second value is the signed integral with the stationary multiplier.
    I=np.dot(w,g)
    J=np.dot(w,(1+u)*g)
    return I,J

def max_log(a,s,n):
    us=(math.sin(PI*(a-1-s))/math.sin(PI*s))**(1/a)
    v=brentq(lambda v:calc(a,s,n,v)[1],us/3,us*3,xtol=2e-14,rtol=1e-14)
    I,J=calc(a,s,n,v)
    assert I>0
    logM=math.log(a/PI*v/math.sqrt(n))+n*H(v)+math.log(I)
    return logM,n/v,v

def constants(a):
    h=a-1
    s=math.atan2(math.sin(PI*h),U**a+math.cos(PI*h))/PI
    du=-U*PI/a*(1/math.tan(PI*s)+1/math.tan(PI*(h-s)))
    L=-LAM/U**2*du
    D=1-2*U**a*math.cos(PI*a)+U**(2*a)
    dD=2*a*U**(a-1)*(U**a-math.cos(PI*a))
    gp=-a*math.sin(PI*s)*U**(2*a-s-1)/D
    b=-U*((3*a+1)/2-s)-U**2/LAM+U**2*dD/D
    C=a/PI*math.sqrt(2*PI)*(-U**3*gp/LAM)
    K=C*math.exp(LAM/U**2*b)
    return s,L,C,K

def solve(a,n):
    s0,L,C,K=constants(a)
    s=brentq(lambda s:max_log(a,s,n)[0],s0/20,(s0+a-1)/2,xtol=1e-15,rtol=1e-14)
    logM,t,v=max_log(a,s,n)
    assert abs(logM)<2e-7,(a,n,logM)
    s_pred=s0-(1.5*math.log(n)-math.log(K))/(n*L)
    t_pred=n/U-1.5*math.log(n)/LAM+math.log(C)/LAM
    return s,t,n*(s-s_pred),t-t_pred

def profile(a,n,s,sigma):
    s0,L,C,K=constants(a)
    ss=s-sigma/n
    logM,t,v=max_log(a,ss,n)
    # Relative value, allowing sign change at y=-1/LAM.
    i0,_=calc(a,ss,n,v)
    errors=[]
    for y in [-0.5,-0.2,0.,0.2,0.5,1.0]:
        vv=n/(t+y)
        ii,_=calc(a,ss,n,vv)
        f=vv/v*math.exp(n*(H(vv)-H(v)))*ii/i0
        pred=(1+LAM*y)*math.exp(-LAM*y)
        errors.append(abs(f-pred)/max(1.,abs(pred)))
    return abs(logM-L*sigma),max(errors)

if __name__=='__main__':
    print(f'u*={U:.12f}; lambda={LAM:.12f}')
    for a in [1.2,1.5,1.8]:
        s0,L,C,K=constants(a)
        print(f'a={a}: s*={s0:.12g}, Lambda={L:.12g}, C*={C:.12g}, K*={K:.12g}')
        ss=[]; errs=[]
        for n in [20,100,500,2000,10000]:
            s,t,es,et=solve(a,n)
            ss.append(s); errs.append((abs(es),abs(et)))
            p=profile(a,n,s,0.1/L)
            print(f'  N={n:5d} s_N={s:.12g} t_N={t:.12g} N*(s-s_asym)={es:+.5g} t-t_asym={et:+.5g} profile_err={p[1]:.5g} logM_err={p[0]:.5g}')
            assert s<s0
        assert all(x<y for x,y in zip(ss,ss[1:])),ss
        assert errs[-1][0]<errs[1][0] and errs[-1][1]<errs[1][1]
        assert max(p)<0.02, (a,p)
    print('PASS: 15 numerical folds, monotone samples, asymptotic and crossover diagnostics (not rigorous interval certificates).')
