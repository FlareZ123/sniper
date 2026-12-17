#!/usr/bin/env python3
"""Exact rational certificate for uniform gap (2,3) exclusion, a>=4000.
Floating-point bisection proposes disk centers only; every assertion is exact.
"""
from fractions import Fraction as F
from math import isqrt, sqrt, lcm
A=4000; B=A+2; W=F(8,5); R=F(1,100); SCALE=10**8

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,s):return (a[0]*s,a[1]*s)
def val(co,z):
    v=(F(0),F(0))
    for c in co[::-1]:v=add(mul(v,z),(c,F(0)))
    return v

def norms(z):
    n=z[0]**2+z[1]**2
    l=isqrt(n.numerator*SCALE*SCALE//n.denominator)
    return F(l,SCALE),F(l+1,SCALE)

def coeff(alpha,beta):return [F(3),4+2*alpha,3*alpha+beta,2*beta]
def disk(alpha,beta,da,db,z,r):
    co=coeff(alpha,beta)
    L,U=norms(z); Z=U+r
    assert Z<=W and z[0]+r<=-Z/4 and z[1]>r
    p=norms(val(co,z))[1]
    dp=norms(val([co[1],2*co[2],3*co[3]],z))[0]
    ddp=norms(val([co[2],3*co[3]],z))[1]
    perturb=2*db*Z**3+(3*da+db)*Z**2+2*da*Z
    margin=dp*r-p-ddp*r*r-co[3]*r**3-perturb
    assert margin>0, (alpha,beta,z,margin)
    return Z,margin

def center(q):
    # Approximation is only a proposal; exact disk tests certify it.
    al=(q+1)/(q-2); be=(q+1)**2/((q-1)*(q-2))
    lo=-1.;hi=0.
    for _ in range(60):
        x=(lo+hi)/2
        p=((2*be*x+3*al+be)*x+4+2*al)*x+3
        if p<0:lo=x
        else:hi=x
    h=-(lo+hi)/2
    x=(h-(3*al+be)/(2*be))/2
    y=sqrt(3/(2*be*h)-x*x)
    return F(round(x*10**6),10**6),F(round(y*10**6),10**6)

def jc(q,z):
    # F_Q(w0) and w0*F_Q'(w0) as exactly accumulated Taylor sums.
    Q=q+3; w=scale(z,F(q+1,Q)); den=lcm(w[0].denominator,w[1].denominator)
    wx=int(w[0]*den);wy=int(w[1]*den)
    # u_j=(wx+i*wy)^j*Q^j / (den^j*(Q)_j).
    # Choose N with exact tail bound on F and wF' (no cancellation assumption).
    t=F(1);N=0
    while True:
        t=t*W*Q/(Q+N);N+=1
        # N is first omitted exponent. All future term ratios <=1/2.
        if W*Q/(Q+N)<=F(1,2) and (2*N+2)*t<F(1,10**8):break
    tr,ti=1,0; sr,si=1,0; dr,di=0,0; D=1
    for j in range(1,N):
        f=den*(Q+j-1);D*=f
        tr,ti=(tr*wx-ti*wy)*Q,(tr*wy+ti*wx)*Q
        sr,si=sr*f+tr,si*f+ti
        dr,di=dr*f+j*tr,di*f+j*ti
    J=add(mul(add((F(2),F(0)),z),(F(sr,D),F(si,D))),mul(add((F(1),F(0)),z),(F(dr,D),F(di,D))))
    # Bound geometric tails sum |u_j|<=2t, sum j|u_j|<=(2N+2)t.
    err=(2+W)*2*t+(1+W)*(2*N+2)*t
    return norms(J)[0]-err,N

# q>=500: compare with simultaneous limiting cubic.
almax=F(501,498)*(1+F(3,B));bemax=F(501**2,499*498)*(1+F(2,B))*(1+F(3,B))
Z,margin=disk(F(1),F(1),almax-1,bemax-1,(F(-639,1000),F(1292,1000)),F(1,10))
# Approximation errors in C,C' from beta power and beta density.
# Integral tails: for v>=1000, both terms <= exp(-v/6);
# for v>=Q/2>=251, density terms <=exp(-v/2).
# e>2 gives tail estimates below 1/100000 individually.
assert F(12,2**166)<F(1,100000)
assert F(12*1000+72,2**166)<F(1,100000)
assert F(4,2**125)<F(1,100000)
assert F(4*251+8,2**125)<F(1,100000)
s=F(99,100)
assert 1/s+2/s**2+2/s**3<6
assert 1/s**2+4/s**3+6/s**4<15
E0=W*W/A+F(6,503)+F(2,100000)
E1=(3*W*W+2*W)/A+F(15,503)+F(2,100000)
kappa=F(A,B)*F(501,503)
Jlower=(2-(1-kappa)*W)/(1+W)**2
Jerr=(2+W)*E0+(1+W)*W*E1
assert Jlower>Jerr
print('large-q disk margin',float(margin),'J margin',float(Jlower-Jerr),flush=True)

# q=4..499: finite, exact certificate in q, uniformly a>=4000.
# Q<=502<a/4, so beta power comparison valid over entire support.
assert 502<=A/4
minimum=None; diskmin=None; maxN=0
for q in range(4,500):
    al=F(q+1,q-2);be=F((q+1)**2,(q-1)*(q-2))
    z=center(q)
    Z,m=disk(al,be,al*F(3,B),be*(F(5,B)+F(6,B*B)),z,R)
    lower,N=jc(q,z)
    d=R+2*W/B
    err=(2+W)*(d+W*W/A)+R+(1+W)*(d*(1+2*W)+W*(3*W*W+2*W)/A)+R*W
    gap=lower-err
    assert gap>0,(q,float(lower),float(err))
    if minimum is None or gap<minimum[0]:minimum=gap,q
    if diskmin is None or m<diskmin[0]:diskmin=m,q
    maxN=max(maxN,N)
print('small-q boxes',496,'minimum J margin',float(minimum[0]),'at q',minimum[1], 'minimum Rouche margin',float(diskmin[0]),'at q',diskmin[1],'max Taylor terms',maxN)
