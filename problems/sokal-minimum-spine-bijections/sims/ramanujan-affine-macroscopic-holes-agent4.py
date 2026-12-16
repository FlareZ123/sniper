#!/usr/bin/env python3
"""Exact diagnostics for the separated-from-origin fixed-width tangent theorem.
No finite tests are premises of the asymptotic theorem. Python stdlib only.
"""
from fractions import Fraction as F
from math import comb, prod
import random

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def rising(n,k):
    return prod(range(n,n+k))

def det(a):
    a=[row[:] for row in a]
    n=len(a)
    prev,sign=1,1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k]
            sign=-sign
        p=a[k][k]
        for j in range(k+1,n):
            for l in range(k+1,n):
                num=a[j][l]*p-a[j][k]*a[k][l]
                a[j][l],rem=divmod(num,prev)
                assert rem==0
            a[j][k]=0
        prev=p
    return sign*a[-1][-1]

def tails(r,i,A):
    w=len(A)
    V=[[C(r,a-d) for a in A] for d in range(w)]
    D=det(V)
    assert D>0
    T=[]
    for d in range(w):
        W=V[:]
        W[d]=[C(i,a-d) for a in A]
        T.append(F(D-det(W),D))
    return T

def smooth(r,B,H,j,T):
    return sum(F(C(H-d,j)*rising(B,d),rising(r,d))*T[d]
               for d in range(H-j+1))

def P_eval(r,s,B,H,T,x):
    return sum(T[d]*rising(B,d)*rising(x+r+s+d,H-d) for d in range(H+1))

def smooth_eval(r,s,B,H,T,x):
    return sum(rising(r,H-j)*rising(x+s,j)*smooth(r,B,H,j,T)
               for j in range(H+1))

def budget(r,s,H,t,j):
    N=r+s
    return F(rising(r,H-j),rising(r-H,H-t)*rising(N+H-t+j,t-j))

def run():
    rng=random.Random(1247)
    ident,full,high,pay=0,0,0,0
    for w in range(2,11):
        for r in (100,250,600):
            for A in (tuple(range(r//3,r//3+w)),
                      tuple(range(r-1,r+w-1)),
                      tuple(sorted(rng.sample(range(r//4,r+w-1),w)))):
                for t in (1,2,3,5,min(9,r-1),r//2):
                    T=tails(r,r-t,A)
                    i=r-t
                    for j in range(w):
                        assert smooth(r,i,w-1,j,T)>=0,(r,w,A,t,j)
                        full+=1
                    for H in range(t,w-1):
                        B=r-H
                        for j in range(H+1):
                            if t<=j+3:
                                assert smooth(r,B,H,j,T)>=0,(r,w,A,t,H,j)
                                high+=1
                        for s in (0,1,r//3):
                            for x in (0,1,7):
                                assert P_eval(r,s,B,H,T,x)==smooth_eval(r,s,B,H,T,x)
                                ident+=1
                            for j in range(max(0,t-3)):
                                assert budget(r,s,H,t,j)<=3**w
                                pay+=1
    for r in (200,600):
        w,t,H=29,15,15
        A=tuple(range(3*r//10,3*r//10+w))
        T=tails(r,r-t,A)
        z=[smooth(r,r-H,H,j,T) for j in range(H+1)]
        print('w29',r,'negative smoothed degrees',[j for j,v in enumerate(z) if v<0],flush=True)
        assert all(z[j]>=0 for j in range(t-3,H+1))
        high+=H-(t-3)+1
        for x in (0,1,7):
            assert P_eval(r,0,r-H,H,T,x)==smooth_eval(r,0,r-H,H,T,x)
            ident+=1
        for j in range(t-3):
            assert budget(r,0,H,t,j)<=3**w
            pay+=1
    print('PASS',ident,'exact expansion identities;',full,'full smoothed signs;',high,'high partial signs;',pay,'factorial bounds')

if __name__=='__main__':
    run()
