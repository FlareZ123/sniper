#!/usr/bin/env python3
"""Exact order-eight derivative, stronger exclusion, and unbounded cut signs."""
from pf_edge_fast_agent60 import *
from pf_root_midpoint_agent60 import interval
from fractions import Fraction as R

def boundary_qc(p,C,with_shift=False):
    n=p.deg(0);C=R(C);b,d=C.numerator,C.denominator
    Q=d*a*a+b*(a+2)+(d*a*a*q if with_shift else 0)
    powers=[P.c(1)]
    for i in range(n):powers.append(powers[-1]*Q)
    out=defaultdict(int)
    for (i,j,k),c in p.items():
        for (u,_,w),z in powers[i].items():out[(u,j,w+k+2*(n-i))]+=c*z*d**(n-i)
    return P({k:c for k,c in out.items() if c})

def strict_interval(p,lo,hi,ny=0):
    n=p.deg(2);x=interval(p,2,lo,hi)
    return positive(x) and all(x.get((0,i,j),0)>0 for i in (0,ny) for j in (0,n))

def cuts(C,K,last=False,hi=R(15,4)):
    y=v;E=a+1;K=R(K);b,d=K.numerator,K.denominator
    c=(d-b)+b*q;u=q*c-d;vv=q*q*c-d;U=d*q*q-c;V=d*q**3-c
    DL=a*a*u*vv+d*d*(1-y)*(E+q*y)
    NL=b*(q-1)*q*DL+d*d*(q-y)*(E+y)*vv
    DR=a*a*q*q*U*V+(0 if last else d*d*(q**4-y)*(E*q**3+y))
    NR=(d-b)*(q-1)*DR+d*d*(q**3-y)*(E*q*q+y)*V
    B=(q*q-y)*(E*q+y)
    F=a*a*q*NL*NR-d*d*B*DL*DR
    DR1=a*a*U*V+d*d*(q**3-1)*(E*q*q+1)
    NR1=(d-b)*(q-1)*DR1+d*d*(q*q-1)*(E*q+1)*V
    F1=a*a*b*NR1-d*d*(E+1)*DR1
    for name,p in ([('last',F)] if last else [('cut1',F1),('cut2+',F)]):
        ny=p.deg(1)
        if ny:p=interval(p,1,0,1)
        assert strict_interval(boundary_qc(p,C,True),1,hi,ny),(name,'boundary')
        x=shift(shift(p,0,2),2,hi)
        assert positive(x) and x.get((0,ny,0),0)>0,(name,'large')
        print(name,'PASS')

def main():
    Q=[(R(2),R(81,32)),(R(11,4),R(63,32)),(R(7,2),R(13,8)),(R(9,2),R(43,32)),(R(11,2),R(37,32)),(R(13,2),R(1))]
    assert positive(shift(shift(H(8).coef(2,8),0,2),1,1))
    D=derivs(8)
    for q0,a0 in Q:
        assert all(positive(shift(shift(p,0,q0),2,a0)) for p in D)
    prev=vbase(H(7))
    for (_,a0),(q1,_) in zip(Q,Q[1:]):
        assert positive(-eval_const(eval_const(prev,0,q1),2,a0))
    print('PF8 derivative cover PASS')
    C=R(12,5);hi=R(15,4)
    assert strict_interval(boundary_qc(-vbase(H(8)),C),1,hi)
    print('PF8 stronger exclusion PASS')
    cuts(C,R(7,20),False,hi)
    cuts(C,R(1,5),True,hi)
    print('PASS all angular cut and derivative signs')
if __name__=='__main__':main()
