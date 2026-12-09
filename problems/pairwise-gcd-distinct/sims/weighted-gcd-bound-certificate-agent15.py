#!/usr/bin/env python3
"""Exact rational certificate for the binary-prefix constant-weight construction.
No external libraries or floating-point decisions.
"""
from fractions import Fraction as Q
from dataclasses import dataclass

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __add__(self, other):
        if not isinstance(other,I): other=I(Q(other),Q(other))
        return I(self.lo+other.lo,self.hi+other.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,other): return self+-other
    def __mul__(self,other):
        x=Q(other)
        a,b=self.lo*x,self.hi*x
        return I(min(a,b),max(a,b))
    __rmul__=__mul__
    def __truediv__(self,other): return self*(1/Q(other))
    def inside(self,lo,hi):
        assert Q(lo)<self.lo<=self.hi<Q(hi),(lo,self,hi)
    def show(self,name):
        print(name,format(float(self.lo),'.12f'),format(float(self.hi),'.12f'))

def ln_unit(x):
    assert 1<=x<=2
    u=(x-1)/(x+1)
    m=30
    s=2*sum((u**(2*j+1)/Q(2*j+1) for j in range(m)),Q(0))
    rem=2*u**(2*m+1)/(Q(2*m+1)*(1-u*u))
    return I(s,s+rem)

LN2=ln_unit(Q(2))
def ln(x):
    x=Q(x); assert x>0
    k=0
    while x<1: x*=2; k-=1
    while x>2: x/=2; k+=1
    return ln_unit(x)+k*LN2

def H(*ps):
    assert sum(ps)==1 and min(ps)>=0
    return sum((-p*ln(p) for p in ps if p),I(Q(0),Q(0)))

def h(p):return H(p,1-p)

p=Q(137,250); s=Q(69,500); r=Q(269,1000); e=Q(251,2500); t=Q(27003,100000)
assert 0<s<p*(1-p) and 2*s<1-p and 2*p-1<t<p
D=2*h(p)-H(s,s,p-s,1-p-s)
J=h(p)-(1-2*s)*h(p/(1-2*s))
# D decreases on [0,s]; D+J increases on [s,(1-p)/2].
assert s*s*(1-2*s)**2 > (p-s)*(1-p-s)*(1-p-2*s)**2
# The concave four-tuple exponent has its global upper bound at the
# maximum of the tangent line on the feasible interval [2p-1,p].
f=2*H(t,p-t,p-t,1-2*p+t)-h(t)
fprime=ln((p-t)**4/(t*(1-t)*(1-2*p+t)**2))
U=max((f+fprime*(2*p-1-t)).hi,(f+fprime*(p-t)).hi)
T=4*h(p)-U
assert D.lo>e
assert (D+J-r*LN2-2*e).lo>0
assert (T-r*ln(3)-3*e).lo>0
R=(r*LN2+e)/(r+p)
assert R.lo>Q(351,1000)
assert (R-LN2/2).lo>0
D.show('D(s)');(D+J).show('D(s)+J(s)');T.show('tau lower bound');R.show('rate');
(D-e).show('close-pair margin');(D+J-r*LN2-2*e).show('shared-pair margin');(T-r*ln(3)-3*e).show('disjoint-pair margin');
print('All exact rational inequalities PASS')
