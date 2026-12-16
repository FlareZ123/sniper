#!/usr/bin/env python3
"""Floating diagnostic of the general endpoint theorem, not Naples coefficients."""
import math
import numpy as np
from scipy.special import gammaln, logsumexp, zeta

def diagnostic(h, target_d, eps=.5, tau=1/3):
    a=tau/(1-tau); v=tau/(1-tau)**3; s=math.sqrt(h*v)
    n=round(h*a+s*target_d); delta=n-h*a; m=int(eps*delta)
    R=tau*math.exp(-tau)
    l=np.arange(n+1); k=n-l
    lp=-h*tau+math.log(h)+(k-1)*np.log(h+k)+k*math.log(R)-gammaln(k+1)
    logw=lp-1.5*np.log1p(l)
    logBP=math.log(float(zeta(1.5)))+lp[0]
    t=n/(n+h); tm=(n-m)/(n-m+h)
    theta=math.log(t/tau)-t+tau; theta_m=math.log(tm/tau)-tm+tau
    logmacro=-1.5*math.log(delta)
    logboundary=-1.5*math.log(m)+lp[m]-math.log(theta_m)
    logend=logsumexp(logw[:m+1]); logtot=logsumexp(logw)
    half=logsumexp(logw[1:]+.5*np.log(l[1:]))
    return dict(h=h,d=delta/s,
        normalizer_ratio=math.exp(logtot-np.logaddexp(logBP,logmacro)),
        endpoint_ratio_old=math.exp(logend-logBP),
        endpoint_ratio_repaired=math.exp(logend-np.logaddexp(logBP,logboundary)),
        half_ratio_old=math.exp(half+math.log(delta)),
        half_ratio_repaired=math.exp(half-np.logaddexp(lp[0]+math.log(math.log(1/theta)),-math.log(delta))))

if __name__=="__main__":
    for h in (10_000,100_000,1_000_000):
        print("rare endpoint",diagnostic(h,h**.15))
    for h in (10_000,100_000,1_000_000):
        s=math.sqrt(h*1.125)
        print("half moment",diagnostic(h,math.sqrt(math.log(math.log(s)))))
