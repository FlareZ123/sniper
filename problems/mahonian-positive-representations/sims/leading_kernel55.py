"""Exact covariance and integer ellipsoid census for the length-three leading kernel.
Requires numpy, sympy. Run beside q30_certificates.txt to compare the verified open cores.
"""
import itertools as it
import sympy as s
import numpy as np
from math import factorial,isqrt
from pathlib import Path

def f(a,b):
    x,xp=a;y,yp=b
    return np.array([x<y,x>y,xp<x<y,y<xp<x,xp<y<x,yp<y<x,x<yp<y,yp<x<y],dtype=np.int64)

mu=s.Matrix([s.Rational(1,2)]*2+[s.Rational(1,6)]*6)
M=s.zeros(8)
for lag in (-1,0,1):
    a=(0,1);b=(0,1) if lag==0 else ((1,2) if lag==1 else (2,0))
    n=6 if lag==0 else 7
    Y=(n-4,n-3);Z=(n-2,n-1)
    Q=np.zeros((8,8),dtype=np.int64)
    for p in it.permutations(range(n)):
        X=tuple(p[i] for i in a);Xp=tuple(p[i] for i in b);y=tuple(p[i] for i in Y);z=tuple(p[i] for i in Z)
        A=f(X,y);B=f(y,X);Ap=f(Xp,z);Bp=f(z,Xp)
        Q+=2*np.outer(A,Ap)+2*np.outer(B,Bp)+np.outer(A,Bp)+np.outer(B,Ap)
    M+=(s.Matrix(Q.tolist())/factorial(n)-6*mu*mu.T)/6
M=(M+M.T)/2
assert M*s.Matrix([1,1]+[0]*6)==s.zeros(8,1)
V=M[1:,1:]*720
expected=s.Matrix([[20,-10,10,0,10,-10,0],[-10,12,0,-2,-2,7,0],[10,0,12,-2,7,-2,0],[0,-2,-2,4,0,0,0],[10,-2,7,0,12,0,-2],[-10,7,-2,0,0,12,-2],[0,0,0,0,-2,-2,4]])
assert V==expected
assert [V[:i,:i].det() for i in range(1,8)]==[20,140,480,1600,8800,22800,72000]
bounds=[isqrt(int(20*V.inv()[i,i])) for i in range(7)]
assert bounds==[4,2,2,2,2,2,2]
A=np.array(V,dtype=np.int64)
sol=[]
for v in it.product(*(range(-b,b+1) for b in bounds)):
    x=np.array(v,dtype=np.int64)
    if int(x@A@x)!=20:continue
    t,*q=v
    if sum(q)%3:continue
    pp=1-sum(q)//3
    if (pp-t)%2:continue
    p0=(pp-t)//2;p1=(pp+t)//2
    sol.append((p0,p1,*q))
assert len(sol)==58
surv=[]
for v in sol:
    p0,p1,d0,d1,e,g0,g1,f0=v
    pure=(p0,p1+d1+g0)
    if any(x<0 or x>1 for x in pure):continue
    if any(not 0<=pure[a]+pure[b]+2*(p0+d0*a+g1*b if low else p1+d1*a+g0*b)<=4 for low,a,b in it.product(range(2),repeat=3)):continue
    surv.append(v)
assert len(surv)==34

def lead(k):
    t=lambda g,i,j:k[6+9*g+3*i+j]
    return (t(0,1,1),t(1,2,0),t(0,0,1)-t(0,1,1),t(1,1,0)-t(1,2,0),t(0,2,1)-t(0,1,1)+t(1,0,0)-t(1,2,0),t(1,2,1)-t(1,2,0),t(0,1,2)-t(0,1,1),t(0,1,0)-t(0,1,1)+t(1,2,2)-t(1,2,0))
cert=Path(__file__).with_name('q30_certificates.txt')
if cert.exists():
    alpha='0123456789abcdefghijklmnopqrstuv'
    ks=[[alpha.index(c)-8 for c in l.split()[0]] for l in cert.read_text().splitlines() if l.strip()]
    assert len(ks)==91
    known={lead(z) for k in ks for z in (k,k[:6]+k[6:][::-1])}
    assert set(surv)==known
    print('PASS exact equality of 34 leading kernels with 91 verified Q30 keys and complements')
else:
    print('Q30 certificate not present locally; covariance and range census only')
print('PASS exact covariance matrix, 140625 vectors, 58 mean/variance solutions, 34 range survivors')
for v in sorted(surv):print(*v)
