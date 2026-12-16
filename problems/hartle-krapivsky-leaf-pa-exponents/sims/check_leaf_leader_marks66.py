#!/usr/bin/env python3
"""Moment diagnostics for the exact killed-chain high-leaf conditional marks.
Python 3 + mpmath; no simulation or approximation is a proof premise.
Condition on exactly L=k, and integrate the exact age density. Rescale
around the limiting saddle (critical) or log-age window (a>1).
"""
import mpmath as mp
mp.mp.dps = 35


def moments(a,k):
    a=mp.mpf(a); b=(1+mp.sqrt(1+4*a*a))/2; h=a-1
    if h==0:
        age0=mp.sqrt(k/b)-1; agesd=k**mp.mpf('.25')/(mp.sqrt(2)*b**mp.mpf('.75'))
        center=k**mp.mpf('1.5')/(3*mp.sqrt(b)); scale=k**mp.mpf('1.25')
        def logweight(t):
            return -b*t-mp.log1p(t)+k*(mp.log(t)-mp.log1p(t))
        def birthmom(t):
            A=1+t; A1=-(t*t/2+t**3/6); A2=A1+2*(t**4/24+t**5/120)
            C=1+1/t; C1=-t/3; C2=-t/3-2*t**3/45
            m=-A1/A+k*(1-C1/C)
            v=-(A2/A-(A1/A)**2)+k*(-C2/C+(C1/C)**2)
            return m,v
    else:
        c=(a+1)/2; d=h/2
        age0=mp.log(k)/h; agesd=1/h
        center=a*k/h; scale=mp.sqrt(k)
        def logweight(t):
            E=mp.exp(-h*t); q=-mp.expm1(-h*t)/(a-E)
            return -b*t+a*mp.log1p(-q)+k*mp.log(q)
        def birthmom(t):
            def logs(x):
                z=mp.exp(x); s=mp.sqrt(c*c-a*z)
                logA=mp.log(mp.cosh(s*t)+c*mp.sinh(s*t)/s)
                logq=x-mp.log(c+s*mp.coth(s*t))
                return -a*logA+k*logq
            return mp.diff(logs,0,1),mp.diff(logs,0,2)
    lw0=logweight(age0)
    lo=-age0/agesd
    # Truncate x>80 as a numerical diagnostic (not a rigorous error bound).
    cuts=[lo]+[mp.mpf(x) for x in (-12,-8,-4,-2,0,2,4,8,12) if x>lo]+[mp.inf]
    def values(x):
        t=age0+agesd*x
        if t<=0 or x>80: return (mp.mpf(0),)*6
        w=mp.exp(logweight(t)-lw0); m,v=birthmom(t)
        z=(m-center)/scale
        return w,w*x,w*x*x,w*z,w*(v/(scale*scale)+z*z),w*x*z
    r=[mp.quad(lambda x: values(x)[i],cuts) for i in range(6)]
    r=[x/r[0] for x in r]
    varx=r[2]-r[1]**2; varz=r[4]-r[3]**2; cov=r[5]-r[1]*r[3]
    print('a=',a,'k=',k,'age_mean=',mp.nstr(r[1],9),'age_var=',mp.nstr(varx,9),'B_mean=',mp.nstr(r[3],9),'B_var=',mp.nstr(varz,9),'cov=',mp.nstr(cov,9),flush=True)
    if h==0:
        print('target age_var=1, B_var=',mp.nstr(1/(10*b**mp.mpf('1.5')),9),'cov=',mp.nstr(1/(3*mp.sqrt(2)*b**mp.mpf('.75')),9),flush=True)
    else:
        print('target B_var=',mp.nstr(a*(a+1)/h**3,9),'cov=0',flush=True)


if __name__=='__main__':
    for a,k in [(1,1000),(1,100000),(1,10000000),(2,1000),(2,100000),(2,10000000),(4,100000)]:
        moments(a,k)
