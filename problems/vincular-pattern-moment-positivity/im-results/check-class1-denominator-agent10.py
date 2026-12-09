#!/usr/bin/env python3
"""Exact rational interval certificate for the near-one denominator test."""
from fractions import Fraction as F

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

def certify(k,J):
    leaves=nodes=depth=0;worst=None
    stack=[(F(0),F(1),F(0),F(1),0)]
    while stack:
        a,b,c,d,dep=stack.pop();nodes+=1
        delta=I(a,b)/50; q=1-delta;v=1+I(c,d);u=k-delta*v
        S=[I(0)]+[sum((q**i for i in range(j)),I(0)) for j in range(1,J+1)]
        R={}
        for j in range(1,J+1):
            for i in range(J-j+1):
                den=1+S[j]*q**i*u
                for l in range(1,j+1):den=den*S[l]*(delta+q**(l+i)*u)
                R[j,i]=q**(j*(j+1)//2)/den
        E=[I(1)]
        for j in range(1,J+1):E.append(sum(((-1)**(l+1)*R[l,j-l]*E[j-l] for l in range(1,j+1)),I(0)))
        if E[J].b<0:
            leaves+=1;depth=max(dep,depth);worst=E[J].b if worst is None else max(worst,E[J].b);continue
        assert dep<30,(k,a,b,c,d,E[J].b)
        if dep%2==0:
            m=(a+b)/2;stack.extend([(a,m,c,d,dep+1),(m,b,c,d,dep+1)])
        else:
            m=(c+d)/2;stack.extend([(a,b,c,m,dep+1),(a,b,m,d,dep+1)])
    print('PASS k',k,'J',J,'leaves',leaves,'visits',nodes,'depth',depth,'max upper',float(worst),flush=True)

certify(1,4)
certify(2,3)
u=F(74,25);assert 1+2*u-F(49,50)**2*u*u<0 and 2-2*F(49,50)**2*u<0
print('PASS all k>=3')
