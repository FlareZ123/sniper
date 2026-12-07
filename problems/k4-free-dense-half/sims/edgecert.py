#!/usr/bin/env python3
"""Exact Bernstein positivity for three one-variable join bounds."""
from fractions import Fraction as F
from math import comb

def add(a,b):
    n=max(len(a),len(b));return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n)]
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def scale(k,a):return [k*x for x in a]
def square(a):return mul(a,a)
def bernstein(a,l,u):
    n=len(a)-1
    power=[sum(a[j]*comb(j,i)*l**(j-i)*(u-l)**i for j in range(i,n+1)) for i in range(n+1)]
    return [sum(power[i]*F(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
def certify(a,l,u):
    leaves=0;deep=0;stack=[(l,u,0)]
    while stack:
        l,u,d=stack.pop(); b=bernstein(a,l,u)
        if min(b)>=0:leaves+=1;deep=max(deep,d);continue
        assert d<30,(l,u,b)
        m=(l+u)/2;stack.extend([(l,m,d+1),(m,u,d+1)])
    return leaves,deep
def cauchy(v):
    A=[F(0),F(2),F(-2)]; V=scale(2,square([v,F(0),F(1)]))
    T=add(mul(A,[F(3),F(-3,2)]),scale(-1,V))
    U=add(mul(A,[F(1),F(-1,2)]),scale(-1,V))
    return add(scale(850,square(T)),scale(-6498,mul(U,A)))
def razborov():
    T=[F(795,256),F(-2)]; U=[F(283,256),F(-1)]
    return add(scale(850,square(T)),scale(-6498,U))
cases=[('variance >= 49/5000',cauchy(F(49,5000)),F(8,25),F(47,100)),('rho >= 4477/10000',cauchy(F(0)),F(4477,10000),F(47,100)),('rho <= 711/2000',razborov(),F(8,25),F(711,2000))]
for label,poly,l,u in cases:
    count,depth=certify(poly,l,u)
    print(f'{label}: PASS {count} rational Bernstein cells; maximum depth {depth}')
C=F(425,6498)
p=F(4176,10000)
assert p*(1-p)/4+p*p*F(27,1024)<C
p=F(4617,10000); r=F(4477,10000)
assert p*(F(1,2)-p)+r*p*p/2<C
assert F(1,2)-2*(1-r/2)*p<0
print('p endpoints and derivative: PASS 3 exact rational checks')
