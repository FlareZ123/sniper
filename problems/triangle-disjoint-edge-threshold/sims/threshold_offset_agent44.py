#!/usr/bin/env python3
"""Independent exact rational enclosure of the finite-k threshold offset.
Uses the reviewed scalar characterization F=F_q=0, F_qq>1, the certified
r bracket, and the monotonicity of the decreasing cubic root.  All acceptance
checks use Fraction. Displayed floating-point values are diagnostic only.
"""
from fractions import Fraction as Q

class I:
    def __init__(self,l,h=None):
        self.l=Q(l); self.h=Q(l if h is None else h); assert self.l<=self.h
    def __add__(a,b):
        b=b if isinstance(b,I) else I(b); return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a): return I(-a.h,-a.l)
    def __sub__(a,b): return a+(-b if isinstance(b,I) else -I(b))
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        b=b if isinstance(b,I) else I(b); p=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=b if isinstance(b,I) else I(b); assert b.l*b.h>0
        return a*I(1/b.h,1/b.l)
    def __rtruediv__(a,b): return I(b)/a
    def square(a):
        return I(0,max(a.l*a.l,a.h*a.h)) if a.l<=0<=a.h else a*a
    def show(a): return (float(a.l),float(a.h))
    def round(a,den=10**35):
        return I(Q((a.l.numerator*den)//a.l.denominator,den),Q(-((-a.h.numerator*den)//a.h.denominator),den))

R0=Q('1.9651935073770075713985'); R1=Q('1.9651935073770075713987')
Q0=Q('0.43359378612547854254459270537135')
CAP=Q('0.44')

def pow_enclosure(x,r,sign,N=80):
    assert 0<x<1 and 1<r<2 and sign in (-1,1) and N%2==0
    v=Q(1); s=v
    for n in range(1,N+1):
        v*= (r-n+1)*sign*x/n
        s+=v
    vnext=v*(r-N)*sign*x/(N+1)
    if sign==1:
        assert vnext<0
        return I(s+vnext,s)
    assert vnext>0
    return I(s,s+x**(N+1)/(1-x))

def caps(q,r):
    x=1-2*q
    return (1/(8*pow_enclosure(x,r,1))).round(),(1/(8*pow_enclosure(x,r,-1))).round()

def red(a,q): return 3*a*(1-q-2*a*(1-a))

def root(q,u):
    l,h=q,CAP
    assert red(l,q)>u>red(h,q)
    for _ in range(150):
        m=(l+h)/2
        if red(m,q)>u: l=m
        else: h=m
    return I(l,h).round()

def a_interval_at_fixed_q(q,rlo,rhi):
    ul,_=caps(q,rhi); uh,_=caps(q,rlo)
    return I(root(q,uh.h).l,root(q,ul.l).h)

def log_point(z,N=80):
    assert z>0
    t=(z-1)/(z+1); t2=t*t; p=t; s=Q(0)
    for j in range(N):
        s+=2*p/(2*j+1); p*=t2
    err=2*abs(p)/((2*N+1)*(1-t2))
    return I(s-err,s+err)

def log(a):
    a=a if isinstance(a,I) else I(a)
    a=a.round()
    return I(log_point(a.l).l,log_point(a.h).h).round()

def main():
    r=I(R0,R1); q0=Q0
    u0,c0=caps(q0,R0); u1,c1=caps(q0,R1)
    U=I(u1.l,u0.h); C=I(c0.l,c1.h)
    a0=a_interval_at_fixed_q(q0,R0,R1); e=a0-q0
    b=1-a0; V_a=e.square()/b.square()+2*a0*e/b
    V_q=-2*a0*e/b
    A_a=3*(1-q0-4*a0+6*a0.square())
    a_q=(r*U/(1-q0)+3*a0)/A_a
    F_q=6*q0-3+3*(V_a*a_q+V_q)-r*U/(1-q0)+r*C/q0
    # F_q(q*,L)=0 and F_qq>1 throughout the admissible interval.
    delta=max(abs(F_q.l),abs(F_q.h)); assert delta<Q('1e-15')
    q=I(q0-delta,q0+delta).round()
    assert Q('.4335911')<q.l<q.h<Q('.4335964')
    # a_U strictly decreases with q and increases with r in the box.
    al=a_interval_at_fixed_q(q.h,R0,R0).l
    ah=a_interval_at_fixed_q(q.l,R1,R1).h
    a=I(al,ah); b=1-a; e=a-q
    assert e.l>0
    A=3*a*(1-q-2*a*b)
    V=a*e.square()/b
    B=1-3*q+3*q.square()+3*V-A
    A_a=3*(1-q-4*a+6*a.square())
    V_a=e.square()/b.square()+2*a*e/b
    alpha=-A_a/A; beta=(3*V_a-A_a)/B
    t=(beta/(alpha+beta)).round()
    assert 0<t.l<t.h<Q(1,2)
    h=t*log(2*(1-q))+(1-t)*log(2*q)
    assert h.h<0
    entropy=-t*log(t)-(1-t)*log(1-t)
    d=(log(2)-entropy)/h
    assert Q('-0.7598270')<d.l<d.h<Q('-0.7598268')
    for name,value in [('F_q(q0,L)',F_q),('q*',q),('a*',a),('alpha',alpha),('beta',beta),('t',t),('h',h),('offset',d)]:
        print(name,value.show())
    print('EXACT FINITE-K OFFSET ENCLOSURE PASS: -0.7598270 < d0 < -0.7598268')

if __name__=='__main__':main()
