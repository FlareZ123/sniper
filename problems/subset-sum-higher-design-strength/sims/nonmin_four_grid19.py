#!/usr/bin/env python3
# Certified outward-rounded grid for nonminimal norm displacements.
# Depends on interval_affine19.py.
from interval_four19 import *
import csv

def exp_upper(x):
    return x.exp().next_plus()

def boxes(o, VHI, RHI):
    v0=400000001
    while v0<=VHI:
        v1=min(VHI,(11*v0+9)//10)
        # The prior v <= 4 R^2 + 6 R + 4 ensures this lower bound.
        rlo=max(10000,(math.isqrt(max(0,v0-2))-1)//2-1)
        M0=5
        MH=v1 if o=='upper' else 16*v1**3
        while M0<=MH:
            M1=min(MH,2*M0-1)
            L0=(1+I(M0)*(v0-1)/4).ln().l
            L0=max(L0,I(v0).ln().l)
            L1=(1+I(M1)*(v1-1)/4).ln().u
            cap=RHI
            if rlo>cap:break
            for _ in range(3):
                c=min(cap,ceil(best(v0,L0,L1,rlo,cap)))
                if c>=cap:break
                cap=c
                if cap<rlo:break
            if cap>=rlo and 4*cap*cap+(6*cap+4 if o=='comp' else 0)>=v0:
                x=(2*I(cap)/I(v0-1).sqrt()).u
                ex=exp_upper(x)
                # cosh(x) < (exp(x)+1)/2; sharpen using exp(-x) upper.
                ch=(I(ex)+I(exp_upper(x.copy_negate())))/2
                # delta/D < 1.001 cosh(x) - 1. Round the cap to multiples of 1/1000.
                delta_milli=ceil((1001*ch-1000).u)
                # Nonminimal: M/D < 4 + delta/D.
                J=4000+delta_milli
                if o=='upper':
                    # D<=sqrt(v1), so M<=D*J/1000.
                    Mmax=(math.isqrt(v1)*J)//1000
                else:
                    # D^2 < M, so sqrt(M) < J/1000.
                    Mmax=J*J//1000000
                if M0<=Mmax:
                    yield (o,v0,v1,M0,min(M1,Mmax),cap,delta_milli)
            M0=M1+1
        v0=v1+1

if __name__=='__main__':
    for o,V,R in [('upper',2960100072,102965),('comp',6979761153,203964)]:
        data=list(boxes(o,V,R))
        print(o,'boxes',len(data),'Mmax',max(z[4] for z in data),'maxdelta/D',max(z[6] for z in data)/1000,'Dmax',math.isqrt(max(z[4] for z in data)) if o=='comp' else math.isqrt(V),flush=True)
        with open('nonmin_four_'+o+'19.csv','w') as f:csv.writer(f).writerows(data)
