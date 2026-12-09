#!/usr/bin/env python3
"""Exact tests of the rank-shift ratio inequalities for X+Y."""
from math import comb
from fractions import Fraction
from random import Random
import importlib.util
from pathlib import Path

here=Path(__file__).resolve().parent
source=here/'bernstein-certificate-agent5.py'
spec=importlib.util.spec_from_file_location('cert',source)
cert=importlib.util.module_from_spec(spec); spec.loader.exec_module(cert)

def check(pred,x):
    n=len(pred); N,L,R,_=cert.counts(pred,x)
    for j in range(1,n):
        if not (N[j-1] and N[j]): continue
        h=n+1-j
        assert L[j] <= (j+1)*L[j-1]
        assert R[j] <= j*R[j-1]
        assert R[j-1] <= h*R[j]
        assert L[j-1] <= (h-1)*L[j]
        q=comb(n-1,j-1)*(Fraction(L[j-1],j)+Fraction(R[j-1],h))
        r=comb(n-1,j)*(Fraction(L[j],j+1)+Fraction(R[j],h-1))
        assert r<=h*q and q<=(j+1)*r

def main():
    count=0
    for n in range(1,7):
        for p in cert.all_natural(n):
            for x in range(n): check(p,x); count+=1
    rng=Random(520261130)
    for n in range(7,15):
        for _ in range(25):
            p=cert.random_natural(n,rng); check(p,rng.randrange(n)); count+=1
    print('PASS rank-shift gap-count and Bernstein-ratio inequalities:',count,'vertex cases')
if __name__=='__main__': main()
