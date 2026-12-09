#!/usr/bin/env python3
"""Exact scalar certificate for the fourth strict upper-edge inequality."""
import sympy as s
from math import comb
import edge_ineq100 as base
from edge_ineq100 import L,DIV,n,r
V=[62747055,-594124014,2594813532,-7063854024,13859934135,-21808772708,30005439468,-38266371868,46651697227,-55046290694,62062909468,-64024556156,57333619867,-42886562364,25712367388,-11169424568,7020781989,-15703722810,7697590772,39231732864,-48593552843,-45253414220,102356417284,7172606388,-111591064343,40505547566,61846174484,-43664326780,-13447568199,18563051500,-1393435020,-2961257376,790867000]
L[5]=dict(zip(range(8,-25,-1),V)); DIV[5]=4194304
pairs={j:base.coeff_pair(j) for j in range(1,6)}

def value(j,m):
    if j==0:return comb(2*m,m)//(m+1)
    if m<=j:return 0
    p,q=pairs[j]; z=p.subs(n,m)*4**m+q.subs(n,m)*comb(2*m,m)
    assert z.q==1
    return int(z)

def certificate():
    p,q=pairs[4];p0,q0=pairs[3];p1,q1=pairs[5]
    num,den=s.fraction(s.factor((p+q*r)**2-(p0+q0*r)*(p1+q1*r)))
    assert s.expand(den-396907643970680895842549760000*(2*n-7)*(2*n-5)**2*(2*n-3)**2*(2*n-1)**2)==0
    a,b,c=s.Poly(num,r).all_coeffs();K,M=38,481;ell=16*n+4
    H=5*K*a+ell*b+K*ell*c
    assert 3*M+1>=K*K
    for f in (a,-b,H):
        coeffs=s.Poly(f.subs(n,n+M),n).all_coeffs()
        assert all(v>0 for v in coeffs)
        print('shifted degree',len(coeffs)-1,'all coefficients positive')
    for m in range(5,M):
        assert value(4,m)**2>value(3,m)*value(5,m),m
    print('PASS all n>=5 (finite 5..480; positive bound n>=481)')

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--prefix',type=int,default=0);args=p.parse_args()
    certificate()
    if args.prefix:
        from interpolate_fixed100 import row
        for j in range(6):
            b,states=row(j,args.prefix)
            assert b==[value(j,m) for m in range(args.prefix+1)]
            print('prefix PASS',j,args.prefix,states)
