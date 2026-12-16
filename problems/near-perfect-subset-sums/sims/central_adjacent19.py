#!/usr/bin/env python3
# Exact independent digit tests and residual mixed-moment arithmetic.
from math import comb
import subprocess, sys

def aug(m,r,p):
    a,b=r,m-r
    rd=[]; caps=[]; carry=0; v=0
    while a or b or carry:
        x,y=a%p,b%p
        rd.append(x);caps.append(p-1-y)
        carry=(x+y+carry)//p;v+=carry
        a//=p;b//=p
    tight=True;u=0
    for x,c in zip(reversed(rd),reversed(caps)):
        d=min(x,c) if tight else c
        if tight and d<x:tight=False
        u=p*u+d
    return r-u<p**v

def main():
    raw=subprocess.check_output([sys.argv[1]],text=True)
    shapes=[tuple(map(int,l.split())) for l in raw.splitlines()]
    radii=[2**L+2**j-1 for L,j in shapes]
    assert len(shapes)==56 and max(L for L,j in shapes)==53
    assert all(aug(2*r,r,3) for r in radii)
    central=[]
    for r in radii:
        if all(aug(2*r,r,p) for p in (5,7,11,13)):central.append(r)
    print('central',sorted(central));assert sorted(central)==[2,3,4,5,8,9,11,23,32,39]
    exps=list(range(1,2176))
    for p in (3,5,7):
        exps=[k for k in exps if aug(2**(k+1)-1,2**k-1,p)]
        print('adjacent p',p,len(exps),exps if len(exps)<30 else '')
    assert exps==[1,2,3,5]
    for m,r,q,p in [(15,7,5,13),(63,31,3,43)]:
        M,j=m//q,m-p;K=M+j-1
        assert m%q==0 and 0<j<r<p and M<p and K<p-1
        assert comb(m,r)%p==0 and comb(m,r)%(p*p)!=0 and comb(m,r)%q==0
        mu=[sum((-1)**l*comb(M,l)*pow(r-l*q,k-1,p) for l in range(r//q+1))%p for k in range(1,M+1)]
        lam=[sum((-1)**l*comb(j,l)*pow(r-l,k-1,p) for l in range(j+1))%p for k in range(j+1,K+1)]
        assert all(mu) and all(lam)
        print('mixed',m,'mu',mu,'lambda',lam)
if __name__=='__main__':main()
