#!/usr/bin/env python3
"""Independent literal group-ring audit of the mod-P foreign-line formula.

Uses the cyclic rank-one foreign inactive factor; higher rank is treated
by character multiplicities in the manuscript. All DP counts reduced mod p.
"""
from math import comb,gcd
import itertools
import numpy as np
import sympy as sp

def polyrem(a,D,p):
    x=sp.symbols('x')
    g=sp.Poly(sp.cyclotomic_poly(D,x),x).all_coeffs()[::-1]
    g=[int(v)%p for v in g]
    a=[int(v)%p for v in a]
    for i in range(len(a)-1,len(g)-2,-1):
        c=a[i]
        for j,v in enumerate(g):
            a[i-len(g)+1+j]=(a[i-len(g)+1+j]-c*v)%p
    return tuple(a[:len(g)-1])

def prefix(D,z,L):
    # Full D-blocks of unit indices give a constant vector, invisible
    # to every primitive Fourier coefficient.
    a=np.zeros(D,dtype=np.int64)
    for i in range(1,L%D+1):
        if gcd(i,D)>1:continue
        r=z*i%D
        for j in range(D-r):
            a[(j+pow(2,-1,D))*pow(r,-1,D)%D]+=1
    return a

def audit(p,D,q,k,T):
    n=p*D*q
    sh=(p,D,q)
    F=np.zeros((k,*sh),dtype=np.int64)
    F[0,0,0,0]=1
    for g in itertools.product(range(p),range(D),range(q)):
        if g in [(0,0,0),(1,1,0)]:continue
        for j in range(k-1,0,-1):
            F[j]=(F[j]+np.roll(F[j-1],g,axis=(0,1,2)))%p
    y=np.indices(sh)
    R=np.zeros(sh,dtype=np.int64)
    for i in range(1,k+1):
        R+=(-1)**(i-1)*F[k-i,(T-i*y[0])%p,((-pow(2,-1,D))-i*y[1])%D,(-i*y[2])%q]
    R=((-1)**(k-1)*R)%p
    Q=R.sum(axis=0)%p
    assert (Q[:,1:] == Q[:,1:2]).all()
    v_mix=(Q[:,0]-Q[:,1])%p
    v_pure=Q.sum(axis=1)%p
    # direct Fourier convention is zeta^(-y), so reverse the D index
    v_mix=v_mix[(-np.arange(D))%D]
    v_pure=v_pure[(-np.arange(D))%D]
    s=k//p; j=s//q; l=k//q; M=D
    J=s//(D*q); K=s//D
    ue=(-1)**J*comb(0,J)  # R=1 -> N/q=1, J=0
    ud=(-1)**K*comb(q-1,K)
    uq=(-1)**j*comb(M-1,j)
    X=prefix(D,p,s); Y=prefix(D,q,l)-prefix(D,p*q,j)
    assert polyrem(v_mix,D,p)==polyrem(-ue*(X+Y),D,p),(p,D,q,k,T,'mixed')
    assert polyrem(v_pure,D,p)==polyrem(-ud*X+(q-1)*ue*Y,D,p),(p,D,q,k,T,'pure')
    v=(k+1)%p; a=1+k%q; h=s%q
    L=uq*(-h)+(q-1)*(-1)**j*(comb(M-2,j-1) if j>=1 else 0)
    corr=uq*((q-1)*v*v-a*(q-a))*pow(2*q,-1,p)
    assert int(v_mix.sum())%p == (v*L+corr)%p,(p,D,q,k,T,'pureq')
    return 3

def main():
    cases=checks=0
    for p,D,q in [(5,3,7),(11,3,7),(13,5,7),(7,9,5),(11,15,7)]:
        n=p*D*q
        # Include small, complete-P-block and complete-q-block cutoffs.
        ks=sorted(set([D-1,2*D-1,3*D-1,(p//D+1)*D-1,(p*q//D+1)*D-1]))
        for k in ks:
            if not 2<=k<=min((n-3)//2,80):continue
            for T in (0,p//2,p-1):
                checks+=audit(p,D,q,k,T);cases+=1
    print('literal modular profiles',cases,'three-cohort comparisons',checks,'PASS')
if __name__=='__main__':main()
