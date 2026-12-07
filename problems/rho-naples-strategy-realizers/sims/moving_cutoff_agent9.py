#!/usr/bin/env python3
"""Floating diagnostics only: synthetic regularly varying weights, Borel--Tanner mass.
Requires NumPy and SciPy. No finite-h acceptance criterion is part of the proof.
"""
import numpy as np
from scipy.special import gammaln, logsumexp, ndtr
from scipy.integrate import quad
from math import log, sqrt, exp, expm1

def data(h,d,tau=1/3):
    a=tau/(1-tau); v=a*(1+a)**2; s=sqrt(h*v)
    n=round(h*a+s*d); delta=n-h*a
    l=np.arange(n+1); k=n-l
    lp=-h*tau+log(h)+(k-1)*np.log(h+k)-gammaln(k+1)+k*(log(tau)-tau)
    def theta(m):
        k=n-m; t=k/(h+k)
        return log(t/tau)-t+tau if k else -np.inf
    return n,l,lp,s,delta,theta

def row(h,alpha,gamma=0):
    # w_l=(l+1)^alpha*(log(l+e))^gamma.  The two alpha=-1 cases
    # include both summable (gamma=-2) and nonsummable (gamma=1/2) weights.
    n,l,lp,s,D,theta=data(h,h**.15)
    d=D/s; r=1/theta(0)
    lw=alpha*np.log1p(l)+gamma*np.log(np.log(l+np.e))
    logmass=lw+lp; logH=logsumexp(lw[:int(r)+1])
    logE=lp[0]+logH; logM=lw[int(D)]
    norm=logsumexp(logmass)
    logas=logsumexp([logE,logM]) if alpha<=-1 else logM
    ratios={"full":exp(norm-logas)}
    m=round(.8*r)
    exact=logsumexp(logmass[:m+1])
    approx=(lp[0]+logsumexp(lw[:m+1])) if alpha<=-1 else (
        lp[0]+log(m)+lw[m]+log(quad(lambda x:x**alpha*exp(m*x/r),0,1)[0]))
    ratios["small"]=exp(exact-approx)
    # m/r -> infinity with m/Delta -> 0 or (Delta-m)/Delta -> 0.
    for name,m in [("low",round(s)),("near",round(D-s*sqrt(d)))]:
        exact=logsumexp(logmass[:m+1])
        logB=lw[m]+lp[m]-log(theta(m))
        approx=logsumexp([logE,logB]) if alpha<=-1 else logB
        ratios[name]=exp(exact-approx)
    m=round(D-.7*s)
    exact=logsumexp(logmass[:m+1])
    approx=logsumexp([logE,logM+log(ndtr((m-D)/s))]) if alpha<=-1 else (
        logM+log(ndtr((m-D)/s)))
    ratios["central"]=exp(exact-approx)
    for name,m in [("upper",round(D+s*sqrt(d))),("far",n//2),("last",n-1)]:
        exact=logsumexp(logmass[m:])
        approx=lw[m]+lp[m]-log(-expm1(theta(m)))
        ratios[name]=exp(exact-approx)
    return ratios

def F(delta,r):
    return log(r) if delta==0 else expm1(delta*log(r))/delta

def variable(h,u):
    # Moment order p=1/2+u/log r in the log-log crossover window.
    s=sqrt(h*1.125)
    d=sqrt(max(1,2*log(log(s))+log(log(log(s)))-log(np.pi)))
    n,l,lp,s,D,theta=data(h,d)
    r=1/theta(0); delta=u/log(r); p=.5+delta
    assert p>0
    lw=np.full(l.shape,-np.inf)
    lw[1:]=p*np.log(l[1:])-1.5*np.log1p(l[1:])
    logZ=logsumexp(lw+lp); e=lp[0]+log(F(delta,r)); mac=(-1+delta)*log(D)
    return p, exp(logZ-logsumexp([e,mac])),exp(mac-e)

if __name__ == "__main__":
    print("moving cutoff: each value is literal floating sum / asymptotic equivalent")
    for a,g in [(-1.5,0),(-1,.5),(-1,-2),(-.5,0)]:
        for h in [10**4,10**5,10**6]:
            print(a,g,h,{k:round(v,5) for k,v in row(h,a,g).items()})
    print("varying moment: h, u, (p, normalization ratio, macro/endpoint ratio)")
    for h in [10**4,10**5,10**6]:
        for u in [-1,0,1]:
            print(h,u,tuple(round(x,6) for x in variable(h,u)))
