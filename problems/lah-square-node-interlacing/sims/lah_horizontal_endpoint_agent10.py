#!/usr/bin/env python3
"""Rational endpoint bounds for the horizontal-saddle Lah window."""
from fractions import Fraction as F
from math import factorial

def iv(x,y=None):
    if isinstance(x,tuple): return x
    return (F(x), F(x if y is None else y))

def add(a,b):
    a,b=iv(a),iv(b)
    return (a[0]+b[0],a[1]+b[1])

def neg(a):
    a=iv(a)
    return (-a[1],-a[0])

def sub(a,b):
    return add(a,neg(b))

def mul(a,b):
    a,b=iv(a),iv(b)
    v=[x*y for x in a for y in b]
    return (min(v),max(v))

def div(a,b):
    b=iv(b)
    assert b[0]*b[1]>0
    return mul(a,(1/b[1],1/b[0]))

def sq(a):
    a=iv(a)
    assert a[0]>=0
    return (a[0]**2,a[1]**2)

def alt(x,fun,terms=24):
    assert 0<=x<=1
    if fun=='sin':
        term=lambda k:(-1)**k*x**(2*k+1)/factorial(2*k+1)
    elif fun=='cos':
        term=lambda k:(-1)**k*x**(2*k)/factorial(2*k)
    elif fun=='atan':
        term=lambda k:(-1)**k*x**(2*k+1)/(2*k+1)
    else:
        raise ValueError(fun)
    s=sum(term(k) for k in range(terms))
    return (min(s,s+term(terms)),max(s,s+term(terms)))

def hyp(x,kind,terms=24):
    assert 0<=x<=1
    p=1 if kind=='sinh' else 0
    s=sum(x**(2*k+p)/factorial(2*k+p) for k in range(terms))
    t=x**(2*terms+p)/factorial(2*terms+p)
    ratio=x*x/((2*terms+p+1)*(2*terms+p+2))
    assert ratio<1
    return (s,s+t/(1-ratio))

def fun(x,name):
    x=iv(x)
    f=(lambda x:alt(x,name)) if name in ['sin','cos','atan'] else (lambda x:hyp(x,name))
    if name=='cos':
        return (f(x[1])[0],f(x[0])[1])
    return (f(x[0])[0],f(x[1])[1])

sin=lambda x:fun(x,'sin')
cos=lambda x:fun(x,'cos')
sinh=lambda x:fun(x,'sinh')
cosh=lambda x:fun(x,'cosh')
atan=lambda x:fun(x,'atan')

def main():
    a=F(17,50)
    assert a-a**3/6>F(1,3)
    lo,hi=F(74228,100000),F(74229,100000)
    k=mul(mul(sin(a),cos(a)),div(cosh(a),sinh(a)))
    h=lambda x:mul(mul(div(sin(x),cos(x)),sinh(x)),cosh(x))
    assert h(lo)[1]<k[0] and k[1]<h(hi)[0]
    x=iv(lo,hi)
    lam=div(mul(sinh(x),cosh(x)),mul(mul(2,cos(x)),mul(cosh(a),add(sq(sinh(x)),sq(sin(a))))))
    z=div(mul(sinh(x),cos(a)),mul(cosh(x),sin(a)))
    assert z[0]>1
    # pi/2-Phi = atan(1/z) - 2*lambda*cos(x)*sinh(a).
    deficit=sub(atan(div(1,z)),mul(mul(2,lam),mul(cos(x),sinh(a))))
    assert F(87,100)<lam[0]<=lam[1]<F(871,1000)
    assert F(6677,100000)<deficit[0]<=deficit[1]<F(6682,100000)
    assert deficit[1]<F(43,2000)*F(314,100)
    print("PASS exact Fraction endpoint, lambda in (0.870,0.871), 2Phi/pi > 0.957")
if __name__=="__main__":
    main()
