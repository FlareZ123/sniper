#!/usr/bin/env python3
"""Exact scalar certificates and polynomial identities for Agent14's companions.
Standard library only. The analytic proofs establish the infinite parameter ranges.
"""
from fractions import Fraction as Q
from math import comb

def trim(p):
    p=list(p)
    while len(p)>1 and p[-1]==0:p.pop()
    return p
def add(p,q):
    out=[Q(0)]*max(len(p),len(q))
    for i,c in enumerate(p):out[i]+=c
    for i,c in enumerate(q):out[i]+=c
    return trim(out)
def scale(p,c):return trim([x*c for x in p])
def mul(p,q):
    out=[Q(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):out[i+j]+=a*b
    return trim(out)
def power(p,n):
    out=[Q(1)]
    for _ in range(n):out=mul(out,p)
    return out
def at(p,x):
    out=Q(0)
    for c in p[::-1]:out=out*x+c
    return out
def shift(p,l,h):
    return trim([sum((p[k]*comb(k,j)*l**(k-j)*(h-l)**j for k in range(j,len(p))),Q(0)) for j in range(len(p))])
def bernstein(p,l,h):
    a=shift(p,l,h);d=len(a)-1
    return [sum((a[j]*Q(comb(i,j),comb(d,j)) for j in range(i+1)),Q(0)) for i in range(d+1)]

w0=Q(11,16)
V=[Q(0),Q(3,4),-Q(1,3),Q(1,27)]
def F(n):return add([w0],mul(add(V,[-w0]),power([Q(n-1,n),Q(1,n)],n)))

f=add(F(6),[-Q(49,108)])
quot=[];total=Q(0)
for c in f[:-1]:
    total+=c;quot.append(total)
assert mul(quot,[Q(1),-Q(1)])==f
counts=0
expected=[Q(1725,4194304),Q(236471,679477248),Q(2190575,644972544)]
for j,(lo,hi) in enumerate([(Q(0),Q(1,4)),(Q(1,4),Q(1,2)),(Q(1,2),Q(1))]):
    b=bernstein(quot,lo,hi)
    assert len(b)==9 and min(b)==expected[j] and min(b)>0
    counts+=len(b)
    print('PASS F6 quotient Bernstein',lo,hi,'min',min(b))
assert counts==27
for n in range(7,12):
    H=[Q(n-12,16),Q(n+17,12),-Q(2*n+7,9),Q(n+3,27)]
    assert at(H,Q(0))<0<at(H,Q(1,4)) and at(H,Q(1))<0
    assert at(F(n),Q(1,4))<Q(49,108)
assert at(F(12),Q(0))<Q(49,108)
print('PASS five interior-minimum comparisons and n=12 endpoint ordering')

# Both sides are affine in n, so these two values check the parametric
# Bernstein identity for the stronger V1 envelope.
for n in (1,2):
    J=[Q(n-12,16),Q(n+17,12),-Q(5*n+31,36),Q(7*(n+3),108)]
    assert bernstein(J,Q(0),Q(1))==[Q(n-12,16),Q(13*n-40,144),Q(31*n-40,432),Q(31*n,432)]
J3=[-Q(9,16),Q(20,12),-Q(46,36),Q(42,108)]
assert at(J3,Q(1,2))==0
print('PASS parametric sharp-envelope Bernstein identity and n=3 root')

# The uvw reduction in the constrained quadratic lemma is a polynomial identity.
x=[Q(0),Q(1)];t=[Q(0),Q(2),-Q(3)];P=[Q(0),Q(0),Q(1),-Q(2)]
N=add(mul(P,add(add([Q(7)],scale(t,-28)),scale(power(t,2),48))),add(scale(power(t,2),-4),t))
factor=scale(mul(mul(mul(x,[Q(1),-Q(2)]),power([-Q(1),Q(3)],2)),[Q(1),Q(2),-Q(16),Q(24)]),2)
assert N==factor
assert shift([Q(1),Q(2),-Q(16),Q(24)],Q(1,3),Q(1,2))==[Q(7,9),-Q(1,9),Q(2,9),Q(1,9)]
print('PASS constrained quadratic uvw factorization')

# The sharp marked-singleton family attains the claimed polynomial exactly.
r=[Q(1,2),-Q(1,6)]
sharp=add(add([Q(1)],scale(power([Q(1),-Q(1,3)],3),-1)),mul(x,add(power(r,2),scale(r,-1))))
assert sharp==[Q(0),Q(3,4),-Q(1,3),Q(7,108)]
print('PASS sharp partial-center attainment identity')

# Exact obstruction to a universal multiplicative star-retention shortcut.
w=Q(91,125);v=Q(43,125)
W=w-(w-v)*Q(13,15)**3
assert W==Q(67223,140625) and W/w==Q(67223,102375)<Q(175,256)
print('PASS exact multiplicative-route obstruction',W,W/w)

# Full actual T minimum for every m>=6: thirteen scalar sign certificates.
V1=[Q(0),Q(3,4),-Q(1,3),Q(7,108)]
T=[Q(0)]+[w0*(-1)**(j+1)*Q(comb(6+j,j),6**j) for j in range(1,6)]
Tv=add(T,scale(V1,-1))
assert Tv[0]==0
assert Tv[1:]==[Q(1080,20736),-Q(4176,20736),Q(4200,20736),-Q(2310,20736),Q(847,20736)]
negative=bernstein(Tv[1:],Q(1,2),Q(1))
assert negative==[-Q(3101,331776),-Q(5671,331776),-Q(863,41472),-Q(1777,82944),-Q(359,20736)]
assert all(c<0 for c in negative)
E=add(add([Q(1),-Q(1)],scale(power([Q(1),-Q(1)],2),Q(1,2))),scale(power([Q(1),-Q(1)],3),Q(1,6)))
D=add([Q(0),Q(1)],scale(E,Q(1,3)))
J=add(scale(mul(D,add([Q(13,16),-Q(1,3)],scale(T[1:],-1))),16),[Q(0),-Q(1)])
assert J==[Q(2160,23328),Q(19080,23328),-Q(41616,23328),Q(31308,23328),-Q(38980,23328),Q(16863,23328),-Q(7392,23328),Q(847,23328)]
positive=bernstein(J,Q(0),Q(1,2))
assert positive==[Q(5,54),Q(685,4536),Q(2561,13608),Q(16247,77760),Q(702311,3265920),Q(119845,580608),Q(157993,870912),Q(408491,2985984)]
assert all(c>0 for c in positive)
assert Q(29,144)-Q(175,1728)>Q(1,10)
assert Q(125,9216)<Q(11,432)
print('PASS thirteen exact Bernstein coefficients proving actual T minimum for m>=6')
