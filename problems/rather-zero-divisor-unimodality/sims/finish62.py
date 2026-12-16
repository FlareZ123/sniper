#!/usr/bin/env python3
"""Exhaustive integer coefficient check of the residual moduli."""
import json,sys
from collections import Counter
from zdpoly62 import sieve,poly_t,coeffs,alpha_formula,max_count_formula
from exact_cert62 import params

def run(path):
    bad=json.load(open(path));assert len(bad)==159
    primes=[2,3,5,7,11,13,17,19,23,29]
    small=[(p*p*q,p,q) for p in primes for q in primes if q<p]
    upper=max([n for n,_,_ in bad]+[n for n,p,q in small])
    phi,spf=sieve(upper)
    checked=Counter();modes=Counter();totalcoeff=0;lc_fail=[]
    for n,fac,why in bad+[(n,[(q,1),(p,2)],'p2q') for n,p,q in small]:
        N,E2,D,s,c,Q,indep,cl,top=params(n,fac)
        poly,states=poly_t(n,phi,spf);a=coeffs(poly)
        assert len(a)==D+1 and a[-1]==top and a[0]==1 and a[1]==N and min(a)>0,(n,'structure')
        assert D==alpha_formula(n,phi,spf) and top==max_count_formula(n,phi,spf)
        falling=False
        for x,y in zip(a,a[1:]):
            if x>y:falling=True
            assert not (falling and y>x),(n,'nonunimodal')
        if any(a[k]*a[k]<a[k-1]*a[k+1] for k in range(1,D)):lc_fail.append(n)
        mode=next((k for k,(x,y) in enumerate(zip(a,a[1:])) if x>y),D)
        modes[2*mode-D]+=1;checked['p2q' if why=='p2q' else 'general']+=1
        totalcoeff+=len(a)
    print('Exact full polynomial checks',dict(checked),'max modulus',upper,'total coefficients',totalcoeff,'mode offsets',dict(modes),'LC failures',lc_fail)
    assert checked=={'general':159,'p2q':45} and upper==19343 and totalcoeff==73125
    assert not lc_fail
if __name__=='__main__':run(sys.argv[1])
