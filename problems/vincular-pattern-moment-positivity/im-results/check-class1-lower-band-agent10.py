#!/usr/bin/env python3
"""Exact small-denominator and uniform large-denominator certificates."""
from fractions import Fraction as F
from math import gcd
class I:
    def __init__(self,a,b=None):self.a=F(a);self.b=F(a if b is None else b);assert self.a<=self.b
    def __add__(x,y):
        y=y if isinstance(y,I) else I(y);return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        y=y if isinstance(y,I) else I(y);z=[a*b for a in (x.a,x.b) for b in (y.a,y.b)];return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=y if isinstance(y,I) else I(y);assert y.a>0;return x*I(1/y.b,1/y.a)
    def __pow__(x,n):
        assert n>=0 and x.a>=0;return I(x.a**n,x.b**n)

def certify(q,lo,hi,J=12):
    leaves=nodes=depth=mx=0;stack=[(lo,hi,0)];Q=[F(1)]
    for j in range(1,J+1):Q.append(Q[-1]*(1-q**j))
    while stack:
        a,b,d=stack.pop();nodes+=1;x=I(a,b);E=[I(1)];ok=False
        for j in range(1,J+1):
            v=I(0)
            for k in range(1,j+1):
                t=q**(j-k)*x;den=Q[k]*(1+(1-q**k)*t)
                for l in range(1,k+1):den=den*(1+q**l*t)
                R=I(q**(k*(k+1)//2))/den
                v+=(-1)**(k+1)*R*E[j-k]
            E.append(v)
            if v.b<0:
                leaves+=1;depth=max(d,depth);mx=max(mx,j);ok=True;break
        if ok:continue
        assert d<20,(q,a,b,d)
        mid=(a+b)/2;stack.extend([(a,mid,d+1),(mid,b,d+1)])
    print('PASS q',q,'x',lo,hi,'leaves',leaves,'visits',nodes,'depth',depth,'maxJ',mx,flush=True)

x=F(52,3);assert 1+F(3,4)*x-F(4,81)*x*x<0 and F(3,4)-F(8,81)*x<0
count=0
for b in range(2,19):
    for a in range(1,b):
        q=F(a,b)
        if gcd(a,b)>1 or not F(1,2)<q<F(2,3) or q==F(3,5):continue
        x=b-1-q
        if 1+(1-q*q)*x-q*q*(1-q)**2*x*x<0:count+=1
        else:certify(q,x,F(b-1))
print('PASS',count,'finite E2 cases')
certify(F(3,5),F(101,25),F(22,5),12)
