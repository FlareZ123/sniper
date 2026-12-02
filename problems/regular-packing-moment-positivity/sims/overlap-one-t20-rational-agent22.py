#!/usr/bin/env python3
"""Exact all-n rational insertion certificates and first-insertion contour check."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import factorial

def cmul(x, y):
    a,b=x; c,d=y
    return a*c-3*b*d, a*d+b*c

def cpowlin(a,b,k):
    p=[(F(1),F(0))]
    for _ in range(k):
        q=[(F(0),F(0)) for _ in range(len(p)+1)]
        for j,c in enumerate(p):
            for i,z in enumerate((a,b)):
                x,y=cmul(c,z);u,v=q[j+i];q[j+i]=u+x,v+y
        p=q
    return p

def first_insertion():
    C=(F(1,2),F(1,6))
    for k in range(13):
        minus=cpowlin(C,(-C[0],-C[1]),k+1)
        plus=cpowlin(C,(1-C[0],-C[1]),k+1)
        H=[((p[0]-m[0])/3+p[1]+m[1])/(k+1) for p,m in zip(plus,minus)]
        for n in range(15):
            actual=sum(v/F(3*n+2+j) for j,v in enumerate(H))
            expected=F(factorial(3*n+1),factorial(3*n+k+3))*sum(F(factorial(3*j+1+k),factorial(3*j+1)) for j in range(n+1))
            assert actual==expected,(k,n,actual,expected)
    print('first-insertion primitive: 195 exact moments PASS')

def add(p,q,sign=1):
    z=p.copy()
    for k,c in q.items():
        a=z.get(k,0)+sign*c
        if a:z[k]=a
        elif k in z:del z[k]
    return z

def mul(p,q):
    z=defaultdict(int)
    for k,c in p.items():
        for l,d in q.items():z[tuple(a+b for a,b in zip(k,l))]+=c*d
    return {k:v for k,v in z.items() if v}

def divlinear(p,i,j):
    # exact division by (c_j-c_i), leading term c_j
    p=p.copy();q={}
    for e in range(max(k[j] for k in p),0,-1):
        for k in [k for k in p if k[j]==e]:
            v=p.pop(k); l=list(k);l[j]-=1;l=tuple(l);q[l]=v
            z=list(l);z[i]+=1;z=tuple(z)
            b=p.get(z,0)+v
            if b:p[z]=b
            elif z in p:del p[z]
    assert not p,p
    return q

def cert(m):
    n=m+1;N=n+1;zero=(0,)*N;one={zero:1}
    def mon(*ids,coef=1):
        k=[0]*N
        for i in ids:k[i]+=1
        return {tuple(k):coef}
    def prod(xs):
        p=one
        for q in xs:p=mul(p,q)
        return p
    R={(i,j):(add(mon(i),mon(n,j)),add(add(mon(i,i),add(mon(i,j),mon(n,i,j,coef=3))),add(add(mon(j,j),mon(n,j,j,coef=3)),mon(n,n,j,j,coef=3)))) for i in range(n) for j in range(n) if i!=j}
    p={}
    for j in range(n):
        z=prod([R[i,j][0] for i in range(n) if i!=j]+[R[i,k][1] for i in range(n) for k in range(n) if i!=k and k!=j]+[add(mon(k),mon(i),-1) for i,k in combinations(range(n),2) if i!=j and k!=j])
        p=add(p,z,(-1)**j)
    for i,j in combinations(range(n),2):p=divlinear(p,i,j)
    assert len(p)==[0,10,318,13568][m]
    assert min(p.values())==1
    print('rational insertion order',m,':',len(p),'strictly positive coefficients PASS')

if __name__=='__main__':
    first_insertion()
    for m in range(1,4):cert(m)
