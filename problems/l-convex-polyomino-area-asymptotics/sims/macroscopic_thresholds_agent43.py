#!/usr/bin/env python3
"""Exact nested-row transfer counts and macroscopic saddle diagnostic."""
import argparse
import math
from scipy.integrate import quad
from scipy.optimize import brentq


def counts(n, r, c):
    """Return exact event counts by width, R>=r, C>=c, at area n."""
    ans = {}
    if r*c > n:
        return ans
    k = n-r*c+1
    B = [1]+[0]*(k-1)
    S = [0]*k
    for w in range(c, n//r+1):
        d = n-r*w
        ans[w] = sum(B[j] for j in range(d, -1, -w))
        if w == n//r:
            break
        k = d-r+1
        B = B[:k]
        S = S[:k]
        G = B.copy()
        for j in range(w,k):
            G[j] += G[j-w]
        for j in range(w,k):
            G[j] += G[j-w]
        A = [x-y for x,y in zip(G,B)]
        B = [x+y+2*z for x,y,z in zip(B,S,A)]
        S = [y+z for y,z in zip(S,A)]
    return ans


def sfun(x):
    z=math.exp(-x)
    return math.sqrt(z*(2-z))


def g(x):
    # g=log(1+s)-2 log(1-z) avoids loss near zero
    return math.log1p(sfun(x))-2*math.log(-math.expm1(-x))


def gp(x):
    z=math.exp(-x); s=sfun(x)
    return -z*(1+s)/(s*(-math.expm1(-x)))


def gpp(x):
    z=math.exp(-x); s=sfun(x); u=-math.expm1(-x)
    return -gp(x)*(1/u-z*u/(s*s*(1+s)))


def saddle(a,b):
    assert a>0 and b>0 and a*b<1
    hi=1.
    while g(hi*a)>hi*b:
        hi*=2
    lc=brentq(lambda x:g(x*a)-x*b,hi*1e-8,hi,xtol=1e-13)
    def width(lam):return g(lam*a)/lam
    def deriv(lam):
        w=width(lam)
        return 1-a*w+quad(lambda x:x*gp(lam*x),b,w,epsabs=1e-10)[0]
    lo=lc/2
    while deriv(lo)>0:
        lo/=2
    lam=brentq(deriv,lo,lc,xtol=1e-13)
    w=width(lam); h=g(lam*b)/lam
    rate=lam*(1-a*w)+quad(lambda x:g(lam*x),b,w)[0]
    A=-lam*gp(lam*w)
    B=quad(lambda x:x*x*gpp(lam*x),b,w)[0]
    C=-a+w*gp(lam*w)
    D=-quad(lambda x:x*gpp(lam*x),b,w)[0]
    E=-gp(lam*w)
    J=quad(lambda x:gpp(lam*x),b,w)[0]
    P=A+C*C/B
    cov=(E-C*D/B)/P
    varw=1/P
    varh=J-D*D/B+(E-C*D/B)**2/P
    sb=sfun(lam*b); sw=sfun(lam*w)
    amp=.5*math.sqrt((1+sw)*sb/((1-sb)*sw))
    pref=amp/math.sqrt(A*B+C*C)
    return dict(lam=lam,w=w,h=h,rate=rate,pref=pref,varw=varw,varh=varh,cov=cov)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--a',type=float,default=.4);ap.add_argument('--b',type=float,default=.6);ap.add_argument('--N',type=int,nargs='+',default=[10,20,40,80,160]);args=ap.parse_args()
    known=[1,2,6,15,35,76,156,310,590,1098]
    assert [sum(counts(n,1,1).values()) for n in range(1,11)]==known
    print('initial exact counts PASS')
    for N in args.N:
        n=N*N;r=max(1,round(args.a*N));c=max(1,round(args.b*N))
        p=saddle(r/N,c/N);q=saddle(c/N,r/N)
        for name in ('rate','pref','lam','cov'):
            assert abs(p[name]-q[name])<1e-8, (name,p[name],q[name])
        assert abs(p['w']-q['h'])<1e-8
        assert abs(p['varw']-q['varh'])<1e-8
        cc=counts(n,r,c);total=sum(cc.values());other=sum(counts(n,c,r).values());assert total==other
        mean=sum(w*x for w,x in cc.items())/total
        var=sum((w-mean)**2*x/total for w,x in cc.items())
        logpred=N*p['rate']-math.log(N)+math.log(p['pref'])
        pr=math.exp(math.log(total)-logpred)
        print(f'N={N} r,c={r},{c} ratio={pr:.9f} mean/N={mean/N:.9f} predicted_w={p["w"]:.9f} var/N={var/N:.9f} predicted_var={p["varw"]:.9f} rate={p["rate"]:.9f} lambda={p["lam"]:.9f}',flush=True)
if __name__=='__main__':main()
