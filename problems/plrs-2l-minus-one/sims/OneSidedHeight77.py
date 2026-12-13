#!/usr/bin/env python3
"""Exact coefficient tests for unbounded one-sided heights and a gap-five seed."""
from itertools import accumulate
from math import lcm

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return c

def shift(a,j):
    return [0]*j+a

def dilate(a,j):
    b=[0]*(j*(len(a)-1)+1)
    b[::j]=a
    return b

def subtract(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]-=x
    while len(c)>1 and c[-1]==0: c.pop()
    return c

def divide_monic(a,b):
    a=a[:];q=[0]*(len(a)-len(b)+1)
    assert b[-1]==1 and len(q)>0
    for i in range(len(q)-1,-1,-1):
        q[i]=a[i+len(b)-1]
        if q[i]:
            for j,v in enumerate(b):a[i+j]-=q[i]*v
    assert not any(a)
    return q

def cyclotomic(n,cache={}):
    if n not in cache:
        a=[-1]+[0]*(n-1)+[1]
        for d in range(1,n):
            if n%d==0: a=divide_monic(a,cyclotomic(d,cache))
        cache[n]=a
    return cache[n]

def family(q):
    p=q-1;A=p*q;B=q*q
    P=subtract(dilate([1]*p,p),shift(dilate([1]*(p-1),q),1))
    F=mul(P,dilate([1]*q,q))
    assert F==F[::-1] and len(F)==2*p*p+1
    assert min(F)==-(q-2) and max(F)==1
    a=mul([1,-1],mul([1]+[0]*(A-1)+[-1],[1]+[0]*(B-1)+[-1]))
    b=mul([1]+[0]*(p-1)+[-1],mul([1]+[0]*(q-1)+[-1],[1]+[0]*(q-1)+[-1]))
    assert mul(F,b)==a
    N=mul([1]*p,mul([1]*q,[1]*q))
    assert len(N)==3*q-3 and min(N)>0
    if q>=4:
        assert len(N)<A
        v=[]
        for n in range(A):
            v.append(n+1-sum(F[j]*v[n-j] for j in range(1,min(n,len(F)-1)+1)))
        assert v==N+[0]*(A-len(N))
    return min(F)

def gap_five():
    factors=[2,14,21,38,78];M=lcm(*factors)
    Q=[1]
    for n in factors:Q=mul(Q,cyclotomic(n))
    assert len(Q)==62 and Q==Q[::-1] and max(Q)==1 and min(Q)==-4
    K=[]
    for i in range(M):
        K.append(1-sum(Q[j]*K[i-j] for j in range(1,min(i,len(Q)-1)+1)))
    assert K[-61:]==[0]*61 and mul(Q,K[:-61])==[1]*M
    v=list(accumulate(K));s=max(1,max(map(abs,K)))
    assert min(v)>0
    A=mul([1,1],dilate(Q,2*s));m=2*s*M;p=len(A);L=2*m;P=m+p
    u=[];total=0
    for k in K:
        for h in range(s):
            total+=k;u.extend([total,total])
    assert len(u)==m and min(u)>0 and u[0]==u[1]==1
    assert all(x<=2*y and y<=2*x for x,y in zip(u,u[1:]))
    assert max(A)==1 and min(A)==-4 and p<m
    print('gap-five factors',factors,'M',M,'Q(1)',sum(Q),'min cumulative',min(v),'max cumulative',max(v),'max |K|',s,'L',L,'P',P,'R max',max(u))
    return Q,K

if __name__=='__main__':
    for q in range(3,41): family(q)
    print('family verified for q=3..40; analytic identity covers every q>=3')
    gap_five()
