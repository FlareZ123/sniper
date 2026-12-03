#!/usr/bin/env python3
"""Exact coefficient checks for the Critic L-convex second-term theorem."""
import math
import sys

def lconvex(N):
    p=[1]+[0]*N
    P=[1]+[0]*N
    for j in range(1,N+1):
        for i in range(j,N+1):
            p[i]+=p[i-j]
        for c in range(3):
            for i in range(j,N+1):
                P[i]+=P[i-j]
        if j>=3 and j%2:
            for i in range(N,j-1,-1):
                P[i]+=P[i-j]
    finite=[1]+[0]*N
    L=[1]+[0]*N
    B=[0]*(N+1)
    gprev2=hprev2=None
    gprev1=hprev1=[1]+[0]*N
    for k in range(1,N+1):
        m=N-k
        if k==1:
            g=[1]*(m+1)
            h=[2]*(m+1)
        else:
            def step(a,b):
                c=[2*a[i]-b[i]+(b[i-k+1] if i>=k-1 else 0)
                   for i in range(m+1)]
                for i in range(k,m+1):
                    c[i]+=c[i-k]
                return c
            g=step(gprev1,gprev2)
            h=step(hprev1,hprev2)
        for i in range(m+1):
            L[k+i]+=sum(g[j]*finite[i-j] for j in range(i+1))
            B[k+i]+=sum(h[j]*finite[i-j] for j in range(i+1))
        for i in range(k,N+1):
            finite[i]+=finite[i-k]
        gprev2,gprev1=gprev1,g
        hprev2,hprev1=hprev1,h
    def mulbin(a,j,sgn):
        return [v+(sgn*a[i-j] if i>=j else 0) for i,v in enumerate(a)]
    def divbin(a,j):
        b=a[:]
        for i in range(j,N+1):
            b[i]-=b[i-j]
        return b
    U=divbin(mulbin(P,1,-1),3)
    W0=divbin(divbin(mulbin(mulbin(P,1,-1),2,-1),3),5)
    W=[0]+W0[:-1]
    cum=0
    for i in range(N+1):
        cum+=p[i]
        err=U[i]-cum-(P[i]-B[i]-p[i])
        assert 0<=err<=W[i],(i,err,W[i])
        assert B[i]-2*L[i]+2*(i==0)>=0
    known=[1,1,2,6,15,35,76,156,310,590]
    assert L[:len(known)]==known[:N+1]
    return L,P,B,U,W

if __name__=="__main__":
    N=int(sys.argv[1]) if len(sys.argv)>1 else 250
    assert N>=1
    L,P,B,U,W=lconvex(N)
    gamma=13*math.pi**2/24
    print("first correction coefficient:",-math.sqrt(gamma)/6-3/(2*math.sqrt(gamma)))
    for n in [50,100,150,200,250]:
        if n>N:
            continue
        lead=(13*math.sqrt(2)/768)*n**(-1.5)*math.exp(2*math.sqrt(gamma*n))
        print(n,math.sqrt(n)*(L[n]/lead-1),math.sqrt(n)*(1-2*L[n]/P[n]),math.sqrt(gamma)/2)
    print("PASS exact Bonferroni and inhomogeneous positivity through degree",N)
