#!/usr/bin/env python3
"""Floating diagnostics for fixed-defect Laguerre-phase sign construction.
The companion proof is analytic; numerical tests are not proof premises.
"""
from math import pi, sqrt, atan2
from functools import lru_cache
import numpy as np
from scipy.special import eval_jacobi, eval_genlaguerre, roots_genlaguerre, comb
from scipy.optimize import brentq
from dyck_edges_defect69 import vs

@lru_cache(None)
def coeff_data(a,c,n,delta):
    r=np.arange(1,n+1,dtype=float)
    terms=[]
    for e in range(1,delta+1):
        for k in range(1,e+1):
            M=a*r-e-k;N=c*r+e;ok=M>0
            d=np.minimum(M[ok],N[ok]);b=np.abs(M[ok]-N[ok])
            coef=(-1)**(k+1)*comb(a*r[ok]-e-1,k)*comb(e-1,k-1)/d
            terms.append((e,k,ok,d,b,coef))
    return terms

def value(a,c,n,delta,t):
    F=np.zeros((delta+1,n)); F[0]=-vs(a,c,n,t)
    q=t/sqrt(1-t);log=np.log1p(-t)/2
    for e,k,ok,d,b,coef in coeff_data(a,c,n,delta):
        F[e,ok]+=coef*q**k*t*np.exp(b*log)*eval_jacobi(d-1,1,b,1-2*t)
    D=np.zeros((delta+1,n+1));D[0,0]=1
    FR=F*np.arange(1,n+1)
    for i in range(1,n+1):
        for e in range(delta+1):
            D[e,i]=sum(np.dot(FR[h,:i],D[e-h,i-1::-1]) for h in range(e+1))/i
    return D[delta,n]

def phase_fn(a,c,n,e):
    M,N=a*n-2*e,c*n+e
    P=M+N;kappa=abs(M-N)/P;eta=4*M*N/P**2
    roots=roots_genlaguerre(e-1,1)[0]/a if e>1 else np.array([])
    if len(roots):
        gaps=np.diff(np.r_[0,roots,2*roots[-1]])
        radii=.4*np.minimum(gaps[:-1],gaps[1:])
    else:radii=[]
    def phase(t):
        th=np.arcsin(sqrt(max(0,min(1,t/eta))))
        S=P*(th-kappa*np.arctan(kappa*np.tan(th)))
        u=n*t
        idx=int(np.searchsorted(roots,u))
        for i,(r,h) in enumerate(zip(roots,radii)):
            if abs(u-r)<h:
                x=a*u
                L=x/e*eval_genlaguerre(e-1,1,x)
                Lp=a/e*(eval_genlaguerre(e-1,1,x)-x*eval_genlaguerre(e-2,2,x))
                chi=min(1.,2*(1-abs(u-r)/h))
                imag=-chi*c*u**1.5/sqrt(a*c*n)*Lp
                sign=(-1)**i
                return S+i*pi+atan2(sign*imag,sign*L)
        return S+idx*pi
    return phase,eta,min(M,N)+e-2

def check(a,c,n,e):
    phase,eta,deg=phase_fn(a,c,n,e)
    prev=0.;wrong=[];minimum=1e300
    if phase(eta)<(deg+2/3)*pi:return None
    for j in range(1,deg+1):
        t=brentq(lambda t:phase(t)-(j+2/3)*pi,prev,eta,xtol=1e-15,rtol=1e-14)
        D=value(a,c,n,e,t)
        if not np.isfinite(D) or (-1)**j*D<=0:wrong.append((j,t,n*t,D))
        prev=t;minimum=min(minimum,(-1)**j*D)
    return deg,len(wrong),wrong[:3],minimum

if __name__=='__main__':
    import sys
    slopes=[(3,2),(2,3),(5,2),(2,5),(2,1),(1,3),(4,3),(3,4)]
    if len(sys.argv)>1:slopes=[tuple(map(int,sys.argv[1:3]))]
    total=bad=0
    for a,c in slopes:
        for e in (2,3,4):
            for n in (30,60,120):
                ans=check(a,c,n,e)
                print(a,c,n,e,ans,flush=True)
                if ans:total+=ans[0];bad+=ans[1]
    print('TOTAL',total,'bad',bad,flush=True)
