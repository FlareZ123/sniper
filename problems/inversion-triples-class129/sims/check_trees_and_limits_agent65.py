#!/usr/bin/env python3
"""Independent exact compressed Class129 recurrences + numerical limit diagnostic."""
import sys, math
from collections import Counter
def next_A(A,n):
    B=[[0]*(k+1) for k in range(n+2)]
    diag=[0]*(n+2)
    for k,row in enumerate(A):
        horiz=[0]*(k+1)
        for b,c in enumerate(row):
            if not c:continue
            B[k+1][b+1]+=c
            r=min(b+1,k)
            if r:diag[1]+=c;diag[r+1]-=c
            r=min(b+1,k-1)
            if r>0:horiz[1]+=c;horiz[r+1]-=c
        cur=0
        for i in range(1,k):
            cur+=horiz[i];B[k][i]+=cur
    cur=0
    for i in range(1,n+2):cur+=diag[i]; B[i][i]+=cur
    return B
def next_B(A,n):
    B=[[0]*(n+2-h) for h in range(n+2)]
    for h,row in enumerate(A):
        c=sum(row)
        for i in range(1,h+2):B[i][h+1-i]+=c
        cur=0
        for j in range(len(row)-1,0,-1):
            cur+=row[j];B[h+1][j]+=cur
    return B
def literal(n,patterns):
    P=set(patterns)
    def pattern(a,b,c):
        d={x:j for j,x in enumerate(sorted(set((a,b,c))))}
        return (d[a],d[b],d[c])
    L=[()]
    for i in range(1,n+1):
        L=[w+(x,) for w in L for x in range(i) if all(pattern(w[j],w[k],x) not in P for j in range(i-1) for k in range(j+1,i-1))]
        yield L
rho=4/27
q=(19-3*math.sqrt(33))/8
K=1+q
def P(v):
    z=q*(K-v)/(K-q*v); p=1.0
    for i in range(80):
        p*=1+z*(1-q)**2*(1-q*z)/(q*(q-z)*(1-z)**2)
        z*=q
    return p
def L(v):return P(1)/P(v)
def J(v,s):
    return ((1-s)*rho*v*(s*L(s)-v*L(v))/(s-v)+rho*v*s*L(v))/(1-s+rho*v*s)
N=int(sys.argv[1]) if len(sys.argv)>1 else 180
A=B=[[1]]; prev=1
litA=literal(8,[(1,0,1),(1,1,0),(2,0,1)])
litB=literal(8,[(1,1,0),(1,2,0),(2,1,0)])
for n in range(1,N+1):
    A=next_A(A,n-1); B=next_B(B,n-1)
    g=sum(map(sum,A)); assert g==sum(map(sum,B)),n
    if n<=8:
        ca=Counter((w.count(0),next((j for j,x in enumerate(w) if x),n)) for w in next(litA))
        def label(w):
            a=sorted(w,reverse=True); M=a[0]; m=a[1] if len(a)>1 else 0
            return n-M,M-m
        cb=Counter(label(w) for w in next(litB))
        assert ca==Counter({(k,b):c for k,row in enumerate(A) for b,c in enumerate(row) if c})
        assert cb==Counter({(h,d):c for h,row in enumerate(B) for d,c in enumerate(row) if c})
    if n in [8,40,80,120,180,240,300] or n==N:
        def emp(v,s):return sum(c/g*v**h*s**d for h,row in enumerate(B) for d,c in enumerate(row) if c)
        err=max(abs(emp(v,s)-J(v,s)) for v,s in [(0.8,0.9),(1.1,1.05),(1.01,0.9),(0.7,1.1)])
        print('n',n,'g digits',len(str(g)),'ratio',prev/g,'joint pgf max diagnostic error',err,flush=True)
    prev=g
print('PASS: independent literal labels through 8 and compressed counts through',N)
print('A constant estimate:',4/9*L(1.5))
