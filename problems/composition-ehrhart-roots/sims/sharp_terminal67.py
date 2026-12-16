#!/usr/bin/env python3
"""Exact diagnostics for sharp mixed-terminal grid cutoff (Agent67).
No floating-point arithmetic; finite checks are not the asymptotic proof.
"""
from fractions import Fraction as F
from math import comb
from argparse import ArgumentParser

def binom(x,n):
    y=F(1)
    for i in range(n):
        y=y*(x-i)/(i+1)
    return y

def rise(x,n):
    y=F(1)
    for i in range(n):
        y*=x+i
    return y

def normalized(l,u,a):
    v=1-u; L=l+1
    k=(L*u).numerator//(L*u).denominator
    theta=L*u-k
    assert 0<theta<1
    t=l-k
    c=[abs(binom(L*u,l-j)*binom(L*v,j)*v**j*u**(l-j)) for j in range(l+1)]
    C=c[t]
    c=[z/C for z in c]; c[t]=F(0)
    delta=1-sum(c)
    assert delta==theta*(1-theta)/(L*u*v*comb(l,k)*u**k*v**t)>0
    W=[rise(a*v,j)*rise(a*u+1,l-j)/(v**j*u**(l-j)) for j in range(l+1)]
    W=[z/W[t] for z in W]
    loss=sum(c[j]*(W[j]-1) for j in range(l+1))
    direct=sum(F(j+1,L)*binom(L*u,l-j)*(-1)**j*rise(a*v,j)/rise(a+1,j) for j in range(l+1))
    central=C/L*rise(a*v,t)*rise(a*u+1,k)/(v**t*u**k*rise(a+1,l))
    assert direct==(-1)**t*central*(delta-loss)
    if t<l:
        assert c[t+1]==F(k,t+1)*(1-theta)/(1+theta)*v/u
        assert W[t+1]-1==(theta-u)/(u*v*(a+F(k)/u))
    if t>0:
        assert c[t-1]==F(t,k+1)*theta/(2-theta)*u/v
        assert W[t-1]-1==(1-theta+u)/(u*v*(a+F(t-1)/v))
    return delta,loss,direct

def all_terminal(a,m,u):
    f=[F(1)]
    for j in range(1,m+1):
        f.append(-f[-1]*(a*(1-u)+j-1)/(a+j))
    S=[f[0]]
    B=[binom(u,j) for j in range(m+1)]
    for _ in range(m):
        f=[sum(B[j+1-i]*f[i] for i in range(j+2)) for j in range(len(f)-1)]
        S.append(f[0])
    R=[]
    cur=S[m]
    for r in range(1,m+1):
        cur+=binom((r-1)*u,r)*S[m-r]
        R.append(cur)
    return S,R

def main():
    parser=ArgumentParser()
    parser.add_argument("--max-m",type=int,default=22)
    args=parser.parse_args()
    checks=signs=lower=0
    for m in range(2,args.max_m+1):
        a=(2*m*m+4)//5  # ceil(.4 m^2), above e^-1
        for k in range(1,m):
            u=F(k,m)
            S,R=all_terminal(a,m,u)
            for l in range(1,m+1):
                if ((l+1)*u).denominator==1: continue
                delta,loss,direct=normalized(l,u,a)
                assert direct==S[l]
                assert delta>loss
                checks+=1
            assert all((-1)**(m-k)*v>0 for v in R)
            signs+=len(R)
        a=m*m*(1-F(1,m))**m
        # exact real-a lower-bound equality; strict failure for m>=3.
        delta,loss,_=normalized(m,F(m-1,m),a)
        assert delta<=loss
        lower+=1
    print(f"PASS: {checks} exact beta/transfer/neighbor checks, {signs} terminal signs at ceil(2m^2/5), {lower} lower-bound equality cases")
    for m in [20,50,100,200]:
        # monotone top-grid singleton sign, integer bisection; this is not
        # a census of all k/l, nor used in the analytic upper bound.
        lo,hi=0,m*m
        while hi-lo>1:
            a=(lo+hi)//2
            # direct finite-a singleton transfer formula, fewer operations.
            u=F(m-1,m); v=1-u
            s=sum(F(j+1,m+1)*binom((m+1)*u,m-j)*(-1)**j*rise(a*v,j)/rise(a+1,j) for j in range(m+1))
            if s<0: hi=a
            else: lo=a
        print(f"m={m}: top-grid singleton cutoff {hi}/{m*m}")
if __name__=="__main__":
    main()
