#!/usr/bin/env python3
"""Exact finite graded certificate for Agent 98's mod-8 theorem; no dependencies."""
from collections import defaultdict
from math import comb

def mul1(p,q,mod):
    r=defaultdict(int)
    for i,a in p.items():
        for j,b in q.items(): r[i+j]=(r[i+j]+a*b)%mod
    return {i:a for i,a in r.items() if a}

def pow1(p,n,mod):
    r={0:1}
    for _ in range(n): r=mul1(r,p,mod)
    return r

def solve(A,b,mod):
    A=[list(row)+[x] for row,x in zip(A,b)]
    n=len(A)
    for k in range(n):
        p=next(i for i in range(k,n) if A[i][k]%2)
        A[k],A[p]=A[p],A[k]
        q=pow(A[k][k],-1,mod)
        A[k]=[q*x%mod for x in A[k]]
        for i in range(n):
            if i!=k:
                q=A[i][k]
                A[i]=[(a-q*b)%mod for a,b in zip(A[i],A[k])]
    return [row[-1] for row in A]

def power_sum(n,mod):
    p0,p1={0:2},{0:1}
    if n==0: return p0
    for _ in range(2,n+1):
        p=defaultdict(int,p1)
        for j,v in p0.items(): p[j+1]=(p[j+1]-v)%mod
        p0,p1=p1,dict(p)
    return p1

def action(i,j,mod):
    p=defaultdict(int)
    for h in range(i+1):
        for t,v in power_sum(j+h,mod).items():
            p[t]=(p[t]+comb(i,h)*v)%mod
    p[j]=(p[j]-3)%mod
    return p

def make(k,cls):
    mod=2**k
    e=2**(k-1)
    aw,bw=2*e,3*e
    ap={j:comb(e,j)*(-3)**j%mod for j in range(e+1)}
    bp={e+j:comb(e//2,j)*(-4)**j%mod for j in range(e//2+1)}
    basis=sorted((i+2*j,i,j) for i in range(2*e) for j in range(2*e)
                 if (i<e or j<e) and (i+2*j)%4==cls)
    n=len(basis)
    M=[[{} for _ in basis] for _ in basis]
    for c,(m,i,j) in enumerate(basis):
        cs,cols=[],[]
        for z,(deg,I,J) in enumerate(basis):
            if deg>m: break
            for u in range((m-deg)//aw+1):
                v,rem=divmod(m-deg-aw*u,bw)
                if rem: continue
                p=mul1(pow1(ap,u,mod),pow1(bp,v,mod),mod)
                cs.append((z,u,v))
                cols.append({J+t:x for t,x in p.items()})
        assert len(cs)==m//2+1
        A=[[p.get(t,0) for p in cols] for t in range(m//2+1)]
        h=action(i,j,mod)
        coeff=solve(A,[h.get(t,0) for t in range(m//2+1)],mod)
        for (z,u,v),x in zip(cs,coeff):
            if x: M[z][c][u,v]=x
    return basis,M,mod

def add(p,q,mod,c=1):
    r=defaultdict(int,p)
    for k,v in q.items(): r[k]=(r[k]+c*v)%mod
    return {k:v%mod for k,v in r.items() if v%mod}

def mul(p,q,mod):
    r=defaultdict(int)
    for (i,j),a in p.items():
        for (u,v),b in q.items(): r[i+u,j+v]=(r[i+u,j+v]+a*b)%mod
    return {k:v for k,v in r.items() if v}

def eliminate(M,D,C,mod,V=None):
    pivots=[]
    while True:
        n=len(M)
        piv=next(((i,j) for i in range(n) for j in range(n)
                  if M[i][j].get((0,0),0)%2),None)
        if piv is None: return M,D,C,pivots,V
        i,j=piv
        assert D[i]==C[j] and len(M[i][j])==1
        p=pow(M[i][j][0,0],-1,mod)
        pivots.append(D[i])
        if V is not None:
            for l in range(n):
                if l!=j:
                    for h in range(len(V)):
                        V[h][l]=add(V[h][l],mul(V[h][j],M[i][l],mod),mod,-p)
            V=[[v for l,v in enumerate(row) if l!=j] for row in V]
        for h in range(n):
            if h!=i and M[h][j]:
                for l in range(n):
                    if l!=j:
                        M[h][l]=add(M[h][l],mul(M[h][j],M[i][l],mod),mod,-p)
        M=[[v for l,v in enumerate(row) if l!=j]
           for h,row in enumerate(M) if h!=i]
        D.pop(i); C.pop(j)

def half(M):
    assert all(v%2==0 for row in M for p in row for v in p.values())
    return [[{k:v//2 for k,v in p.items() if v//2} for p in row] for row in M]

def token(s):
    if s=="0": return {}
    if s[-1] in "ab":
        return {(1,0) if s[-1]=="a" else (0,1):int(s[:-1] or "1")}
    return {(0,0):int(s)}

def graded_certificate():
    basis,M,mod=make(3,3)
    D=[x[0] for x in basis]; C=D[:]
    for expected in ([3,7,11,15],[7,11],[3,7,7,11,11,15]):
        M,D,C,pivots,_=eliminate(M,D,C,mod)
        assert pivots==expected
        if mod>2: M=half(M); mod//=2
    assert not M
    basis,M,mod=make(3,1)
    D=[x[0] for x in basis]; C=D[:]
    V=[[{(0,0):1} if i==j else {} for j in range(len(basis))]
       for i in range(len(basis))]
    M,D,C,pivots,V=eliminate(M,D,C,mod,V)
    assert pivots==[5,9,9,13]
    assert D==C==[1,5,5,9,9,13,13,17]
    M=half(M)
    expected=[
        "0 0 0 0 2a 3b b 0",
        "0 2 2 0 0 0 2a b",
        "0 2 0 0 0 0 0 3b",
        "0 0 0 0 2 0 0 2a",
        "0 0 0 2 0 0 0 0",
        "0 0 0 0 0 2 2 0",
        "0 0 0 0 0 2 0 0",
        "0 0 0 0 0 0 0 0"]
    assert M==[[token(x) for x in row.split()] for row in expected]
    for col,monomial in [(0,(1,1,0)),(1,(5,3,1))]:
        for i,b in enumerate(basis):
            assert {k:v%2 for k,v in V[i][col].items() if v%2}==(
                {(0,0):1} if b==monomial else {})
    print("Both graded mod-8 certificates and surviving domain generators: PASS")

def literal_profile(m,k=3):
    d=(m+1)//2; mod=2**k
    def a(i,j):
        return (comb(j,i) if i<=j else 0)+(comb(m-j,m-i) if i>=j else 0)
    A=[[(a(i,j)+a(i,m-j)-(3 if i==j else 0))%mod
        for j in range(d)] for i in range(d)]
    n=d; counts=[]
    for _ in range(k):
        p=0
        while p<n:
            piv=next(((i,j) for i in range(p,n) for j in range(p,n)
                      if A[i][j]&1),None)
            if piv is None: break
            i,j=piv
            A[p],A[i]=A[i],A[p]
            if j!=p:
                for row in A: row[p],row[j]=row[j],row[p]
            fac=pow(A[p][p],-1,mod)
            for i in range(p+1,n):
                z=A[i][p]*fac%mod
                if z:
                    for j in range(p+1,n): A[i][j]=(A[i][j]-z*A[p][j])%mod
            p+=1
        counts.append(p)
        A=[[x//2 for x in row[p:]] for row in A[p:]]
        n-=p; mod//=2
    return counts+[n]

def f(m,j):
    return sum((m-j-12*v)%8==0 for v in range((m-j)//12+1))

def predicted(m):
    F=lambda j:f(m,j)
    if m%4==3:
        return [F(3)+F(7)+F(11)+F(15),F(7)+F(11),
                F(3)+2*F(7)+2*F(11)+F(15),0]
    return [F(5)+2*F(9)+F(13),F(13)+F(17),
            2*F(9)+F(13)+2*F(5)-F(17),F(1)+F(17)]

if __name__=="__main__":
    graded_certificate()
    for m in range(1,202,2):
        actual=literal_profile(m)
        assert actual==predicted(m),(m,actual,predicted(m))
    print("Independent literal reversal-block Smith profiles, every odd m <= 201: PASS")
