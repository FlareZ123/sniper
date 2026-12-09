#!/usr/bin/env python3
"""Exact degree-20 output lift; only standard-library Python.
Reuses the r=9 checker for exact polynomial and Bernstein operations.
"""
from fractions import Fraction as F
from pathlib import Path
import json,sys
from verify_binary_pair_r9_agent3 import coeff,rho,to_bern,subdivide,pd

def pd_toeplitz(t):
    # D_p,D_(p+1), A_i=D_p a_i: fraction-free Durbin recursion.
    D,E=1,t[0];A=[]
    if E<=0:return False
    for p in range(len(t)-1):
        K=-D*t[p+1]-sum(A[i]*t[p-i] for i in range(p))
        H,rem=divmod(E*E-K*K,D);assert rem==0
        if H<=0:return False
        U=[]
        for i in range(p):
            z,rem=divmod(E*A[i]+K*A[p-1-i],D);assert rem==0;U.append(z)
        A=U+[K];D,E=E,H
    return True

def certify(base,k,depth_limit=25):
    k0=20;d=len(base[0])-1
    lag=[[c*rho(k0,j)/rho(k,j) for c in base[j]] for j in range(k0+1)]
    lag += [[F(0)]*(d+1) for _ in range(k-k0)]
    B=to_bern(lag);stack=[(0,0,B)];leaves=checks=mx=bad=0
    while stack:
        depth,left,B=stack.pop();mx=max(mx,depth)
        for c in B:
            checks+=1
            ok=pd_toeplitz(c)
            if k==20:
                # Independent full-matrix Bareiss replay of every trial at the base.
                assert ok==pd([c[j-i] for i in range(k+1) for j in range(i,k+1)],k+1)
            if not ok:break
        else:
            leaves+=1;continue
        bad+=1
        if depth==depth_limit:raise ValueError(('failed interval',k,depth,left))
        L,R=subdivide(B);stack.extend([(depth+1,2*left+1,R),(depth+1,2*left,L)])
    return leaves,checks,mx,bad

if __name__=='__main__':
    p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('binary-pair-r10-agent3.json')
    rec=json.loads(p.read_text());assert rec[-1]=='toeplitz'
    base=coeff(10,20,*rec)[:21]
    totals=[0,0]
    for k in range(20,36):
        v=certify(base,k);print(k,v,flush=True)
        totals[0]+=v[0];totals[1]+=v[1]
    assert totals==[51,1561]
    print('PASS 51 closed dyadic leaves, 1173 PD coefficient matrices, 1561 trials')
