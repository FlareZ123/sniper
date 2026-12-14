"""Exact arithmetic certificate for the finite steps in orientation-one-switch-agent34.md.

This checks polynomial identities, enumeration, and cyclotomic obstructions.
It does not prove the real-analysis inequalities, Mann's theorem, or the full
orientation-persistence assertion. Python standard library only.
"""
import json
from fractions import Fraction as F
from math import gcd


def clean(a):
    a = tuple(map(F, a))
    while len(a) > 1 and not a[-1]:
        a = a[:-1]
    return a


def add(a, b):
    return clean([(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)
                  for i in range(max(len(a), len(b)))])


def neg(a):
    return tuple(-x for x in a)


def mul(a, b):
    c = [F(0)] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return clean(c)


def monomial(e, c=1):
    return (F(0),)*e + (F(c),)


def sub(a,b):
    return add(a,neg(b))


def remainder(a,b):
    a=clean(a);b=clean(b)
    while len(a)>=len(b) and a!=(F(0),):
        e=len(a)-len(b)
        a=sub(a,mul(monomial(e,a[-1]/b[-1]),b))
    return a


class RationalFunction:
    def __init__(self,num=(0,),den=(1,)):
        self.num=clean(num);self.den=clean(den)
        assert self.den!=(F(0),)
    def __add__(self,other):
        if isinstance(other,(int,F)):other=RationalFunction((other,))
        return RationalFunction(add(mul(self.num,other.den),mul(other.num,self.den)),mul(self.den,other.den))
    __radd__=__add__
    def __neg__(self):return RationalFunction(neg(self.num),self.den)
    def __sub__(self,other):return self+-asrf(other)
    def __rsub__(self,other):return asrf(other)+-self
    def __mul__(self,other):
        other=asrf(other)
        return RationalFunction(mul(self.num,other.num),mul(self.den,other.den))
    __rmul__=__mul__
    def __truediv__(self,other):
        other=asrf(other)
        return RationalFunction(mul(self.num,other.den),mul(self.den,other.num))
    def __rtruediv__(self,other):return asrf(other)/self
    def __pow__(self,k):
        result=RationalFunction((1,))
        for _ in range(k):result=result*self
        return result
    def zero(self):return self.num==(F(0),)


def asrf(x):return x if isinstance(x,RationalFunction) else RationalFunction((x,))


def P(K):
    p=(F(0),)
    for e,c in [(2*K+2,K-2),(0,-(K-2)),(2*K,-(K+2)),(2,K+2),(K+3,K),(K-1,-K)]:
        p=add(p,monomial(e,c))
    return p


u=RationalFunction((0,1))
r=1-23/(4*(u+2))
A=15*r/32-1/(2*u)
assert (A-(60*u*u-289*u-128)/(128*u*(u+2))).zero()
L=1-r-5/u-10/(4*A*u*u)
assert (L-(180*u*u-4547*u+6056)/(4*(u+2)*(60*u*u-289*u-128))).zero()
assert (((u+2)*r+4-u)/6-F(1,24)).zero()
assert F(1,24)-F(1,48)-F(7,4000)==F(229,12000)
# Positivity numerator around u=25: 4881+4453(u-25)+180(u-25)^2.
assert (180*u*u-4547*u+6056 - (4881+4453*(u-25)+180*(u-25)**2)).zero()
assert (60*u*u-289*u-128 - (30147+2711*(u-25)+60*(u-25)**2)).zero()

exceptions=[]
for n in range(3,61):
    if 60%n:continue
    for j in range(1,(n-1)//4+1):
        if gcd(j,n)>1:continue
        K=2*(n//(2*j))+1
        h=K*j-n
        if 0<h<j:
            order=2*n//gcd(j,2*n)
            degree=sum(gcd(a,order)==1 for a in range(1,order+1))
            exceptions.append([n,j,K,h,order,degree])
assert exceptions==[[20,3,7,1,40,16],[30,7,5,5,60,16],[60,7,9,3,120,32],[60,13,5,5,120,32]]
phi40=add(sub(add(sub(monomial(16),monomial(12)),monomial(8)),monomial(4)),(F(1),))
rem=remainder(P(7),phi40)
expected=tuple(F(x) for x in [-10,0,9,0,5,0,-7,0,-5,0,7,0,5,0,-9])
assert rem==expected
for n,j,K,h,order,degree in exceptions[1:]:
    assert len(P(K))-1<degree
# Verify Phi40 by the elementary identity (X^4+1)Phi40=X^20+1.
assert mul(add(monomial(4),(F(1),)),phi40)==add(monomial(20),(F(1),))

report={"status":"PASS","rational_function_identities":3,"positive_polynomial_expansions":2,"rational_constant_identities":1,
        "mann_exception_rows":exceptions,"phi40_remainder_coefficients_low_to_high":[int(x) for x in rem],
        "scope":"Exact finite algebra only; no full persistence or transcendental-kernel claim"}
print(json.dumps(report,indent=2))
