#!/usr/bin/env python3
"""Exact local-count routine and numerical illustration of the clipped law.

Only the finite cross-checks are assertions. The limiting integrals are
illustrations (midpoint quadrature), not a proof of convergence.
"""
from collections import Counter
from itertools import combinations
from math import gcd, comb, isqrt, pi


def divisors(n):
    out=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            out.append(d)
            if d*d!=n: out.append(n//d)
    return sorted(out)


def exact_count(h,q,t):
    t=abs(t)
    out=0
    if t==0:
        for v in range(2,min(h,q-1)+1):
            ph=sum(gcd(u,v)==1 for u in range(1,v))
            out+=ph*sum(q-d*v for d in range(1,(q-1)//v+1))
        return out
    if t>h*(q-1): return 0
    for d in divisors(t):
        T=t//d
        for v in range(max(2,(T+h-1)//h),(q-1)//d+1):
            B=h*v-T
            for u in range(1,v):
                if gcd(u,v)!=1: continue
                L=-min(h,B//u)
                U=min(h,B//(v-u))
                y0=(T*pow(u,-1,v))%v
                if y0+v*((L-y0+v-1)//v)<=U:
                    out+=q-d*v
    return out


def direct_profile(h,q):
    # Independent Minkowski sum, not lattice-fiber enumeration.
    out=Counter()
    for A in combinations(range(1,q+1),3):
        sums={0}
        for _ in range(h):
            sums={s+a for s in sums for a in A}
        ds={a-b for a in sums for b in sums}
        ds.discard(0)
        if len(sums)<comb(h+2,2): ds.add(0)
        out.update(ds)
    return out


def limit_midpoint(h,q,t,mesh=240):
    # For illustration: numpy is optional, only needed for --quadrature.
    import numpy as np
    c=h/q
    tau=abs(t)/(h*q)
    ds=divisors(abs(t))
    R=(np.arange(mesh)+0.5)/mesh
    p=(np.arange(mesh)+0.5)/mesh
    X=R[:,None]*p[None,:]
    Y=R[:,None]*(1-p[None,:])
    s=np.maximum(R[:,None]-tau,0)
    rho=(np.minimum(1,s/X)+np.minimum(1,s/Y))/R[:,None]
    weights=6*R[:,None]*(1-R[:,None])
    return 6/pi**2*sum(float(np.mean(weights*np.minimum(1,c*d*rho)))/d**2 for d in ds)


def main():
    checks=0
    for q in range(3,19):
        for h in range(1,8):
            direct=direct_profile(h,q)
            for t in range(0,h*(q-1)+2):
                assert exact_count(h,q,t)==direct[t],(h,q,t,exact_count(h,q,t),direct[t])
                checks+=1
    print(f'PASS {checks} exact local counts against independent Minkowski profiles')
    import sys
    if '--quadrature' in sys.argv:
        print('Numerical illustrations, not finite error certificates:')
        for q in (100,200,400,800):
            h=q//3
            for t in (1,60,round(h*q*0.35),round(h*q*0.9)):
                x=exact_count(h,q,t)/comb(q,3)
                y=limit_midpoint(h,q,t)
                print(f'q={q:4d}, h={h:3d}, t={t:7d}: exact={x:.8f}, integral={y:.8f}, diff={x-y:+.8f}')

if __name__=='__main__': main()
