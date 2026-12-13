#!/usr/bin/env python3
"""Diagnostics for uniform large-a leaf and ordinary killed-chain tails.
Python 3 + mpmath. The analytic proofs do not use these computations.
Leaf: direct scaled integral (9), no fixed-a Stirling approximation.
Ordinary: full positive triangular balance recurrence, rescaled by Q^n.
"""
import math
import mpmath as mp
mp.mp.dps = 35


def leaf(k,e):
    e=mp.mpf(e); b=(e+mp.sqrt(e*e+4))/2; h=1-e; beta=b/h
    logP=-mp.loggamma(k+1) if e==0 else mp.loggamma(1/e+k)-mp.loggamma(1/e)+k*mp.log(e)-mp.loggamma(k+1)
    logh=-1 if e==0 else mp.log1p(-e)/e
    def fn(x):
        if x<=0 or x>=k: return mp.mpf(0)
        E=x/k
        extra=E if e==0 else -mp.log1p(-e*E)/e
        return mp.exp((beta-1)*mp.log(x)+extra+k*(mp.log1p(-E)-mp.log1p(-e*E)))
    cuts=[0]+[z for z in (1,4,16,64,256) if z<k]+[k]
    integral=mp.quad(fn,cuts)
    logmass=mp.log(beta)+logP+logh-beta*mp.log(k)+mp.log(integral)
    logapprox=mp.loggamma(beta+1)+logP+logh-beta*mp.log(h)-beta*mp.log(k)
    return logmass,mp.exp(logmass-logapprox)


def ordinary(e,nmax):
    b=(e+math.sqrt(e*e+4))/2; d=(1-e)/2
    Q=1+2*d*b-e*b*b; xi=d-e*b
    # A(Q)-1 from the rationalized square difference, avoiding cancellation.
    c=(1+e)/2
    Aminus=e*e*Q*(Q-1)/(2*xi*(c-e*Q+xi)) if e else 0
    C=2*b*xi/Q*math.exp(-math.log1p(Aminus)/e) if e else .5
    old=[b/(b+1)]
    print('ordinary e=',e,'Q=',Q,'target C=',C)
    for n in range(1,nmax+1):
        new=[0.]*(n+1)
        for l in range(n,-1,-1):
            up=Q*(1+e*(l-1))*old[l-1] if l else 0.
            down=(l+1)*new[l+1] if l<n else 0.
            new[l]=(up+down)/(b+1+(1+e)*l)
        old=new
        if n in (10,30,100,300,nmax):
            print('  k=',n,'Q^k p_k=',sum(new),'ratio=',sum(new)/C)


if __name__=='__main__':
    for k in (100,1000,10000):
        baseline,_=leaf(k,0)
        for rho in (0,1,4,16):
            e=mp.mpf(rho)/(k*k)
            logp,ratio=leaf(k,e)
            print('leaf k=',k,'e*k^2=',rho,'exact/approx=',mp.nstr(ratio,10),'p_e/p_0=',mp.nstr(mp.exp(logp-baseline),10),'target=',mp.nstr(mp.exp(mp.mpf(rho)/2),10))
    for e in (mp.mpf('.1'),mp.mpf('.5'),mp.mpf('.8')):
        _,ratio=leaf(1000,e)
        print('leaf fixed e=',e,'k=1000 exact/approx=',mp.nstr(ratio,10))
    for e in (0.,.01,.05,.1,.2): ordinary(e,500)
