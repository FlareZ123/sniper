#!/usr/bin/env python3
"""Exact rational interval certificate for D4-symmetric half-area optimizer.
All interval endpoints are integers on a fixed grid. No floating-point arithmetic
is used in any assertion. The analytic global-optimality argument is separate.
"""
from fractions import Fraction as Q
from math import isqrt, factorial
S=10**30

def floorq(q): return q.numerator//q.denominator
def ceilq(q): return -floorq(-q)

class I:
    __slots__=('l','u')
    def __init__(self,x=0,y=None):
        if isinstance(x,I): self.l,self.u=x.l,x.u;return
        self.l=floorq(Q(x)*S); self.u=ceilq(Q(x if y is None else y)*S)
        assert self.l<=self.u
    @classmethod
    def raw(cls,l,u):
        assert l<=u
        a=object.__new__(cls);a.l=l;a.u=u;return a
    def __add__(self,b):
        b=I(b);return I.raw(self.l+b.l,self.u+b.u)
    __radd__=__add__
    def __neg__(self):return I.raw(-self.u,-self.l)
    def __sub__(self,b):return self+-I(b)
    def __rsub__(self,b):return I(b)+-self
    def __mul__(self,b):
        b=I(b);a=[x*y for x in (self.l,self.u) for y in (b.l,b.u)]
        return I.raw(min(a)//S,-((-max(a))//S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=I(b);assert b.l*b.u>0
        a=[Q(x*S,y) for x in (self.l,self.u) for y in (b.l,b.u)]
        return I.raw(floorq(min(a)),ceilq(max(a)))
    def __rtruediv__(self,b):return I(b)/self
    def __pow__(self,n):
        assert n>=0 and int(n)==n
        if n==0:return I(1)
        if n==2:
            a,b=self.l,self.u
            l=0 if a<=0<=b else min(a*a,b*b)
            u=max(a*a,b*b)
            return I.raw(l//S,-((-u)//S))
        return self*(self**(n-1))
    def sqrt(self):
        assert self.l>=0
        return I.raw(isqrt(self.l*S),isqrt(self.u*S)+1)
    def lo(self):return Q(self.l,S)
    def hi(self):return Q(self.u,S)
    def __repr__(self):return f'[{self.lo()},{self.hi()}]'

# For x in [1/7,7], |z|<=3/4.
NLOG=100
LOGTAIL=2*Q(3,4)**(2*NLOG+1)/((2*NLOG+1)*(1-Q(3,4)**2))
LOGERR=I(-LOGTAIL,LOGTAIL)

def logpoint(x):
    x=I(x);assert x.lo()>=Q(1,7) and x.hi()<=7
    z=(x-1)/(x+1); z2=z*z; v=z; acc=I(0)
    for n in range(NLOG):
        acc+=v/(2*n+1);v*=z2
    return 2*acc+LOGERR

def log(x):
    x=I(x);a=logpoint(x.lo());b=logpoint(x.hi())
    return I.raw(a.l,b.u)

NEXP=65
EXPTAIL=Q(2**(NEXP+1),factorial(NEXP+1))/(1-Q(2,NEXP+2))
EXPERR=I(-EXPTAIL,EXPTAIL)

def exppoint(x):
    x=I(x);assert x.lo()>=-2 and x.hi()<=2
    v=I(1);acc=v
    for n in range(1,NEXP+1):
        v=v*x/n;acc+=v
    return acc+EXPERR

def exp(x):
    x=I(x);a=exppoint(x.lo());b=exppoint(x.hi())
    return I.raw(a.l,b.u)

def cosh(x):return (exp(x)+exp(-x))/2
def sinh(x):return (exp(x)-exp(-x))/2
def nu(k):return (I('0.25')-1/k).sqrt()

def matching(k,t):
    v=nu(k);z=-v*log(t)
    return v*sinh(z)/cosh(z)-t/k

def tau_bracket(k):
    a,b=Q('0.19'),Q('0.20')
    assert matching(k,I(a)).lo()>0 and matching(k,I(b)).hi()<0
    for _ in range(40):
        m=(a+b)/2; v=matching(k,I(m))
        if v.lo()>0:a=m
        elif v.hi()<0:b=m
        else:break
    return I(a,b)

def constants(k,t):
    v=nu(k);lt=log(t);C=t.sqrt()/cosh(v*lt)
    c=(1-t)/2-t*t/(2*k)
    return v,lt,C,c

def integral_power_from_tau(exponent,lt):
    return (1-exp(exponent*lt))/exponent

def area_probability(k,t):
    v,lt,C,c=constants(k,t)
    m=I('0.5')+v;n=I('0.5')-v
    J1=C/4*sum(integral_power_from_tau(q,lt) for q in (m-1,n-1,m,n))
    J2=C*C/4*(integral_power_from_tau(2*m-1,lt)-2*lt+integral_power_from_tau(2*n-1,lt))
    area=4/k*(c*t+t**3/(6*k)+J1-J2)
    p=I(Q(4,3))*((1-c)*t-t*t/4-t**3/(6*k)+J2/2)
    return area,p

def deriv_bound(k,t):
    v,lt,C,c=constants(k,t)
    s=I(0,t.hi())
    low=s*(1/k-c+s*s/(2*k))/(1+s*s).sqrt()
    cap=Q('0.04')
    assert low.lo()>-cap and low.hi()<cap, low
    m=I('0.5')+v;n=I('0.5')-v
    M=1000
    worst=Q(0)
    for j in range((t.lo()*M).__floor__(),M):
        s=I(Q(j,M),Q(j+1,M));ls=log(s)
        ym=exp(m*ls);yn=exp(n*ls)
        H=(1+s)/2-C*(ym+yn)/2
        Hp=I('0.5')-C*(m*ym+n*yn)/(2*s)
        hp=((1+s*s)*Hp-s*H)/(1+s*s).sqrt()
        worst=max(worst,-hp.lo(),hp.hi())
        assert hp.lo()>-cap and hp.hi()<cap, (j,hp)
    return worst

klo=I('4.4880048');khi=I('4.4880049')
tlo=tau_bracket(klo);thi=tau_bracket(khi)
alo,plo=area_probability(klo,tlo);ahi,phi=area_probability(khi,thi)
assert alo.lo()>Q(1,2) and ahi.hi()<Q(1,2),(alo,ahi)
k=I(klo.lo(),khi.hi());t=I(tlo.lo(),thi.hi())
assert t.lo()>Q('0.194') and t.hi()<Q('0.20')
a,p=area_probability(k,t)
assert p.lo()>Q('0.3458649673380191') and p.hi()<Q('0.3458650744545586'),p
worst=deriv_bound(k,t)
pi_upper=Q(22,7);pi_lower=Q(314159,100000)
assert pi_upper*Q('0.04')**2<Q('0.006')
assert 2/pi_lower-Q(1,2)<Q('0.137')
assert Q('0.371')**2>Q('0.137') and Q('0.078')**2>Q('0.006')
assert (Q('0.371')+Q('0.078'))/Q('2.5')<Q('0.18')
assert Q('2.5')**2<2*pi_lower
assert pi_upper/45<Q('0.265')**2
rem=Q('0.445')**2*(1/Q('0.194')-Q('0.194'))
neg=Q('4.48')*(1-pi_upper*Q('0.18')**2)/4
assert rem<neg,(rem,neg)
print('PASS: exact rational interval existence, probability and derivative certificates')
print('tau interval',t)
print('probability interval',p)
print('derivative upper bound',worst)
print('global energy margin',neg-rem)
