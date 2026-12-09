#!/usr/bin/env python3
"""Exact angular inequality certificates for the rank-seven transitive theorem."""
from fractions import Fraction as Q
from math import comb

# Work with numerator polynomials over x, all divided by (1+x^2).
# Tuples list coefficients in increasing degree.
def add(*ps):
    return tuple(sum(p[i] if i<len(p) else 0 for p in ps)
                 for i in range(max(map(len,ps))))
def scale(p,k):return tuple(k*a for a in p)
def neg(p):return scale(p,-1)
def sq(p):
    q=[0]*(2*len(p)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(p):q[i+j]+=a*b
    return tuple(q)
one=(1,0,1); c=(1,0,-1); s=(0,2,0); zero=(0,0,0)
# |r+k| numerators, k=(0,0,-1,c,-c,s,-s), for 0<=s<=c<=1.
rows=[
    (zero,[zero,zero,one,c,c,s,s]),
    (s,[s,s,add(one,neg(s)),add(s,c),add(c,neg(s)),scale(s,2),zero]),
    (c,[c,c,add(one,neg(c)),scale(c,2),zero,add(c,s),add(c,neg(s))]),
    (one,[one,one,zero,add(one,c),add(one,neg(c)),add(one,s),add(one,neg(s))])]
expect=[
    (0,8,-8,8,-8),(0,8,-16,-8,8),
    (0,16,-24,0,-8),(0,16,-32,-16,8),
    (4,0,-8,0,-12),(4,0,-24,0,12),
    (4,0,8,0,4),(4,0,-8,0,-4)]
def bernstein(p,L=Q(5,12)):
    n=len(p)-1
    a=[Q(v)*L**i for i,v in enumerate(p)]
    return [sum(a[i]*Q(comb(k,i),comb(n,i)) for i in range(k+1))
            for k in range(n+1)]
assert Q(5,12)**2+2*Q(5,12)-1>0 # sqrt(2)-1 < 5/12
i=0
for r,absvals in rows:
    for v in (one,c):
        d=add(sq(add(scale(r,2),scale(v,3),neg(one))),
              *[neg(sq(add(r,v,neg(z)))) for z in absvals])
        assert d==expect[i]
        p=d if d[0] else d[1:]
        cert=bernstein(p)
        assert min(cert)>0
        print(i, "numerator",d, "Bernstein positive",cert)
        i+=1

# Remaining planar rotation estimates: sqrt(2)>7/5;
# cos(pi/8)^2=(2+sqrt(2))/4 > (10/11)^2;
# the nonradical drop of D(2+delta) is <12 delta for delta<=1/5;
# 8 sqrt(delta) >= 8 sqrt(5) delta >12 delta.
assert Q(7,5)**2<2
assert (2+Q(7,5))/4>Q(10,11)**2
assert Q(84,5)-4*Q(7,5)+Q(12,5)*Q(1,5)<12
assert 8**2*5>12**2
print("PASS: eight angular Bernstein identities and planar estimates")
