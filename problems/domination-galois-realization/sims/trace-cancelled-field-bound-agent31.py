#!/usr/bin/env python3
"""Exact rational interval certificate for the trace-cancelled residual inequalities."""
from fractions import Fraction as F

class I:
    def __init__(self,l,h=None):self.l=F(l);self.h=F(l if h is None else h);assert self.l<=self.h
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+I(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):b=I(b)
        z=[x*y for x in (a.l,a.h) for y in (b.l,b.h)];return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):b=I(b)
        assert b.l>0 or b.h<0
        return a*I(1/b.h,1/b.l)

def rawlog(u,n=32):
    assert 1<=u<=2
    t=(u-1)/(u+1);p=t;v=F(0)
    for j in range(n):v+=2*p/(2*j+1);p*=t*t
    return I(v,v+2*p/((2*n+1)*(1-t*t)))
L2=rawlog(F(2))
def log(x):
    x=F(x);assert x>0;k=0
    while x<1:x*=2;k-=1
    while x>2:x/=2;k+=1
    return rawlog(x)+k*L2

def pos(name,z):
    assert z.l>0,(name,float(z.l),float(z.h));print(name, 'positive; lower interval endpoint',float(z.l))

def R(l,x):
    return F(((x+1)**l+x**(l-1))*(x+2)**(l-2),(x*x+3*x+1)**(l-1))

l=log(F(64,55))/log(F(9,5));j=log(F(56,55));k=log(F(3072,3025));k1=log(F(27,25))
pos('lambda<1/2',F(1,2)-l);pos('lambda<3/8',F(3,8)-l);pos('K worst kappa=k',l*k1-k)
for a in (3,4):pos(f'high leaf {a}',l*log(R(a,1))-log(R(a,6)))
pos('high leaf l>=5',l*log(R(5,1))-4*j)
pos('isolated core',l*log(F(17,15))-j)
pos('edge block',l*log(F(13,12))-2*j+k)
pos('P3 block',l*log(F(6,5))-3*j+k)
for a in (3,4,5):
    C=F(2**a+1)+F(a,2);C*=F(3**(a-2),5**(a-1));pos(f'star core l={a}',l*log(C)-(a+1)*j+k)
pos('star core base l=6',l*log(R(6,1))-7*j+k)
pos('star core slope l>=6',l*log(R(6,1))-4*j)
# For all half-integers w, derivative signs outside [-5,0] reduce the test to these eleven.
for h in range(-10,1):
    w=F(h,2);v=136;z=(log(w*w+v)-l*log((w-5)**2+v))/2-log(6)+k-l*k1
    pos(f'quadratic imaginary v^2=136,w={w}',z)
print('PASS: all finite interval obligations')
