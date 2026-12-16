#!/usr/bin/env python3
"""Exact rational interval certificate for the exceptional Q3 degree pattern.

No numerical optimization or sampling. The accompanying proof explains the
convergent phase derivative and mixed-cluster truncation.
"""
from fractions import Fraction as Q
from math import isqrt

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I): self.a,self.b=a.a,a.b
        else: self.a,self.b=Q(a),Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(x,y):
        y=I(y);return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-I(y)
    def __rsub__(x,y):return I(y)+-x
    def __mul__(x,y):
        y=I(y);v=[a*b for a in (x.a,x.b) for b in (y.a,y.b)];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=I(y);assert y.a*y.b>0;return x*I(1/y.b,1/y.a)
    def __rtruediv__(x,y):return I(y)/x
    def __pow__(x,n):
        assert n>=0;z=I(1)
        for _ in range(n):z=z*x
        return z
    def mid(x):return (x.a+x.b)/2
    def inside(x,a,b):return Q(a)<=x.a<=x.b<=Q(b)

def imin(x,y):
    x,y=I(x),I(y);return I(min(x.a,y.a),min(x.b,y.b))
def imax(x,y):
    x,y=I(x),I(y);return I(max(x.a,y.a),max(x.b,y.b))

def pow2(x):
    p=Q(1)
    while p>x:p/=2
    while 2*p<=x:p*=2
    return p

def log2dyad(x):
    a,b=x.numerator,x.denominator
    assert a>0 and b>0 and a&(a-1)==0 and b&(b-1)==0
    return a.bit_length()-b.bit_length()

scale=10**30
s=isqrt(6*scale**2)
assert s*s<6*scale**2<(s+1)**2
sqrt6=I(Q(s,scale),Q(s+1,scale))
th=(3+sqrt6)/4
A=Q(1,32); C=th-42*A;Y=C+4*A
assert A<C.a<C.b<2*A

# Q(theta) and Q'(theta) in the full binary correction; both tails enclosed.
N=16
S=I(0);Sp=I(0)
for j in range(N):
    z=(th-1)*2**j
    a=z.a.numerator//z.a.denominator
    assert a==z.b.numerator//z.b.denominator and a<z.a<=z.b<a+1
    f=z-a
    S+=f*(1-f)/4**j
    Sp+=(1-2*f)/2**j
S+=I(0,Q(1,3*4**N))
Sp+=I(-Q(2,2**N),Q(2,2**N))
Qp=(6-Sp)/th**2-2*(6*th-4-S)/th**3

# Inverse binary splits and forward high merges on affine masses a+b*theta.
def val(x):return x[0]+x[1]*th
def ordered(q):
    q=sorted(q,key=lambda x:val(x).mid())
    for x,y in zip(q,q[1:]):assert x==y or val(x).b<=val(y).a
    return q

def dcut(x):return -2*x[0]*(1-2*val(x)/th)/th**2

def core_slope(r):
    q=[(Q(0),1)];d=I(0)
    while len(q)<13+2*r:
        q=ordered(q);x=q.pop();v=val(x);p=pow2(v.mid())
        assert p<=v.a and v.b<=2*p
        if v.b<=3*p/2:y=p/2
        else:assert v.a>=3*p/2;y=p
        d-=dcut(x);q += [(y,0),(x[0]-y,x[1])]
    for _ in range(r):
        q=ordered(q);kids=q[:3];q=q[3:]
        x=(sum(a for a,b in kids),sum(b for a,b in kids));d+=dcut(x);q.append(x)
    assert len(q)==13
    return th*(4/th**2-2*Qp+d)
for r in [6,9,12]:
    z=core_slope(r)
    assert z.inside(Q(282,100),Q(328,100))
    print('slope',r,'in [2.82,3.28]')

# Finite mixed-cluster truncation. All interval comparisons are literal.
def chunks(r):
    out=[(I((4*r-18)*A),1-10*A/th),
         (I((13-r)*2*A),1-8*A/th),
         (I((15-r)*2*A),2-20*A/th),
         (I(4*A),2-2*(8*A+C)/th)]
    cur=C;anc=[Y]
    for _ in range(N):
        p=pow2(cur.mid());assert p<cur.a<=cur.b<2*p
        if cur.b<3*p/2:v=p/2
        else:assert cur.a>3*p/2;v=p
        anc.append(cur)
        beta=log2dyad(v/A)+len(anc)-2*(2*v+sum(anc))/th
        out.append((I(v),beta));cur-=v
    assert 0<cur.a<=cur.b<2*A/2**N
    out.append((cur,I(1)))
    # Tail cost perturbation <=16 times its mass fraction.
    assert (16*cur/th).b<Q(1,10000)
    assert min(b.a for v,b in out)>0 and max(b.b for v,b in out)<2
    assert max(b.b for v,b in out)-min(b.a for v,b in out)<1
    out=sorted(out,key=lambda x:x[1].mid())
    for (v,b),(u,c) in zip(out,out[1:]):assert b.b<=c.a
    return [(v/th,b) for v,b in out]

def J(r,t):
    out=chunks(r);z=I(t);low=I(0)
    for w,b in out:
        take=imin(w,z);z=imax(0,z-take);low+=take*b
    assert z.a==0 and z.b<Q(1,10**20)
    approx=t*(1-t)+2*(low-t*sum(w*b for w,b in out))
    return approx+I(-Q(1,10000),Q(1,10000))

bounds={6:[(-42,-40),(-25,-22),(11,14)],
        9:[(-124,-122),(24,27),(-4,-1)],
        12:[(-6,-3),(84,87),(-19,-16)]}
for r in bounds:
    for t,(a,b) in zip([Q(3,5),Q(4,15),Q(14,15)],bounds[r]):
        assert J(r,t).inside(Q(a,1000),Q(b,1000))
        print('arm',r,str(t),'in',a,b,'/1000')

# Uniform positive margins in the limiting order-by-order comparison.
d=sqrt6/(8*th)
assert (6+d*I(Q(-683,25),Q(-658,25))).inside(Q(-141,1000),Q(85,1000))
assert (I(Q(282,100),Q(328,100))+Q(8,9)-I(Q(18,5),Q(64,15))).inside(Q(-57,100),Q(57,100))
assert -Q(85,1000)+Q(3,2)*Q(80,1000)>Q(3,100)
assert -Q(141,1000)+Q(3,2)*Q(116,1000)>Q(3,100)
assert Q(2,3)-Q(57,100)-Q(141,1000)+Q(3,2)*Q(97,1000)>Q(1,10)
assert 2*(Q(4,3)-Q(57,100))-Q(141,1000)-Q(3,1000)>1
print('PASS: all noncentral pattern/leaf-count comparisons have uniform positive margins')
