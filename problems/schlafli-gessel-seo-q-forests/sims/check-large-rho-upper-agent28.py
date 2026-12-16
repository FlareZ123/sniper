#!/usr/bin/env python3
"""Exact dyadic witnesses for q=2, rho=2^B, z=rho*2^L."""
from fractions import Fraction as F
from math import isqrt
from time import perf_counter

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def witness(B,L,k):
    f=[F(1)]
    for i in list(range(k))+[2]:
        f=mul(f,[F(1),-F(1,2**i)])
    d=sum(i*a*2**i for i,a in enumerate(f))
    delta=F(1,2**(B+L));eta=-2*d*delta
    f[0]+=eta
    coeff=mul(f,f)
    # Combine at common dyadic denominator.
    D=B+L
    exps=[a.denominator.bit_length()-1+n*D for n,a in enumerate(coeff)]
    E=max(exps);total=0
    for n,a in enumerate(coeff):
        prod=1
        for i in range(1,n+1):
            prod*= (1<<D)+(1<<(B+i))+(1<<(n+1))
        total += a.numerator*prod*(1<<(E-exps[n]))
    return F(total,1<<E), eta**2

def main():
    for B in [100,400,900]:
        k=3*isqrt(B)
        for L in [k,k+5,2*k,max(2*k,B)]:
            st=perf_counter();Q,scale=witness(B,L,k)
            ratio=Q/scale
            print(f'B={B:4d}, L={L:4d}, k={k:3d}, sign={"-" if Q<0 else "+"}, Q/eta^2={float(ratio):+.10g}, sec={perf_counter()-st:.2f}',flush=True)
            assert Q < 0
if __name__=='__main__':main()
