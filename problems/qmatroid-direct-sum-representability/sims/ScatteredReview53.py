#!/usr/bin/env python3
"""Independent rank and exact moment checks for A37 and A53."""
from itertools import product
from fractions import Fraction
from math import prod

def mult(a,b,p,mod):
    z=[0]*9
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]=(z[i+j]+x*y)%p
    for i in range(8,4,-1):
        for j,c in enumerate(mod): z[i-5+j]=(z[i-5+j]-z[i]*c)%p
    return tuple(z[:5])

def rank(mat,p):
    a=[list(row) for row in mat]; r=0
    for j in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][j]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]
        v=pow(a[r][j],-1,p); a[r]=[(v*x)%p for x in a[r]]
        for k in range(r+1,len(a)):
            v=a[k][j]; a[k]=[(x-v*y)%p for x,y in zip(a[k],a[r])]
        r+=1
        if r==len(a): break
    return r

def verify(p,mod,rows):
    scalars=list(product(range(p),repeat=5)); one=(1,0,0,0,0)
    for a in scalars[1:]: assert any(mult(a,b,p,mod)==one for b in scalars[1:]),(p,a)
    assert rank(rows,p)==7
    n=0
    for a in scalars:
        if not any(a[1:]): continue
        scaled=[sum((mult(a,row[i:i+5],p,mod) for i in range(0,15,5)),()) for row in rows]
        assert rank(rows+scaled,p)==14,(p,a)
        n+=1
    print('field',p,'nonzero inverse checks',p**5-1,'scalar rank checks',n)

binary=[tuple((v>>j)&1 for j in range(15)) for v in [1,32,1024,16882,28885,535,28339]]
ternary=[tuple(map(int,s.replace(' ',''))) for s in ['00112 21221 10102','22121 11102 21111','11112 12010 01010','20021 22202 20000','10022 22202 21100','01222 10201 00001','12011 22220 00210']]
verify(2,[1,0,1,0,0],binary)
verify(3,[1,2,0,0,0],ternary)

def moment(q):
    L=1+q**5+q**10; G=1+q+2*q*q+2*q**3+2*q**4+q**5+q**6; B=L*G
    T=sum(q**i for i in range(5)); H=sum(q**i for i in range(4)); J=sum(q**i for i in range(3)); G42=1+q+2*q*q+q**3+q**4
    D=B*(B-G); R=B*(q+1)*(H-1); S=B*(G-1)-R; A=B*(L-1)*T*(q-1)
    C3=R*(J-2); C4=R*J*(H-q-1)+S*(G42-2)+A
    C5=R*(B-J-J*(H-q-1))+S*H*(H-J)+D*H**2-(q+1)*(2*D+A)
    C6=B*(B-1)*(B-2)-C3-C4-C5
    assert min(C3,C4,C5,C6)>=0
    p=lambda j:prod(Fraction(q**(7-i)-1,q**(15-i)-1) for i in range(j))
    val=1-B*p(2)+Fraction(5,12)*(R*p(3)+(D+S)*p(4))-sum(C*p(j) for C,j in zip([C3,C4,C5,C6],range(3,7)))/12
    if q>=3: assert val>0
    print('q',q,'cubic lower bound',float(val))
for q in range(2,11): moment(q)
