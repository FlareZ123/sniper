#!/usr/bin/env python3
"""Finite-depth diagnostics for log-quantile laws (not a proof).
Continuous F(x)=exp(1-x**(-1/beta)) for 0<x<=1 is rounded both ways.
Use FFT clipped integer-grid law; unscaled mean uses clipped minimum proxy.
"""
import argparse
import math
import numpy as np
from scipy.integrate import solve_ivp, quad
from check_boundary29 import law, iexp


def rounded(beta,m,up):
    g=np.arange(m+1)/m
    c=np.zeros(m+1)
    c[1:]=np.exp(1-g[1:]**(-1/beta))
    probs=np.diff(c)
    return [(i+int(up),float(prob)) for i,prob in enumerate(probs) if prob>0]


def pred(d,mu,beta,theta,s):
    b=(d-1)/2; gamma=(1-1/d)*mu
    if beta==1:
        return gamma*s*math.exp(theta)/(1+b*gamma*s*iexp(theta))
    power=1/(1-beta)
    def rhs(u,w):
        return [power*u**(power-1)*(theta*w[0]-b*w[0]**2)+power*gamma*s]
    return solve_ivp(rhs,(0,1),[0.],rtol=1e-10,atol=1e-12).y[0,-1]


def run(depths,betas,thetas,d,gridfactor,capfactor):
    ref,_,err=law(d,1/d,384,32768,[(1,1.)])
    mu=float(np.sum(np.cumsum(ref[:0:-1])**d))
    gamma=(1-1/d)*mu; g=math.log(d-1)
    print(f'd={d}, mu proxy={mu:.9f}, FFT roundoff={err:.2g}')
    for beta in betas:
        for theta in thetas:
            for n in depths:
                ell=(1+g*n)**(-beta)
                S=sum((1+g*j)**(-beta) for j in range(1,n+1))
                scale=n*n*ell if beta<1 else n*S
                m=math.ceil(gridfactor/ell)
                L=math.ceil(capfactor*scale*m)
                p=(1+theta/n)/d
                grid=np.arange(L+1)/(m*scale)
                vals=[]
                meanpred=gamma*quad(lambda t: math.exp(theta*(1-t))*t**(-beta),0,1)[0] if beta<1 else gamma*math.exp(theta)
                for up in (False,True):
                    x,mean,err=law(d,p,n,L,rounded(beta,m,up))
                    md=mean/(m*(n*ell if beta<1 else S))
                    obs=[n*float(np.dot(x,-np.expm1(-s*grid))) for s in (.25,1.,4.)]
                    gaps=[n*x[-1]*math.exp(-s*L/(m*scale)) for s in (.25,1.,4.)]
                    vals.append((md,obs,gaps,err))
                predvals=[pred(d,mu,beta,theta,s) for s in (.25,1.,4.)]
                print(f'beta={beta:g}, theta={theta:+g}, N={n}, ell={ell:.5g}, grid={m}, cap={L}, mean {vals[0][0]:.5f}..{vals[1][0]:.5f} vs {meanpred:.5f}; '+', '.join(f's={s:g}: {vals[0][1][i]:.5f}..{vals[1][1][i]+vals[1][2][i]:.5f} vs {predvals[i]:.5f}' for i,s in enumerate((.25,1.,4.)))+f'; roundoff={max(vals[0][3],vals[1][3]):.1g}',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--depths',nargs='+',type=int,default=[16,32])
    ap.add_argument('--betas',nargs='+',type=float,default=[.5,1.])
    ap.add_argument('--thetas',nargs='+',type=float,default=[0.,2.])
    ap.add_argument('--d',type=int,default=3)
    ap.add_argument('--gridfactor',type=float,default=8)
    ap.add_argument('--capfactor',type=float,default=6)
    a=ap.parse_args()
    run(a.depths,a.betas,a.thetas,a.d,a.gridfactor,a.capfactor)
