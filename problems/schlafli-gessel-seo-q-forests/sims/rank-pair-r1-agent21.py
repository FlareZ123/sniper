#!/usr/bin/env python3
"""Exact finite first-variation regression; analytic theorem in Section 8."""
import itertools,math
from functools import lru_cache
import sympy as s
B,r,q,Y=s.symbols('B r q Y')
@lru_cache(None)
def C(u,d):return math.comb(u,d) if 0<=d<=u else 0
@lru_cache(None)
def qb(u,d):
    if not 0<=d<=u:return 0
    if d in (0,u):return 1
    return s.expand(q**d*qb(u-1,d)+qb(u-1,d-1))
def qi(u):return sum(q**j for j in range(u))
def g(u):return q**math.comb(u,2)*r**u*s.prod(qi(i) for i in range(1,u+1))
def entry(u,v):
    return sum(qb(u,l)*B**l*q**math.comb(l,2)
               *s.prod(1+B*r*qi(i) for i in range(l,u))
               *qb(l,h)*qb(u-l,h)*g(h)*qb(l,t)*q**((u-h)*(l-t))
               for l in range(u+1) for h in range(min(l,u-l)+1)
               for t in (v-u+h,) if 0<=t<=l)
def det(A):
    if not A:return 1
    A=[list(a) for a in A];n=len(A);sign=1;pr=1
    for k in range(n-1):
        if A[k][k]==0:
            i=next((i for i in range(k+1,n) if A[i][k]),None)
            if i is None:return 0
            A[k],A[i]=A[i],A[k];sign=-sign
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):A[i][j]=(p*A[i][j]-A[i][k]*A[k][j])//pr
            A[i][k]=0
        pr=p
    return sign*A[-1][-1]
def cofs(A):
    n=len(A)
    return [[(-1)**(i+j)*det([row[:j]+row[j+1:] for k,row in enumerate(A) if k!=i]) for j in range(n)] for i in range(n)]
def xcoeff(U,V):
    A=[[C(u,v-u) for v in V] for u in U];cof=cofs(A)
    D=det(A);S=2*sum(U)-sum(V);T=sum(V)-sum(U)
    xs=xss=xds=xdd=xsh=0
    for i,u in enumerate(U):
        for j,v in enumerate(V):
            d=v-u;a=cof[i][j]*A[i][j];z=u-d
            xs+=a*z;xss+=a*z*(z-1)//2;xds+=a*d*z;xdd+=a*d*(d-1)//2
            xsh+=cof[i][j]*C(u,2)*C(u-2,d+1)
    assert min(D,xs,2*xdd+xds,2*xss+xds,xds,xsh+2*xss+xds)>=0,(U,V)
    coeff=[2*xdd+xds,6*xdd+9*xds+12*xss+2*xs,6*xdd+15*xds+22*xss+4*xs+4*xsh,2*xdd+7*xds+10*xss+2*xs]
    return S,T,coeff
def clear(S,T,c):
    if not any(c):return
    if S>=3:
        cc=[0]*(len(c)+S-3)
        for j,z in enumerate(c):
            for k in range(S-2):cc[j+k]+=z*C(S-3,k)
    else:
        cc=c[:]
        for i in range(3-S):
            assert len(cc)>1
            out=[cc[0]]
            for j in range(1,len(cc)-1):out.append(cc[j]-out[-1])
            assert cc[-1]==out[-1]
            cc=out
    assert all(v>=0 and (v==0 or j+T>=0) for j,v in enumerate(cc))
f=Y*(1+B+B*Y)
H=2*B+(6*B+5*B**2)*Y+(B+7*B**2)*Y**2+B**2*Y**3
count=0
for u in range(5):
    W=u*B*Y*f**(u-1) if u else s.Integer(0)
    if u>=2:W+=C(u,2)*Y*H*f**(u-2)
    for v in range(2*u+1):
        K=s.sympify(entry(u,v)).subs(q,1+r)
        assert s.expand(K.subs(r,0)-s.expand(f**u).coeff(Y,v))==0
        assert s.expand(s.diff(K,r).subs(r,0)-s.expand(W).coeff(Y,v))==0
        count+=1
print(count,'entry identities through r^1')
count=0
for m in range(1,5):
    for U in itertools.combinations(range(6),m):
        for V in itertools.combinations(range(11),m):
            clear(*xcoeff(U,V));count+=1
print(count,'minor local bounds and r^1 checks')
