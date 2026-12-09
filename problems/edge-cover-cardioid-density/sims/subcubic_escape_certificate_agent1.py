#!/usr/bin/env python3
"""Exact rational certificate for ten binary Poincare coefficient stages.
Run next to subcubic_poincare_certificate_agent1.py (no dependencies).
Analytic error bound: for |u|<=1/64,
 |P(u)-H^K(u/2^K)| <= 2^(-K-9), |P'(u)|<=2,
 where H(p)=(2p-p^2)/(1+2p-p^2), P=1-Q_2.
The proof accompanying this script establishes both bounds.
"""
from fractions import Fraction as F
from subcubic_poincare_certificate_agent1 import lx, ly, rad
S=2**640
K=128

def lo(x):
    return F(x.numerator*S//x.denominator,S)
def hi(x):
    return -lo(-x)
def iv(a,b=None):
    a,b=F(a),F(a if b is None else b)
    assert a<=b
    return lo(a),hi(b)
def add(a,b):
    return iv(a[0]+b[0],a[1]+b[1])
def neg(a):
    return -a[1],-a[0]
def sub(a,b):
    return add(a,neg(b))
def mul(a,b):
    c=[x*y for x in a for y in b]
    return iv(min(c),max(c))
def div(a,b):
    assert b[0]*b[1]>0
    return mul(a,iv(1/b[1],1/b[0]))
def sq(a):
    l=0 if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2)
    return iv(l,max(a[0]**2,a[1]**2))
def cx(x,y=0):
    return iv(x),iv(y)
def ca(a,b):
    return add(a[0],b[0]),add(a[1],b[1])
def cs(a,b):
    return sub(a[0],b[0]),sub(a[1],b[1])
def scale(a,t):
    return mul(a[0],t),mul(a[1],t)
def c2(a):
    return sub(sq(a[0]),sq(a[1])),mul(iv(2),mul(a[0],a[1]))
def cd(a,b):
    x,y=a;u,v=b
    n=add(sq(u),sq(v))
    assert n[0]>0
    return div(add(mul(x,u),mul(y,v)),n),div(sub(mul(y,u),mul(x,v)),n)
def H(p):
    a=cs(scale(p,iv(2)),c2(p))
    return cd(a,ca(cx(1),a))
def Q(s):
    assert add(sq(s[0]),sq(s[1]))[1]<=1
    mx=(s[0][0]+s[0][1])/2
    my=(s[1][0]+s[1][1])/2
    r=(s[0][1]-s[0][0]+s[1][1]-s[1][0])/2
    p=cx(mx/2**(K+6),my/2**(K+6))
    for _ in range(K):
        p=H(p)
    err=F(1,2**(K+9))+r/32
    p=tuple(add(a,iv(-err,err)) for a in p)
    for _ in range(6):
        p=H(p)
    return cs(cx(1),p)
w=cx(-7,2)

def next_v(v,a):
    q=Q(scale(ca(v,w),a))
    return cd(w,cs(cx(1),c2(q)))

v=w
for a in [37420,44658,44671,44687,44703,44723,44749,44788,44846]:
    v=next_v(v,iv(F(a,10**6)))
    print('stage',a,'coefficient box',[(float(x),float(y)) for x,y in v])

# Continuity across the full parameter interval, not just endpoint evaluations.
# Subdivide only the last scale; all preceding coefficient boxes remain fixed.
a0=F(43,1000);a1=F(44,1000)
N=128
for j in range(N):
    a=iv(a0+(a1-a0)*j/N,a0+(a1-a0)*(j+1)/N)
    V=ca(next_v(v,a),w)
    assert V[0][1]<0 and V[1][0]>0

def slope(a):
    V=ca(next_v(v,iv(a)),w)
    assert V[0][1]<0 and V[1][0]>0
    return div(V[1],neg(V[0]))
Lratio=div(iv(ly[0]-rad,ly[1]+rad),iv(lx[0]-rad,lx[1]+rad))
r0,r1=slope(a0),slope(a1)
assert r0[0]>Lratio[1]
assert r1[1]<Lratio[0]
print('PASS: all',N,'subintervals regular, coefficient in upper left quadrant')
for name,r in [('left slope',r0),('target slope',Lratio),('right slope',r1)]:
    print(name,tuple(float(x) for x in r))
