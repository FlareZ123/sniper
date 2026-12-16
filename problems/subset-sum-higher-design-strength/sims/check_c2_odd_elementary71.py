#!/usr/bin/env python3
"""Exact incidence DP for C2 x F_p^r, with zero and unique involution deleted."""
from itertools import product
from math import comb
import argparse

def predicted(p,r,k,s,t):
    return not any(t) and (k%2==0 or (p==3 and r>=2 and k==3))

def check(p,r):
    A=list(product(range(p),repeat=r)); m=len(A); n=2*m; K=m-1
    index={x:i for i,x in enumerate(A)}
    U=[(e,u) for e in range(2) for u in A[1:]]
    shifts=[]
    for e,u in U:
        a=[index[tuple((v-w)%p for v,w in zip(t,u))] for t in A]
        shifts.append([((s^e)*m)+v for s in range(2) for v in a])
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for shift in shifts:
        for k in range(K,0,-1):
            prev,row=dp[k-1],dp[k]
            for i,z in enumerate(shift):row[i]+=prev[z]
    good=[[x>0 for x in row] for row in dp]
    for shift in shifts:
        inc=[0]*n
        for k in range(1,K+1):
            prev=dp[k-1];inc=[prev[z]-inc[z] for z in shift]
            assert min(inc)>=0
            if k>=2:
                for i in range(n):good[k][i] &= (n-2)*inc[i]==k*dp[k][i]
    count=0
    for k in range(2,K+1):
        assert sum(dp[k])==comb(n-2,k)
        for i in range(n):
            s,t=divmod(i,m)
            assert good[k][i]==predicted(p,r,k,s,A[t]),(p,r,k,s,A[t],dp[k][i])
            count+=good[k][i]
    return n*(K-1),count

def coeff_checks():
    checked=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        for L in (1,p,p*p,p*p*p):
            m=p*L
            if m>10000:continue
            C=lambda a,b:comb(a,b) if 0<=b<=a else 0
            def c(d):
                if d<0:return 0
                q=d//p
                return (-1)**q*C(L-2,q) if L>=2 else 1
            for j in range(1,(m-1)//2+1):
                k=2*j
                if k>=4:
                    A=[];B=[]
                    for r in range(1,p):
                        d=k-r
                        q=d//p;v=d%p
                        val=-((-1)**q)*((v+1)*C(2*L-2,q)-p*C(2*L-3,q-1)) if q>=0 else 0
                        if L==1:val=-max(0,d+1)
                        A.append(val);B.append(-c(j-(r*pow(2,-1,p))%p))
                    assert all(len(set(a+sg*b for a,b in zip(A,B)))>=2 for sg in (-1,1)),(p,L,k,A,B)
                    checked+=2
                if 2*j+1<=m-1:
                    v=[c(j-b) for b in range(p)]
                    D=(-1)**j*C(m-2,j)-sum(v)+m*v[(p-1)//2]
                    assert (D==0)==(p==3 and L>=3 and j==1),(p,L,j,D)
                    checked+=1
    return checked

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--max-m',type=int,default=125);args=parser.parse_args()
    total=positives=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43):
        r=1
        while p**r<=args.max_m:
            t,c=check(p,r);total+=t;positives+=c
            print(f'p={p}, r={r}, m={p**r}: PASS ({c} positives)',flush=True)
            r+=1
    print(f'PASS {total} exact reduced parameters; {positives} positive designs; {coeff_checks()} scalar profiles')
