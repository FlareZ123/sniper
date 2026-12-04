#!/usr/bin/env python3
"""Exact certificate for concavity of the tilted-arcsine residual, no dependencies."""
from fractions import Fraction as F
from math import comb

# Q(s,x)=D^4 [A+2x(1-x^2)A'-(1-x^2)^2 A''],
# D=1-2sx+s^2, A=2+8/D-(1-s^2)/D^2.
Q = {
    (8,0):2, (7,1):-16, (6,2):48, (6,0):17,
    (5,3):-104, (5,1):-60, (4,4):88, (4,2):228,
    (4,0):-51, (3,3):-320, (3,1):48, (2,4):72,
    (2,2):108, (2,0):-9, (1,3):-24, (1,1):-36, (0,0):9,
}

def add(*polys):
    out={}
    for p in polys:
        for k,v in p.items():
            out[k]=out.get(k,0)+v
    return {k:v for k,v in out.items() if v}
def scale(p,c):
    return {k:c*v for k,v in p.items()}
def mul(a,b):
    out={}
    for (i,j),u in a.items():
        for (k,l),v in b.items():
            t=(i+k,j+l)
            out[t]=out.get(t,0)+u*v
    return {k:v for k,v in out.items() if v}
def power(p,n):
    r={(0,0):1}
    for _ in range(n):
        r=mul(r,p)
    return r
one={(0,0):1}
s={(1,0):1}
x={(0,1):1}
s2=power(s,2)
D=add(one,scale(mul(s,x),-2),s2)
C=add(scale(power(x,3),4),scale(mul(s,power(x,2)),-4),
      mul(add(s2,scale(one,-3)),x),scale(s,2))
A0=add(scale(one,3),s2,scale(mul(s,x),-4))
Z=add(one,scale(s2,-1))
V=add(one,scale(power(x,2),-1))
assert Q == add(scale(power(D,4),2),scale(power(D,3),8),
    scale(mul(Z,power(D,2)),-1),
    scale(mul(mul(x,V),add(scale(mul(s,power(D,2)),16),
                         scale(mul(mul(s,Z),D),-4))),2),
    scale(mul(power(V,2),add(scale(mul(s2,D),64),
                             scale(mul(s2,Z),-24))),-1))
# Cleared-denominator identity:
# 9 D^2 H = (9-s^2)(1+sx-2x^2) D
#             + 3 A0 D + s A0 C
#         = 2(1-x^2)(2D^2+8D-(1-s^2)).
lhs=add(mul(mul(add(scale(one,9),scale(s2,-1)),
                  add(one,mul(s,x),scale(power(x,2),-2))),D),
        scale(mul(A0,D),3),mul(mul(s,A0),C))
rhs=scale(mul(V,add(scale(power(D,2),2),scale(D,8),scale(Z,-1))),2)
assert lhs == rhs

def lower(a,b,c,d):
    """Minimum tensor Bernstein coefficient on [a,b] x [c,d]."""
    m,n=8,4
    p=[[F(0) for _ in range(n+1)] for _ in range(m+1)]
    for (r,t),v in Q.items():
        for i in range(r+1):
            for j in range(t+1):
                p[i][j]+=v*comb(r,i)*comb(t,j)*a**(r-i)*(b-a)**i*c**(t-j)*(d-c)**j
    return min(
        sum(p[i][j]*F(comb(k,i),comb(m,i))*F(comb(l,j),comb(n,j))
            for i in range(k+1) for j in range(l+1))
        for k in range(m+1) for l in range(n+1)
    )

mins=[lower(F(0),F(9,16),F(-1)+F(j,4),F(-1)+F(j+1,4))
      for j in range(8)]
expected=[F(9),F(9),F(9)]+[F(a,2147483648) for a in
    (3446986689,544782825,753422625,1709042913,72454977)]
assert mins==expected and min(mins)>0
print("PASS: polynomial identities and 360 exact Bernstein coefficients; minima", *mins)
