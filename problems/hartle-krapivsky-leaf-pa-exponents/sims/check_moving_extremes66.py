#!/usr/bin/env python3
"""Moving first-critical-window diagnostics (no simulation premise).
Solve the two saddle-age equations, compute cross ratios, and integrate the
exact killed NB upper tail using stable beta-integral Gauss-Laguerre evaluation.
Requires numpy, scipy. Formulas use t=log N/g, a=1+lambda/t.
"""
import math
import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import roots_laguerre, logsumexp, betaln

G=(1+math.sqrt(5))/2
G1=2/math.sqrt(5)
U,W=roots_laguerre(64)

def leaf(p,lam):
    f=1/p if lam==0 else -lam/math.expm1(-lam*p)
    fp=-f*(f-lam)
    fpp=-fp*(2*f-lam)
    return f,fp,fpp

def robin(p,lam):
    h=lam*p/2
    if abs(h+1)<1e-7:
        q=3*(h+1)-.6*(h+1)**2
        qp=3-1.2*(h+1)
    elif h>-1:
        v=brentq(lambda z:-z/math.tan(z)-h,1e-9,math.pi-1e-10,xtol=1e-14)
        q=v*v; qp=2*q/(q+h+h*h)
    else:
        v=brentq(lambda z:-z/math.tanh(z)-h,1e-9,-h+1e-10,xtol=1e-14)
        q=-v*v; qp=2*q/(q+h+h*h)
    chi=(q+h*h)/p**2
    chp=(h*qp-2*q)/p**3
    return chi,chp,qp/p

def centers(lam):
    pl=brentq(lambda p:p-leaf(p,lam)[0]/leaf(p,lam)[1]-1,1e-5,1)
    pb=brentq(lambda p:p-robin(p,lam)[0]/robin(p,lam)[1]-1,1e-5,1)
    f,fp,fpp=leaf(pl,lam); chi,chp,qeta=robin(pb,lam)
    xl=-G/fp; xb=-G/chp
    h=abs(lam)/2
    m=pl/3 if h==0 else (1/math.tanh(h*pl)-h*pl/math.sinh(h*pl)**2)/(2*h)
    assert 0<pl<pb<1
    assert 0<xl*m/xb<1 and 0<xb*qeta/xl<1
    return pl,pb,xl,xb,xl*m/xb,xb*qeta/xl

def check_tail(lam,t):
    pl,pb,xl,xb,*_=centers(lam)
    a=1+lam/t; b=(1+math.sqrt(1+4*a*a))/2
    k=round(xl*t*t); x=k/t**2
    pstar=brentq(lambda p:G+x*leaf(p,lam)[1],1e-8,20)
    f,fp,fpp=leaf(pstar,lam); scale=math.sqrt(t*x*fpp)
    I=G*pstar+x*f
    logpred=.5*math.log(t)+math.log(G*math.sqrt(2*math.pi/(x*fpp)))+x*f*f/2-G1*lam*pstar-t*I
    # I_q(k,a) = q^k/(k Beta(k,a)) int exp(-u)(1-q exp(-u/k))^(a-1) du.
    # scipy's betaln avoids factorial overflow; use relative integrand.
    def integrand(y):
        p=pstar+y/scale
        if p<=0:return 0.
        f0=leaf(p,lam)[0]; logq=-math.log1p(f0/t)
        logb=logsumexp(np.log(W)+(a-1)*np.log(-np.expm1(logq-U/k)))
        logprob=k*logq-math.log(k)-betaln(k,a)+logb
        v=math.log(b*t/scale)-b*t*p+logprob-logpred
        return math.exp(v)
    lo=max(-15.,-pstar*scale); hi=20.
    return k,quad(integrand,lo,hi,epsabs=1e-9,epsrel=1e-9,limit=120)[0]

if __name__=='__main__':
    for lam in [-16.,-12.,-8.,-4.,-2.,-1.,0.,1.,2.,4.,8.,12.,16.]:
        vals=centers(lam)
        print('lambda=%g pL,pB,xL,xB,ratios=' % lam, ' '.join('%.9g'%v for v in vals))
    for lam in [-4.,-1.,0.,1.,4.]:
        for t in (50.,200.,1000.):
            k,r=check_tail(lam,t)
            print('tail lambda=%g t=%g k=%d exact/pred=%.9g'%(lam,t,k,r))
