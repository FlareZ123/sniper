#!/usr/bin/env python3
"""Exact rational certificate for zero-free path/cycle cores with path arms."""
from fractions import Fraction as Q
from itertools import product,combinations_with_replacement

def p(x): return (Q(x),Q(x))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[1],-a[0])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b];return min(z),max(z)
def div(a,b):
    assert b[0]>0;return mul(a,(1/b[1],1/b[0]))
def absmax(a): return max(abs(a[0]),abs(a[1]))
def norm2(a,b): return absmax(a)**2+absmax(b)**2
def contain(a,lo,hi): assert Q(lo)<=a[0]<=a[1]<=Q(hi)
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])

t=(Q(618033,10**6),Q(618034,10**6))
assert t[0]**2+t[0]<1<t[1]**2+t[1]
# Inverse ratios of pure paths: q_0=1, q_(j+1)=1/(1+i*t*q_j).
def path_step(u,v):
    a=sub(p(1),mul(t,v));b=mul(t,u);d=add(mul(a,a),mul(b,b))
    return div(a,d),div(neg(b),d)
u,v=path_step(p(1),p(0));contain(u,Q(723,1000),Q(724,1000));contain(v,Q(-448,1000),Q(-447,1000))
u,v=path_step(u,v);contain(u,Q(69,100),Q(77,100));contain(v,Q(-33,100),Q(-24,100))
# Rectangle invariance: a=1-t*v, b=t*u, 0<b<a. Real a/(a^2+b^2)
# decreases in both variables, and imaginary magnitude b/(a^2+b^2)
# decreases in a and increases in b. Thus four corner inequalities suffice.
a=sub(p(1),mul(t,(Q(-33,100),Q(-24,100))));b=mul(t,(Q(69,100),Q(77,100)))
assert a[0]>b[1]>b[0]>0
Re=lambda a,b:a/(a*a+b*b)
Im=lambda a,b:b/(a*a+b*b)
assert Re(a[1],b[1])>Q(69,100) and Re(a[0],b[0])<Q(77,100)
assert Im(a[1],b[0])>Q(24,100) and Im(a[0],b[1])<Q(33,100)
# The convex hull of these eight rational vertices contains every q_j, j>=1.
V=list(product((Q(69,100),Q(77,100)),(Q(-33,100),Q(-24,100))))
V+=list(product((Q(723,1000),Q(724,1000)),(Q(-448,1000),Q(-447,1000))))
assert max(a*a+b*b for a,b in V)<Q(86,100)**2
# Disk B(c,rho) as in the caterpillar proof.
cx,cy,rho=Q(9,5),Q(3,10),Q(13,10);D=cx*cx+cy*cy-rho*rho
assert D==Q(41,25)>0 and (1-cx)**2+cy*cy<rho*rho
count=0
for k in range(7):
    c=0
    for factors in combinations_with_replacement(V,k):
        a,b=Q(1),Q(0)
        for q in factors:a,b=cmul((a,b),q)
        # z=i*t*product; rational interval enclosures for its components.
        u,v=mul(t,p(-b)),mul(t,p(a))
        ex=add(p(1-cx),div(add(mul(p(cx),u),mul(p(cy),v)),p(D)))
        ey=add(p(-cy),div(sub(mul(p(cx),v),mul(p(cy),u)),p(D)))
        A=norm2(ex,ey);B=norm2(u,v)*(rho/D)**2
        # sqrt(A)+sqrt(B)<rho, exactly by squaring twice.
        assert rho*rho>A+B and (rho*rho-A-B)**2>4*A*B,(k,factors)
        c+=1
    count+=c;print('k',k,'vertex products',c)
# For k>=7, norm bound gives uniform strict disk inclusion.
assert (1-cx)**2+cy*cy<Q(86,100)**2
m=Q(131,250) # 0.524, strict lower bound on |c|-rho
assert cx*cx+cy*cy>(rho+m)**2
assert Q(86,100)+t[1]*Q(86,100)**7/m<rho
# Higher-degree core vertices: k>=5(d-1)+3 pendant paths suffice.
assert Q(86,100)**5<m and t[1]*Q(86,100)**3<Q(2,5)
assert Q(86,100)+Q(2,5)<rho and Q(2,5)<m
# For single-vertex arms, k>=4(d-1)+3 suffices.
assert 1/(2-t[1])**2<m and t[1]**2/(2-t[1])**3<Q(2,5)**2
print('PASS',count,'vertex-product tests; arbitrary paths/cycles and heavy branch vertices')
