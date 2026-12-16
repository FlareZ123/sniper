#!/usr/bin/env python3
"""Exact all-order Kemeny adjacent-transition exclusion; stdlib only.

Every assertion is on integers or exact Fractions. No numerical root finding,
external CAS, or library-dependent interval arithmetic is used.
"""
from fractions import Fraction as Q

# Dictionaries (degree in r, degree in N): integer coefficient.
F = {(0,4):16, (2,3):32, (4,2):12, (3,2):-60, (2,2):-132,
     (1,2):-96, (0,2):-64, (5,1):-36, (4,1):-60, (3,1):8,
     (2,1):28, (1,1):28, (7,0):-3, (5,0):13, (3,0):-10}
G = {(1,3):-5191440, (0,3):-16360608, (3,2):-1882260,
     (2,2):3671388, (1,2):49556700, (0,2):32195376,
     (4,1):5689800, (3,1):24836580, (2,1):-4659840,
     (1,1):-39646164, (0,1):7445676, (6,0):470565,
     (5,0):1378503, (4,0):-4954575, (3,0):-3694524,
     (2,0):12564750, (1,0):-3884300, (0,0):-5276724}

def add(a,b):
    c=a.copy()
    for k,v in b.items(): c[k]=c.get(k,0)+v
    return {k:v for k,v in c.items() if v}

def mul(a,b,cap=None):
    c={}
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            if cap is not None and i+k>cap: continue
            key=(i+k,j+l); c[key]=c.get(key,0)+v*w
    return {k:v for k,v in c.items() if v}

def subst(poly, y, cap=None):
    # poly is in x,y; y is a polynomial in x,t. Return polynomial in x,t.
    powers=[{(0,0):Q(1)}]
    for _ in range(max(j for i,j in poly)): powers.append(mul(powers[-1],y,cap))
    out={}
    for (i,j),c in poly.items():
        out=add(out,mul({(i,0):c},powers[j],cap))
    return out

def scale(poly, d):
    # x^d poly(x^-2, x^-3 y)
    out={(d-2*i-3*j,j):c for (i,j),c in poly.items()}
    assert min(i for i,j in out)>=0
    return out

def dominant(poly,x0):
    # for 0<x<=x0 and |t|<=1, poly/x^e is in [a-b,a+b].
    e=min(i for i,j in poly)
    assert all(j==0 for i,j in poly if i==e)
    a=poly[e,0]
    b=sum(abs(c)*x0**(i-e) for (i,j),c in poly.items() if i>e)
    return e,a,b

def certificate():
    H,W=scale(F,14),scale(G,12)
    shifted=subst(F,{(1,0):1,(0,0):2,(0,1):1})
    assert {i:c for (i,j),c in shifted.items() if j==4}=={0:16}
    assert {i:c for (i,j),c in shifted.items() if j==3}=={2:32,1:64,0:128}
    assert {i:c for (i,j),c in shifted.items() if j==2}=={4:12,3:36,2:156,1:288,0:320}
    assert {i:c for (i,j),c in shifted.items() if j==0}=={7:-3,6:-24,5:-99,4:-228,3:-318,2:-252,1:-72}
    # H(0,y)=12y^2-3, so at y=1/2 its y derivative is 12.
    assert {j:c for (i,j),c in H.items() if i==0}=={2:12,0:-3}
    P={(0,0):Q(1,2)}
    for k in range(1,16):
        c=subst(H,P,k).get((k,0),0)
        P[k,0]=-Q(c)/12
    assert not subst(H,P,15)
    x0=Q(1,280)
    C=75
    # bracket y=P +/- 75 x^16; whole bracket above 1/4.
    dev=sum(abs(v)*x0**i for (i,j),v in P.items() if i)+C*x0**16
    assert dev<Q(1,4) and x0+2*x0**3<Q(1,4)
    hm=subst(H,add(P,{(16,0):-C})); hp=subst(H,add(P,{(16,0):C}))
    em,am,bm=dominant(hm,x0); ep,ap,bp=dominant(hp,x0)
    assert em==ep==16 and am+bm<0<ap-bp
    assert -24<am<-23 and bm<Q(1,10)
    assert 1776<ap<1777 and bp<9
    w=subst(W,add(P,{(16,1):C})); e,a,b=dominant(w,x0)
    assert e==15 and a==Q(1602853088,81) and b<987000
    assert a-b>0 and (a+b)*x0**(e-12)<1
    print('H lower and upper brackets: exact signs; degree',em,ep)
    print('G leading scaled term:',a,'tail < 987000; 0 < G < 1')
    print('infinite range r >=',280**2,'PASS')

def coefficients(r):
    return [sum(c*r**i for (i,j),c in F.items() if j==k) for k in range(4,-1,-1)]

def f(co,n):
    v=0
    for c in co: v=v*n+c
    return v

def finite():
    for r in range(1,280**2):
        co=coefficients(r)
        lo=r+2
        assert f(co,lo)<0
        hi=2*lo
        while f(co,hi)<0: hi*=2
        while hi-lo>1:
            mid=(hi+lo)//2
            if f(co,mid)<0: lo=mid
            else: hi=mid
        assert hi==lo+1 and f(co,lo)<0<f(co,hi),(r,lo,hi)
    print('finite range 1 <= r <',280**2,':',280**2-1,'strict brackets PASS')

if __name__=='__main__':
    certificate()
    finite()
    print('NO INTEGER ADJACENT TRANSITION TIES')
