#!/usr/bin/env python3
"""Exact rational interval certificate for the M3-to-M4 p=6 cross-block Hessian."""
from fractions import Fraction as F
Q=10**40
def iroot(n,k):
    lo,hi=0,1
    while hi**k<=n: hi*=2
    while lo+1<hi:
        m=(lo+hi)//2
        if m**k<=n: lo=m
        else: hi=m
    return lo
def root_point(x,k=6):
    n=iroot((x.numerator*Q**k)//x.denominator,k)
    return F(n,Q),F(n+1,Q)
def root(x,k=6):
    return root_point(x[0],k)[0],root_point(x[1],k)[1]
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[1],-x[0])
def sub(x,y): return add(x,neg(y))
def mul(x,y):
    z=[a*b for a in x for b in y]
    return min(z),max(z)
def div(x,y):
    assert y[0]>0 or y[1]<0
    return mul(x,(1/y[1],1/y[0]))
def pw(x,n):
    if n==0:return (F(1),F(1))
    if n%2==0 and x[0]<0<x[1]:return (F(0),max(abs(x[0]),abs(x[1]))**n)
    z=[x[0]**n,x[1]**n]
    return min(z),max(z)
def const(x):return (F(x),F(x))
def det2(a,b,c,d):return sub(mul(a,d),mul(b,c))
def det3(M):
    return add(sub(mul(M[0][0],det2(M[1][1],M[1][2],M[2][1],M[2][2])),
                   mul(M[0][1],det2(M[1][0],M[1][2],M[2][0],M[2][2]))),
               mul(M[0][2],det2(M[1][0],M[1][1],M[2][0],M[2][1])))
t=(F(7319367597313100135,10**19),F(7319367597313100137,10**19))
R=(F(23048831565774246329871904050,10**28),
   F(23048831565774246337366703229,10**28))
one=const(1);two=const(2);three=const(3)
f=add(pw(t,6),two); omega=sub(one,t)
g=add(mul(two,pw(omega,6)),const(64)); s=sub(two,t)
rf=root(f);rg=root(g);rs=root(mul(three,pw(s,6)))
finv=div(one,pw(rf,5));ginv=div(one,pw(rg,5));sinv=div(one,pw(rs,5))
w=[mul(pw(t,4),finv),finv,finv]
ws=mul(pw(s,4),sinv)
wlo=mul(pw(omega,4),ginv);whi=mul(const(16),ginv)
wp=[wlo,wlo,whi]
H=[[const(0) for _ in range(3)] for __ in range(3)]
for i in range(3):H[i][i]=add(H[i][i],mul(sub(one,mul(two,R)),w[i]))
for i in range(3):
    for j in range(3):H[i][j]=sub(H[i][j],ws)
for (i,j),q in zip([(0,1),(0,2),(1,2)],wp):
    for a in (i,j):H[a][a]=add(H[a][a],mul(R,q))
    H[i][j]=add(H[i][j],mul(R,q));H[j][i]=add(H[j][i],mul(R,q))
v=[neg(t),one,one]
M=[[add(neg(H[i][j]),mul(v[i],v[j])) for j in range(3)] for i in range(3)]
leading=[M[0][0],det2(M[0][0],M[0][1],M[1][0],M[1][1]),det3(M)]
assert all(x[0]>0 for x in leading)
print('PASS: -H+vv^T positive definite by exact rational interval Sylvester test')
for k,x in enumerate(leading,1):
    print('leading principal minor',k,'lower bound >',float(x[0]))
