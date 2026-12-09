#!/usr/bin/env python3
"""Numerical finite-grid diagnostics only; not a continuum proof.
For the fair tent, step caps on dyadic cells have exact transfer geometry.
Normalize the envelope each iteration to avoid underflow for flat caps.
"""
import argparse
import math
import numpy as np


def run(grid_power, nmax, minima, kind, alpha=1.0, b=1.0):
    N = 1 << grid_power
    x = (np.arange(N) + 0.5) / N
    d = np.min([np.abs(x-z) for z in minima], axis=0)
    # A finite midpoint grid never includes the rational test minima below.
    assert np.min(d) > 0
    if kind == 'flat':
        logcap = -b / d**alpha
    elif kind == 'powerlog':
        # alpha=1, phi(x)=x log(e/x), regularly varying with index 1.
        logcap = np.log(d) + np.log(1-np.log(d))
    elif kind == 'slow':
        logcap = -np.log(1-np.log(d))
    else:
        raise ValueError(kind)
    L = np.arange(N)//2
    R = N-1-L
    c = float(logcap.max())
    e = np.exp(logcap-c)
    avg = float(e.mean())
    logm = c+math.log(avg)
    e /= avg
    record = []
    times = {nmax//16, nmax//4, nmax}
    for n in range(1, nmax+1):
        raw = (e[L]+e[R])/2
        cap = np.exp(np.minimum(logcap-logm, math.log(float(raw.max()))))
        new = np.minimum(raw,cap)
        avg = float(new.mean())
        logm += math.log(avg)
        e = new/avg
        if n in times:
            if kind=='flat':
                s=-logm
                r=(b/s)**(1/alpha)
                scaled=s/n**(alpha/(alpha+1))
            elif kind=='powerlog':
                r=math.nan
                scaled=math.exp(logm)*n/(1+math.log(n))
            else:
                r=math.nan
                scaled=math.exp(logm)*(1+math.log(n))
            # Loss ratio is for the preceding time step, but relative time
            # differences vanish in the analytic theorem.
            kappa=(-math.log(avg))/r if kind=='flat' else math.nan
            record.append((n,scaled,kappa,float(e.max()),float(np.abs(np.diff(e)).sum())))
    return record


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--power',type=int,default=13)
    ap.add_argument('--height',type=int,default=8192)
    args=ap.parse_args()
    tests=[('flat endpoint 0', [0], 'flat', 1., .5),
           ('flat endpoint 1', [1], 'flat', 1., 1.),
           ('flat interior fixed 2/3', [2/3], 'flat', 1., 1.),
           ('flat nonreturn 1/3', [1/3], 'flat', 1., 2.),
           ('flat critical/endpoints', [0,.5,1], 'flat', 1., 2.),
           ('flat endpoint 0 alpha=2', [0], 'flat', 2., .5),
           ('powerlog endpoint 0', [0], 'powerlog',1.,6.),
           ('slow endpoint 0', [0], 'slow',1.,1.)]
    for name,Z,kind,alpha,pred in tests:
        limit=(pred*(1+1/alpha))**(alpha/(alpha+1)) if kind=='flat' else pred
        print(f'{name}: predicted scaled mass/log-mass {limit:.8f}',flush=True)
        for n,scale,kappa,sup,var in run(args.power,args.height,Z,kind,alpha):
            print(f'  n={n:6d} scaled={scale:.8f} local_kappa={kappa:.8f} '
                  f'sup/m={sup:.5f} var/m={var:.5f}',flush=True)


if __name__=='__main__':
    main()
