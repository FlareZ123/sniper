#!/usr/bin/env python3
"""Exact diagnostic for the two-chain Jackson derivative theorem.
All-order proof is in the manuscript, not inferred from these checks.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb

def mul(p,b):
    return [b*p[0]]+[p[i-1]+b*p[i] for i in range(1,len(p))]+[p[-1]]
def polys(roots,N):
    out=[[F(1)]]
    for b in roots[:N-1]: out.append(mul(out[-1],b))
    return out
def coeff(p,basis,N):
    f=p.copy(); row=[F(0)]*N
    for k in range(len(f)-1,-1,-1):
        row[k]=f[k]
        for j in range(k+1): f[j]-=row[k]*basis[k][j]
    assert not any(f)
    return row
def translate(p,z):
    return [sum(f*comb(j,k)*z**(j-k) for j,f in enumerate(p) if j>=k) for k in range(len(p))]
def qint(q,i): return (1-q**i)/(1-q)
def deriv_add(p,q,a):
    f=p.copy()
    for j in range(len(p)-1): f[j]+=a*qint(q,j+1)*p[j+1]
    return f
def product(A,B):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def roots(q,d,e,N):
    m=0
    while d*q**m>e: m+=1
    assert m>=1 and d*q**m<e<d*q**(m-1)
    t=d*q**m/e
    b=[d*q**i for i in range(m)]
    for r in range(N): b.extend((e*q**r,d*q**(m+r)))
    return b[:N],m,t
def gamma(q,e,m,t,i):
    if i<=m:return F(0)
    r,par=divmod(i-m-1,2)
    if par==0:return qint(q,m+r)*e*q**r*(1-t*q**r)
    return qint(q,r+1)*e*q**r*(t-q**(m+r+1))
def threshold_uv(q,e,m,t,i):
    if i<=m:return F(0),e*(1-q**i)
    r,par=divmod(i-m-1,2)
    if par==0:return e*(1-t*q**r),e*q**r*(t-q**(m+r+1))
    return e*(1-q**(r+1)),e*q**(r+1)*(1-q**(m+r+1))
def det(M):
    A=[row.copy() for row in M]; n=len(A); ans=F(1)
    for i in range(n):
        p=next((k for k in range(i,n) if A[k][i]),None)
        if p is None: return F(0)
        if p!=i: A[p],A[i]=A[i],A[p]; ans=-ans
        v=A[i][i]; ans*=v
        for k in range(i+1,n):
            if A[k][i]:
                t=A[k][i]/v
                for j in range(i+1,n): A[k][j]-=t*A[i][j]
    return ans
def verify(q,d,e,N=14):
    b,m,t=roots(q,d,e,N)
    R=polys(b,N)
    a0=(1-q)*e
    checks=0
    for a in [a0,a0+F(1,13),3*a0]:
        M=[coeff(deriv_add(p,q,a),R,N) for p in R]
        u=[F(0)]*N;v=[F(0)]*N
        for i in range(1,N):
            g=gamma(q,e,m,t,i)
            assert g>=0
            assert M[i][i-1]==a*qint(q,i)
            assert i<2 or M[i][i-2]==a*g
            assert not any(M[i][:max(0,i-2)])
            u[i]=a*g/v[i-1] if i>1 else F(0)
            v[i]=a*qint(q,i)-u[i]
            assert v[i]>0 and u[i]>=0
            if a==a0: assert (u[i],v[i])==threshold_uv(q,e,m,t,i)
            checks+=1
        U=[[F(int(i==j))+(u[i] if j==i-1 else F(0)) for j in range(N)] for i in range(N)]
        V=[[F(int(i==j))+(v[i] if j==i-1 else F(0)) for j in range(N)] for i in range(N)]
        assert product(U,V)==M
    a=a0*F(9,10); w=F(1)
    neg=None
    for i in range(2,500):
        w=qint(q,i)-gamma(q,e,m,t,i)/(a*w)
        if w<=0: neg=i; break
    assert neg is not None
    return checks,neg
def verify_K(q,x,z,c,N=6):
    d=x-z;e=x-2*z;a=(1-q)*c
    if e<=0 or e>z or q*d>z or c<e:return 0
    if any(d*q**i==e for i in range(1,100)): return 0
    b,m,t=roots(q,d,e,N)
    R=polys(b,N);r=polys([x]+b,N)
    M=[coeff(deriv_add(p,q,a),R,N) for p in R]
    NN=[coeff(p,R,N) for p in r]
    T=[coeff(translate(p,z),r,N) for p in R]
    K=[coeff(translate(deriv_add(p,q,a),z),r,N) for p in r]
    assert K==product(product(NN,M),T)
    ct=0
    for A in [K,T]:
        for k in range(1,N+1):
            for I in combinations(range(N),k):
                for J in combinations(range(N),k):
                    if any(i<j for i,j in zip(I,J)): continue
                    v=det([[A[i][j] for j in J] for i in I])
                    assert v>=0,(q,x,z,c,I,J,v)
                    ct+=1
    return ct
if __name__=='__main__':
    checks=0;worst=0;cases=0;tn=0;kc=0
    for q in map(F,['1/10','1/4','1/3','1/2','2/3','4/5','9/10']):
        for m in [1,2,3,5,9]:
            for t in [(2*q+1)/3,(q+1)/2,(q+2)/3]:
                d=F(3);e=d*q**m/t
                chk,neg=verify(q,d,e);checks+=chk;worst=max(worst,neg);cases+=1
        z=F(1);top=min(F(3),1+1/q)
        for x in [2+(top-2)*F(k,6) for k in range(1,7)]:
            for c in [x-2,x-2+F(1,7),F(4)]:
                n=verify_K(q,x,z,c);tn+=n;kc+=bool(n)
    print(f'{cases} two-chain cases, {checks} exact row/factor identities; all below-threshold cases fail by pivot {worst}; {kc} full K/T cases, {tn} exact minors')
