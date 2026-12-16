#!/usr/bin/env python3
"""Exact rank-deficient reflection packing; standard library only."""
from fractions import Fraction
from itertools import product
from math import gcd,lcm,prod,isqrt
import sys

def primes(n):
    s=bytearray(b'\1')*(n+1);s[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if s[i]:s[i*i::i]=b'\0'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if s[i]]

def val(m,r,q):
    b=m-r;a=0
    while m:
        m//=q;r//=q;b//=q;a+=m-r-b
    return a

def matrix(p,E):
    h=(p-1)//2;j=len(E);r=(p+j)//2
    assert sum(E)%p==0
    X=[x for x in range(1,h+1) if x not in E and p-x not in E]
    R=[[0]*len(X) for _ in range(h)]
    for T in product((0,1),repeat=j):
        k=sum(T);t=sum(e*b for e,b in zip(E,T));s=(-1)**k
        for i,x in enumerate(X):
            y=((r-k)*x+t)%p
            if 1<=y<=h:R[y-1][i]+=s
    return X,R

def echelon(R):
    A=[row[:] for row in R]; m=len(A);n=len(A[0])
    ids=list(range(m));pivs=[];rank=0
    for j in range(n):
        k=next((k for k in range(rank,m) if A[k][j]),None)
        if k is None:continue
        A[rank],A[k]=A[k],A[rank];ids[rank],ids[k]=ids[k],ids[rank]
        pivs.append(j);a=A[rank][j]
        for k in range(rank+1,m):
            b=A[k][j]
            if not b:continue
            row=[a*x-b*y for x,y in zip(A[k],A[rank])];d=gcd(*row)
            if d:row=[x//d for x in row]
            A[k]=row
        rank+=1
        if rank==m:break
    free=[j for j in range(n) if j not in pivs];W=[]
    for j in free:
        w=[Fraction(0)]*n;w[j]=Fraction(1)
        for i,k in reversed(list(enumerate(pivs))):
            w[k]=-sum((A[i][l]*w[l] for l in range(k+1,n)),Fraction(0))/A[i][k]
        den=lcm(*(x.denominator for x in w));v=[int(x*den) for x in w];d=gcd(*v);v=[x//d for x in v]
        assert all(sum(x*y for x,y in zip(row,v))==0 for row in R)
        assert v[j]!=0 and all(v[k]==0 for k in free if k!=j)
        W.append(v)
    return ids[:rank],pivs,W

def det(A):
    A=[row[:] for row in A];n=len(A);sgn=1;prev=1
    if not n:return 1
    for k in range(n-1):
        if A[k][k]==0:
            i=next((i for i in range(k+1,n) if A[i][k]),None)
            if i is None:return 0
            A[k],A[i]=A[i],A[k];sgn=-sgn
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=p*A[i][j]-A[i][k]*A[k][j]
                assert v%prev==0
                A[i][j]=v//prev
            A[i][k]=0
        prev=p
    return sgn*A[-1][-1]

def rankmod(R,q):
    A=[[x%q for x in row] for row in R];m=len(A);n=len(A[0]);i=0
    for j in range(n):
        k=next((k for k in range(i,m) if A[k][j]),None)
        if k is None:continue
        A[i],A[k]=A[k],A[i];v=pow(A[i][j],-1,q);A[i]=[(x*v)%q for x in A[i]]
        for k in range(i+1,m):
            v=A[k][j]
            if v:A[k]=[(x-v*y)%q for x,y in zip(A[k],A[i])]
        i+=1
        if i==m:break
    return i

def packing(p,E,ps):
    X,R=matrix(p,E);L=len(X);rows,cols,W=echelon(R);k=len(cols)
    assert len(W)+k==L
    D=det([[R[i][j] for j in cols] for i in rows]);assert D!=0
    B=1;bad=[];m=p+len(E)
    for q in ps:
        if q>m:break
        a=val(m,m//2,q)
        if a and q!=p and D%q==0 and rankmod(R,q)<k:
            B*=q**a;bad.append(q)
    H=prod(1+sum(abs(x) for x in w) for w in W)
    return L,B,H,W,bad

def main():
    if len(sys.argv)>1 and sys.argv[1]=='failed':
        cases=[]
        for line in open(sys.argv[2]):
            if line.startswith('FAIL'):
                z=line.split();p=int(z[1][2:]);E=list(map(int,z[2][2:].strip(',').split(',')));cases.append((p,E))
    else:
        limit=int(sys.argv[1]) if len(sys.argv)>1 else 151;ps=primes(limit+5);cases=[]
        for p in ps:
            if p<=5 or p>limit:continue
            cases.append((p,[0]*5));cases.append((p,[0,0,0,1,p-1]))
            cases.extend((p,[0,1,p-1,b,p-b]) for b in range(1,(p-1)//2+1))
    ps=primes(max((p+len(E) for p,E in cases),default=2))
    passn=0;failn=0
    for p,E in cases:
        L,B,H,W,bad=packing(p,E,ps)
        if p*B*H<2**L:passn+=1
        else:
            failn+=1;print('FAIL',p,E,'L',L,'B',B,'H',H,'d',len(W),'bad',bad,flush=True)
    print('tested',len(cases),'passed',passn,'failed',failn,flush=True)
if __name__=='__main__':main()
