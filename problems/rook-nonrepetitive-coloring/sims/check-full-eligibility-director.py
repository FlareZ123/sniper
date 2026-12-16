#!/usr/bin/env python3
"""Exact local dictionary and moment certificate; Python stdlib only."""
from fractions import Fraction as F
from math import lcm

b,m=8,5
p=F(1,2**b)
e=[F(1,2**j) for j in range(1,m+1)]
u=F(2**(b-m)-m,2**b)
q=[F(5),F(7,2),F(4,3),F(43,40),F(21,20)]
s=[F(9,5),F(7,4),F(6,5),F(21,20),F(103,100)]
alpha,delta=F(21,40),F(3,7)
f=[1+1/x for x in q];v=[1+x for x in q]
markers=[248+j for j in range(m)]
counts=[0]*m;bad=set();other=0
for x in range(2**b):
    z=[j for j in range(m) if not (x>>(b-1-j))&1]
    if not z:
        if x not in markers:other+=1
        continue
    assert x not in markers
    j=z[0];counts[j]+=1;d=x^markers[j]
    assert d.bit_length()-1==b-1-j
    assert (markers[j]>>(b-1-j))&1
    if d in markers:bad.add(x)
assert counts==[int(a*2**b) for a in e]
assert other==u*2**b
assert bad=={markers[0]^w for w in markers}
assert len(bad)==m
assert u+sum(e)+m*p==1
assert q==sorted(q,reverse=True) and min(q)>1
A=1-sum(e)/2
C=u+sum(e)+p*sum(x*x for x in v)
assert A==F(33,64) and C==F(4625317,3686400)

def power_less(a, left, right):
    D=lcm(left.denominator,right.denominator)
    L,R=int(D*left),int(D*right)
    assert L>=0 and R>=0
    return a.numerator**L < (a.denominator**L)<<R

def upper_power(a,t,scale=10**6):
    n,d=t.numerator,t.denominator
    target=a.numerator**n*scale**d
    denom=a.denominator**n
    lo,hi=0,scale
    while hi**d*denom<target:hi*=2
    while lo+1<hi:
        mid=(lo+hi)//2
        if mid**d*denom>=target:hi=mid
        else:lo=mid
    assert hi**d*denom>=target and (hi-1)**d*denom<target
    return F(hi,scale)

D=lcm(alpha.denominator,delta.denominator)
assert A.numerator**D * 2**int(D*(alpha+delta)) < A.denominator**D
assert power_less(1+m*p,F(1),alpha-delta)
assert power_less(C,F(1),2*alpha-delta)
print('local counts:',counts,'marker-direction exceptions:',sorted(bad),'other:',other)
for j,t in enumerate(s):
    assert power_less(f[j],t,F(1))
    U=u+p*sum(upper_power(x,t) for x in v)+sum(e[i]*upper_power(f[i]/f[j],t) for i in range(j))+sum(e[j:])
    D=lcm((alpha*t).denominator,delta.denominator)
    Z=f[j]/2;E=int(D*alpha*t);G=int(D*delta)
    assert U.numerator**D * Z.numerator**E * 2**G < U.denominator**D * Z.denominator**E
    print(j+1,'s=',t,'U=',U,'D=',D,'E=',E,'G=',G)
print('PASS: all exact bounds, saving delta/b =',delta/b,'exponent =',2-delta/b)
