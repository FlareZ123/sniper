#!/usr/bin/env python3
"""Exact finite certificate for Espinosa's corrected Phi(n), 1<=n<=10^6.
Uses the same integer logarithm intervals as ha_large_certificate.py.
Proves most distinct Phi values are exact CA maximizers at some parameter;
for the remaining prefixes, excludes every possible HA competitor by
an exact bounded-defect subset check. Does not construct Phi itself.
"""
from __future__ import annotations
import argparse
from fractions import Fraction
from time import monotonic
from ha_large_certificate import (SCALE, atanh_log_bounds, ceildiv,
                                  log_bounds, primes_to, threshold_bounds)


def gain_bounds(p:int,k:int)->tuple[int,int]:
    # g = log((p^(k+1)-1)/(p^(k+1)-p)). Ratio at most 3/2.
    a=p**(k+1)-1;b=p**(k+1)-p
    return atanh_log_bounds(a-b,a+b)

def increments(N:int):
    """All increments with T<=2N (plus conservative boundary values)."""
    xs=[]
    for p in primes_to(N):
        ell=log_bounds(p)
        k=1
        while True:
            t=threshold_bounds(p,k)
            if t[0]>2*N*SCALE:break
            # Exact integer selection threshold ceil T.
            a=ceildiv(t[0],SCALE);b=ceildiv(t[1],SCALE)
            assert a==b,(p,k,t)
            g=gain_bounds(p,k)
            assert g[0]>0
            s=(SCALE*ell[0]//g[1],ceildiv(SCALE*ell[1],g[0]))
            xs.append((a,p,k,ell,g,s))
            k+=1
    xs.sort()
    return xs

def exclude_at(xs,split:int,n:int,N:int):
    """All selected increments are xs[:split], all others unselected.
    At parameter 1/n use rigorous upper bound D for loss vs exact optimum.
    Any competitor with m<Phi(n) and sigma(m)>=sigma(Phi(n)) has positive
    objective improvement and hence cannot incur a single deficit >D.
    """
    D=0
    signed=[]
    for i,(_,p,k,ell,g,s) in enumerate(xs):
        # Bounds for g-ell/n, scaled by SCALE.
        lo=g[0]-ceildiv(ell[1],n)
        hi=g[1]-ell[0]//n
        if i>=split:
            D+=max(0,hi)
        signed.append((lo,hi))
    # Unlisted increments p>N or T>2N have deficit >1/(8n) for N>=100;
    # see the analytic argument in the accompanying manuscript.
    assert 8*n*D<SCALE,(n,D)
    eligible=[]
    for i,(_,p,k,ell,g,s) in enumerate(xs):
        lo,hi=signed[i]
        if i<split:
            # Removing a selected increment loses at least lo.
            if lo<=D:eligible.append((p,k,-1))
        else:
            # Adding an unselected increment loses at least -hi if positive.
            if -hi<=D:eligible.append((p,k,1))
    assert len(eligible)<=20,(n,eligible)
    # Overapproximate by all subsets, no exponent-prefix assumption needed
    # if every subset is excluded. Both ratios are exact rationals.
    options=[]
    for p,k,sign in eligible:
        m=Fraction(p,1);s=Fraction(p**(k+1)-1,p**k-1)
        if sign==-1:m=1/m;s=1/s
        options.append((m,s))
    pairs=[(Fraction(1),Fraction(1))]
    for m,s in options:pairs += [(a*m,b*s) for a,b in pairs]
    witnesses=[(a,b) for a,b in pairs if a<1 and b>=1]
    assert not witnesses,(n,eligible,witnesses[:3])
    return {'n':n,'eligible':eligible,'subsets':len(pairs),
            'defect_upper_scaled':D}

def certify(N:int=10**6):
    assert N>=100
    start=monotonic();xs=increments(N)
    print('increments',len(xs),'seconds',round(monotonic()-start,2),flush=True)
    # Exact true thresholds S>T-3log p for unlisted T>2N; hence S>N.
    # For p>N, S>=p log p>N. Sentinel is safely below their thresholds.
    suffix=[N*SCALE]*(len(xs)+1)
    for i in range(len(xs)-1,-1,-1):
        suffix[i]=min(suffix[i+1],xs[i][5][0])
    pref=0;i=0;ca=0;groups=0;nonca=[]
    # Before first selected increment Phi=1, trivially HA.
    while i<len(xs) and xs[i][0]<=N:
        t=xs[i][0]
        j=i
        while j<len(xs) and xs[j][0]==t:
            pref=max(pref,xs[j][5][1]);j+=1
        groups+=1
        if pref<=suffix[j]:ca+=1
        else:
            cert=exclude_at(xs,j,t,N)
            cert['through']=min(N,xs[j][0]-1 if j<len(xs) else N)
            nonca.append(cert)
            print('non-CA prefix exact exclusion',cert,flush=True)
        i=j
    out={'N':N,'increments':len(xs),'nontrivial_prefixes':groups,
         'CA_certified_prefixes':ca,'subset_certified_prefixes':len(nonca),
         'max_eligible':max((len(c['eligible']) for c in nonca),default=0),
         'nonCA':nonca}
    print(out,flush=True)
    print('PASS: every integer 1<=n<=N has highly abundant Phi(n)',flush=True)
    return out

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--hi',type=int,default=10**6)
    certify(parser.parse_args().hi)
