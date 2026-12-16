#!/usr/bin/env python3
"""Exact GF(5) scalar-line template certificate; standard library only.

C,D,E have total degrees <=2,3,4; D^2=3CE, and C=0 implies
D=0 and E!=0. Quotient D by C times all affine linear forms.
The script enumerates every quotient representative and every free E,
using exact modular Gaussian elimination; no graph-map census is claimed.
"""
from itertools import product

P=5

def basis(n,d):
    return [e for e in product(range(d+1),repeat=n) if sum(e)<=d]

def value(e,x):
    a=1
    for k,t in zip(e,x): a=a*pow(t,k,P)%P
    return a

def evaluation(X,B):
    return [[value(e,x) for e in B] for x in X]

def mv(A,x):
    return [sum(a*b for a,b in zip(row,x))%P for row in A]

def rref(A,ncols):
    A=[row[:] for row in A]; piv=[]
    for j in range(ncols):
        k=len(piv)
        z=next((i for i in range(k,len(A)) if A[i][j]%P),None)
        if z is None: continue
        A[k],A[z]=A[z],A[k]
        inv=pow(A[k][j]%P,-1,P)
        A[k]=[v*inv%P for v in A[k]]
        for i in range(len(A)):
            if i==k: continue
            a=A[i][j]%P
            if a: A[i]=[(v-a*w)%P for v,w in zip(A[i],A[k])]
        piv.append(j)
        if len(piv)==len(A): break
    return A,piv

def null(A,ncols):
    R,piv=rref(A,ncols)
    out=[]
    for j in range(ncols):
        if j in piv: continue
        v=[0]*ncols;v[j]=1
        for i,k in enumerate(piv):v[k]=-R[i][j]%P
        out.append(v)
    return out

def rankcols(cols):
    return len(rref([list(row) for row in zip(*cols)],len(cols))[1])

def combos(cols,n):
    for a in product(range(P),repeat=len(cols)):
        yield a,[sum(c*v for c,v in zip(a,row))%P for row in zip(*cols)] if cols else [0]*n

def certificate(name,n,cfn,expected,extra_checks=False):
    X=list(product(range(P),repeat=n)); B1=basis(n,1);B3=basis(n,3);B4=basis(n,4)
    M1=evaluation(X,B1); M3=evaluation(X,B3);M4=evaluation(X,B4)
    C=[cfn(*x)%P for x in X]; Z=[i for i,c in enumerate(C) if c==0]; N=[i for i,c in enumerate(C) if c]
    Dnull=null([M3[i] for i in Z],len(B3))
    CL=[[C[i]*M1[i][j]%P for i in range(len(X))] for j in range(len(B1))]
    assert rankcols(CL)==len(B1)
    cols=CL[:];Q=[];Qpoly=[]
    for v in Dnull:
        w=mv(M3,v)
        if rankcols(cols+[w])>len(cols):
            cols.append(w);Q.append(w);Qpoly.append(v)
    assert len(cols)==len(Dnull)
    T=[M4[i] for i in N]; nr=len(T); nc=len(B4)
    R,piv=rref([row+[int(i==j) for j in range(nr)] for i,row in enumerate(T)],nc)
    S=[row[nc:] for row in R]
    Enull=null(T,nc)
    Ezero=[[mv([M4[i]],v)[0] for i in Z] for v in Enull]
    corrections=[w for a,w in combos(Ezero,len(Z))]
    inv=[pow(3*C[i]%P,-1,P) for i in N]
    compatible=0;good=0;good_list=[];good_extensions=0
    for a,d in combos(Q,len(X)):
        rhs=[d[i]**2*v%P for i,v in zip(N,inv)]
        y=mv(S,rhs)
        if any(y[len(piv):]):continue
        compatible+=1
        e=[0]*nc
        for i,k in enumerate(piv):e[k]=y[i]
        ez=mv([M4[i] for i in Z],e)
        count=sum(all((v+w)%P for v,w in zip(ez,cor)) for cor in corrections)
        if count:
            good+=1;good_extensions+=count;good_list.append(a)
    got=(len(Z),len(Dnull),len(Q),len(Enull),compatible,good,good_extensions)
    assert got==expected,(name,got,expected)
    print(name,got)
    if extra_checks:
        print('  quotient basis:',[[ (e,c) for e,c in zip(B3,v) if c] for v in Qpoly])
        print('  nonzero admissible quotient tuples:',good_list)
    return got

# First verify the scalar permutation criterion directly, including zero C.
for C,D,E in product(range(P),repeat=3):
    pp=len({(C*t**3+D*t*t+E*t)%P for t in range(P)})==P
    assert pp==(D*D%P==3*C*E%P and (C!=0 or E!=0))
# A degree<=4 representative of every permutation has quartic coefficient 0.
for A,B,C,D,E in product(range(P),repeat=5):
    if len({(A*t**4+B*t**3+C*t*t+D*t+E)%P for t in range(P)})==P:
        assert A==0

# (number of zeros, dim D vanishing, quotient dim, free E dim,
#  compatible quotient count, admissible quotient count, total admissible E)
for c in range(P):
    z=25 if c==0 else (30 if c in (1,4) else 20)
    ex=(z,5,1,0,5,4,4) if c==0 else (z,4,0,0,1,0,0)
    certificate('ternary '+str(c),3,lambda x,y,z,c=c:x*x+y*y+z*z+c,ex)
for b in (1,2):
    certificate('rank2 radical '+str(b),3,lambda x,y,z,b=b:x*x+b*y*y+z,(25,4,0,0,1,0,0))
certificate('split homogeneous',2,lambda x,y:x*y,(9,3,0,2,1,1,12))
certificate('split shifted',2,lambda x,y:x*y-1,(4,6,3,0,13,12,12),True)
certificate('anisotropic homogeneous',2,lambda x,y:x*x+2*y*y,(1,9,6,0,49,48,48))
certificate('anisotropic shifted',2,lambda x,y:x*x+2*y*y-1,(6,4,1,0,5,4,4),True)

# Explicit rank-three exceptional residual and its unique E polynomial.
for x,y,z in product(range(P),repeat=3):
    C=(x*x+y*y+z*z)%P;D=x*y*z%P
    E=(4+x**4+y**4+z**4+4*(x*x*y*y+x*x*z*z+y*y*z*z))%P
    assert D*D%P==3*C*E%P
    if C==0:assert E!=0
print('PASS: all exact scalar-line certificates')
