#!/usr/bin/env python3
"""Exact coefficient certificate for the two-block bicone affine allocation.

Usage: python check_multibicone105.py [maximum total transverse dimension]
No floating point arithmetic or external dependencies. See proof for the
moment determinants and why nonnegative coefficients prove every cutoff t.
"""
from math import comb, factorial
import sys


def add(a,b,sa=1,sb=1):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=sa*x
    for i,x in enumerate(b): z[i]+=sb*x
    return z


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): z[i+j]+=x*y
    return z


def certify(m,n):
    D=m+n
    cum=[[0],[0]]; dets=[]
    for k in range(n+1):
        B=[]
        for i in range(3):
            a=m+k+i
            fac=comb(n,k)*factorial(a-1)*factorial(n-k)
            B.append([fac*comb(D+i,j) for j in range(a)])
        N=add(mul(B[1],cum[0]),mul(B[0],cum[1]),1,-1)
        V=add(mul(B[0],B[2]),mul(B[1],B[1]),D+1,-(D+2))
        assert V[0]>0 and all(x>=0 for x in V),(m,n,k,'variance')
        dets.append((N,V))
        for i in range(2): cum[i]=add(cum[i],B[i])
    Nn,Vn=dets[n]
    count=0
    for k in range(1,n):
        Nk,Vk=dets[k]
        # Stronger than required L_k <= L_n: L_k/L_n <= k/[n(n-k+1)].
        P=add(mul(Nn,Vk),mul(Nk,Vn),k,-n*(n-k+1))
        assert all(x>=0 for x in P),(m,n,k,'slope',next(i for i,x in enumerate(P) if x<0))
        count+=len(P)
    return count


def main():
    bound=int(sys.argv[1]) if len(sys.argv)>1 else 30
    pairs=checks=0
    for D in range(2,bound+1):
        for m in range(1,D):
            n=D-m
            checks+=certify(m,n);pairs+=1
        print(f'D={D}: cumulative ordered pairs={pairs}, slope coefficients={checks}',flush=True)
    print(f'PASS: {pairs} ordered block pairs, {checks} exact slope coefficients; total transverse dimension <= {bound}')


if __name__=='__main__': main()
