#!/usr/bin/env python3
"""Numerical diagnostics for the analytic rare-atom rank-two asymptotics.

Uses NumPy/SciPy for log-domain binomial weights. These are exploratory checks,
not certified numerical proofs. The asymptotic argument is independent of them.
"""
import math
import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import gammaln, logsumexp


def real_root():
    def moment(s):
        # x=y^2 removes the integrable x^(-1/2) singularity.
        return quad(lambda y: 2*(s+y*y)*math.exp(-(s+y*y)**2/2),
                    0, np.inf, epsabs=1e-11)[0]
    return brentq(moment,-2,0)


def maxima(n,beta,full=False):
    tau=math.tanh(beta); sig=1/math.cosh(beta); C=math.cosh(beta)
    parity=n%2
    s0=real_root()
    centers=(n*tau+s0*sig*math.sqrt(n), (n+1)*tau-1,
             (n+2)*tau+sig*math.sqrt(n+2)-2)
    def shapes(center):
        if full:
            return np.arange(parity,n+1,2)
        lo=max(parity,2*math.floor((center-45-parity)/2)+parity)
        hi=min(n,2*math.ceil((center+45-parity)/2)+parity)
        return np.arange(lo,hi+1,2)
    out=[]
    # Real connection formula, scaled by b_m d_mm exp(beta*m)/2.
    for field,center in zip(('R','C','H'),centers):
        best=(-math.inf,None)
        for mi in shapes(center):
            m=int(mi)
            if field=='R':
                j=np.arange((n-m)//2+1,dtype=float); l=m+2*j
                k=(n-l)/2; p=(n+l)/2
                log_b=(gammaln(n+1)-gammaln(k+1)-gammaln(p+1)-n*math.log(2))
                log_rel=log_b-log_b[0]
                log_a=(gammaln(j+.5)-gammaln(.5)-gammaln(j+1))
                log_g=(gammaln(m+1+j)-gammaln(m+1)-gammaln(m+1.5+j)+gammaln(m+1.5))
                q=(n-l)/(n+l+2)
                log_d=log_a+log_g
                log_den=logsumexp(log_d+log_rel+np.log1p(-q))
                log_B=log_rel+beta*(l-m)
                vals=(1-q*math.exp(2*beta))+np.exp(-2*beta*l)*(1-q*math.exp(-2*beta))
                log_num,sgn=logsumexp(log_d+log_B,b=vals,return_sign=True)
                if sgn>=0:
                    continue
                score=beta*m-math.log(2)+log_num-log_den
            elif field=='C':
                h=m+1; a=n+1
                val=(h-a*tau)+math.exp(-2*beta*h)*(h+a*tau)
                if val>=0:
                    continue
                score=beta*h+math.log(-C*val/(2*h))
            else:
                h=m+2; a=n+2
                F=h*(h-a*tau)**2+tau*h*h-(1+tau*tau)*h-tau*a*a+2*tau*a
                G=h*(h*h-1)+h*(a*a-1)*tau*tau+tau*((2*a-1)*h*h+a*a-2*a)
                val=F+math.exp(-2*beta*h)*G
                if val>=0:
                    continue
                score=beta*h+math.log(-C*C*val/(2*h*(h*h-1)))
            if score>best[0]:
                best=(score,m)
        out.append(best)
    return out,centers


def main():
    s0=real_root()
    print('s0 =',s0)
    for beta in (math.log(2),.2,1.1):
        tau=math.tanh(beta); sig=1/math.cosh(beta)
        zetas=(s0,0.,1.); powers=(.75,1.,1.5)
        print('beta=',beta)
        for n in (100,400,1600,6400,25600):
            out,centers=maxima(n,beta,full=n<=400)
            residual=[round(v-beta*tau*n-beta*sig*z*math.sqrt(n)+p*math.log(n),6)
                      for (v,m),z,p in zip(out,zetas,powers)]
            offsets=[round(m-center,4) if m is not None else None
                     for (_,m),center in zip(out,centers)]
            print('n',n,'log residuals R/C/H',residual,'shape offsets',offsets)

if __name__=='__main__':
    main()
