#!/usr/bin/env python3
"""Clipped-law FFT diagnostics for initial-boundary scaling; not proof.
The true mean is propagated using the clipped minimum mean as a lower proxy.
With exact arithmetic the clipped law is exact below the cap.
"""
import math
import argparse
import numpy as np
from scipy.fft import rfft, irfft, next_fast_len


def law(d, p, n, L, initial):
    a = np.zeros(L+1)
    for x, prob in initial:
        a[min(x,L)] += prob
    mean = sum(x*prob for x,prob in initial)
    length = next_fast_len(d*(L-1)+1, real=True)
    worst = 0.
    for _ in range(n):
        t = np.cumsum(a[::-1])[::-1]**d
        mean = d*p*mean + (1-p)*float(t[1:].sum())
        z = irfft(rfft(a[:L], length)**d, length)[:L]
        worst = max(worst, float(max(0.,-z.min())))
        np.maximum(z,0,out=z)
        b = p*z + (1-p)*(t[:L]-t[1:])
        tail = 1-float(b.sum())
        worst=max(worst,max(0.,-tail))
        a[:L] = b
        a[L]=max(0.,tail)
        a/=a.sum()
    return a,mean,worst


def iexp(theta):
    return math.expm1(theta)/theta if theta else 1.


def riccati(d,mu,theta,s):
    gamma=(1-1/d)*mu
    b=(d-1)/2
    D=math.sqrt(theta*theta+4*b*gamma*s)
    t=math.tanh(D/2)
    return 2*gamma*s*t/(D-theta*t)


def run(depths,ds,thetas):
    cases = [('Bernoulli', [(0,.7),(1,.3)], 0),
             ('zero+two masses', [(0,.4),(2,.3),(7,.3)],0),
             ('bottom 2', [(2,.4),(5,.6)],2)]
    print('Numerical FFT diagnostics only; critical constants are finite-depth lower proxies.')
    for d in ds:
        ref,_,err=law(d,1/d,384,32768,[(1,1.)])
        mu=float(np.sum(np.cumsum(ref[:0:-1])**d))
        print(f'd={d}, unit min mean proxy={mu:.8f}, roundoff={err:.2g}',flush=True)
        b=(d-1)/2
        for name,initial,a0 in cases:
            if not a0:
                _,M,err=law(d,1/d,512,32768,initial)
                print(f' {name}: critical mean proxy M={M:.9f}, roundoff={err:.2g}',flush=True)
            for theta in thetas:
                for n in depths:
                    p=(1+theta/n)/d
                    scale=n*n if a0 else n
                    L=10*scale if a0 else max(4096,100*scale)
                    x,mean,err=law(d,p,n,L,initial)
                    grid=np.arange(L+1)/scale
                    if a0:
                        predmean=a0*(1-1/d)*mu*iexp(theta)
                        predictions=[riccati(d,mu,theta,a0*s) for s in (.25,1.,4.)]
                        extras=f'mean/N={mean/n:.6f}/{predmean:.6f}'
                    else:
                        predmean=math.exp(theta)*M
                        predictions=[s*M*math.exp(theta)/(1+b*s*M*iexp(theta)) for s in (.25,1.,4.)]
                        extras=f'N*P(positive)={n*(1-x[0]):.6f}/{math.exp(theta)/(b*iexp(theta)):.6f}, mean={mean:.6f}/{predmean:.6f}'
                    vals=[]
                    for s,pred in zip((.25,1.,4.),predictions):
                        val=n*float(np.dot(x,-np.expm1(-s*grid)))
                        gap=n*float(x[-1])*math.exp(-s*L/scale)
                        vals.append(f'{s:g}:{val:.6f}/{pred:.6f}(+{gap:.1g})')
                    print(f' {name:16s} theta={theta:+g} N={n:3} {extras} | '+ ' '.join(vals)+f' | err={err:.1e}',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--depths',nargs='+',type=int,default=[16,32,64,128])
    ap.add_argument('--ds',nargs='+',type=int,default=[3,4])
    ap.add_argument('--thetas',nargs='+',type=float,default=[-2,0,2])
    a=ap.parse_args()
    run(a.depths,a.ds,a.thetas)
