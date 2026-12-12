#!/usr/bin/env python3
"""Finite-depth numerical diagnostic for the d-ary min-plus window.
Clipping at L exactly preserves all probabilities below L in exact arithmetic;
FFT roundoff and truncation of Laplace integrals are explicitly diagnostic.
No simulation and no inference of an infinite theorem from these data.
"""
import argparse
import math
import numpy as np
from scipy.fft import rfft, irfft, next_fast_len


def clipped_law(d, p, depth, L):
    a = np.zeros(L+1)
    a[1] = 1.0
    length = next_fast_len(d*(L-1)+1, real=True)
    worst = 0.0
    for _ in range(depth):
        # Sum branch: mass at L cannot contribute to a sum < L.
        z = irfft(rfft(a[:L], length)**d, length)[:L]
        worst = max(worst, float(max(0.0, -z.min())))
        np.maximum(z, 0, out=z)
        # Min branch: P(min=k)=P(X>=k)^d-P(X>=k+1)^d.
        t = np.cumsum(a[::-1])[::-1]**d
        b = p*z + (1-p)*(t[:L]-t[1:])
        b[0] = 0
        tail = 1-float(b.sum())
        worst = max(worst, max(0.0,-tail))
        a[:L] = b
        a[L] = max(0.0,tail)
        a /= a.sum()
    return a, worst


def limit_laplace(d, mu, theta, s):
    b = (d-1)/2
    c = (d-1)*mu/d
    D = math.sqrt(theta*theta+4*b*c*s)
    t = math.tanh(D/2)
    return 2*c*s*t/(D-theta*t)


def run(depths, ds, thetas, capfactor, reference_depth, refcap):
    print('Numerical diagnostic only. np/scipy FFT; clipped variables, no Monte Carlo.')
    for d in ds:
        ref, err = clipped_law(d, 1/d, reference_depth, refcap)
        mu = float(np.sum(np.cumsum(ref[:0:-1])**d))
        print(f'd={d} critical minimum mean (lower proxy, depth={reference_depth}, cap={refcap}): {mu:.10f}, roundoff={err:.2e}')
        for theta in thetas:
            for n in depths:
                L = int(capfactor*n*n)
                p = (1+theta/n)/d
                a, err = clipped_law(d,p,n,L)
                x = np.arange(L+1, dtype=float)/(n*n)
                vals=[]
                for s in (0.25,1.0,4.0):
                    # For true (unclipped) transforms the correction is in
                    # [0, n P(X>=L) exp(-s L/n^2)], up to roundoff.
                    val = n*float(np.dot(a,-np.expm1(-s*x)))
                    pred = limit_laplace(d,mu,theta,s)
                    upper_gap = n*float(a[-1])*math.exp(-s*capfactor)
                    vals.append(f'{s:g}:{val:.6f}/{pred:.6f}(+{upper_gap:.2g})')
                mean_min = float(np.sum(np.cumsum(a[:0:-1])**d))
                print(f' theta={theta:+g} n={n:3} min={mean_min:.7f} | '+' '.join(vals)+f' | roundoff={err:.1e}',flush=True)

if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--depths',nargs='+',type=int,default=[16,32,64,128])
    ap.add_argument('--ds',nargs='+',type=int,default=[3,4])
    ap.add_argument('--thetas',nargs='+',type=float,default=[-2,0,2])
    ap.add_argument('--capfactor',type=float,default=10)
    ap.add_argument('--refdepth',type=int,default=384)
    ap.add_argument('--refcap',type=int,default=32768)
    a=ap.parse_args()
    run(a.depths,a.ds,a.thetas,a.capfactor,a.refdepth,a.refcap)
