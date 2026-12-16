#!/usr/bin/env python3
"""Exact all-rank root midpoint signs on (q-1)a^2 >= 2(a+2)."""
from pf_edge_fast_agent60 import *
from fractions import Fraction as R
from math import lcm

def interval(p,index,lo,hi):
    """x=(lo+hi*t)/(1+t), multiply by (d*(1+t))^degree."""
    lo=R(lo);hi=R(hi);d=lcm(lo.denominator,hi.denominator);b=int(lo*d);c=int(hi*d)
    n=p.deg(index); powers=[]
    for i in range(n+1):
        left=[comb(i,j)*b**(i-j)*c**j for j in range(i+1)]
        right=[comb(n-i,j)*d**(n-i) for j in range(n-i+1)]
        arr=[0]*(n+1)
        for j,s in enumerate(left):
            for k,t in enumerate(right):arr[j+k]+=s*t
        powers.append(arr)
    out=defaultdict(int)
    for k,c0 in p.items():
        i=k[index];k=list(k)
        for j,f in enumerate(powers[i]):
            if f:k[index]=j;out[tuple(k)]+=c0*f
    return P({k:c for k,c in out.items() if c})

def boundary_q(p,with_shift=False):
    """q=1+2(a+2)/a^2 [+ x]; clear a^(2degq)."""
    n=p.deg(0); Q=a*a+2*a+4+(a*a*q if with_shift else 0)
    powers=[P.c(1)]
    for i in range(n):powers.append(powers[-1]*Q)
    out=defaultdict(int)
    for (i,j,k),c in p.items():
        for (u,_,w),z in powers[i].items():out[(u,j,w+k+2*(n-i))]+=c*z
    return P({k:c for k,c in out.items() if c})

def main():
    # PF7 exclusion on q=1+2(a+2)/a^2, 1<=a<=13/4.
    neg=boundary_q(-vbase(H(7)))
    assert tuple(neg.deg(i) for i in range(3))==(0,7,121)
    x=interval(neg,2,1,R(13,4))
    assert positive(x) and x.get((0,0,neg.deg(2)),0)>0
    print('PF7 boundary PASS',len(x))
    # Positive pivot bounds at ordinary midpoint cuts.
    y=v; E=a+1
    u=q*q+q-2;vv=q**3+q*q-2;U=2*q*q-q-1;V=2*q**3-q-1
    DL=a*a*u*vv+4*(1-y)*(E+q*y)
    NL=q*(q-1)*DL+4*(q-y)*(E+y)*vv
    DR=a*a*q*q*U*V+4*(q**4-y)*(E*q**3+y)
    NR=(q-1)*DR+4*(q**3-y)*(E*q*q+y)*V
    B=(q*q-y)*(E*q+y)
    F=a*a*q*NL*NR-4*B*DL*DR
    DR1=a*a*U*V+4*(q**3-1)*(E*q*q+1)
    NR1=(q-1)*DR1+4*(q*q-1)*(E*q+1)*V
    F1=a*a*NR1-4*(E+1)*DR1
    for name,p in [('cut1',F1),('cut2+',F)]:
        ny=p.deg(1)
        if ny:p=interval(p,1,0,1)
        b=boundary_q(p,True); nz=b.deg(2)
        x=interval(b,2,1,R(13,4))
        assert positive(x)
        # Homogenized upper endpoints, including joint corners.
        assert all(x.get((0,i,j),0)>0 for i in (0,ny) for j in (0,nz))
        print(name,'boundary PASS',len(x))
        x=shift(shift(p,0,2),2,R(13,4))
        assert positive(x) and x.get((0,ny,0),0)>0
        print(name,'large a PASS',len(x))
    print('PASS root midpoint certificate')
if __name__=='__main__':main()
