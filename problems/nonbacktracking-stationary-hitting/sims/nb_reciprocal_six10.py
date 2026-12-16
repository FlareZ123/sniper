#!/usr/bin/env python3
"""Pure rational certificate for reciprocal-degree cut packing at p_min >= 6.

The analytic graph reductions are in reciprocal-cut-six-agent10.md.
No external libraries, topology census, numerical solver or sampling.
"""
from fractions import Fraction as F
from math import comb
from itertools import product

class Poly:
    def __init__(self,x=0):
        self.c={k:F(v) for k,v in x.items() if v} if isinstance(x,dict) else ({(0,0):F(x)} if x else {})
    def __add__(self,o):
        o=o if isinstance(o,Poly) else Poly(o); d=self.c.copy()
        for k,v in o.c.items():d[k]=d.get(k,0)+v
        return Poly(d)
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.c.items()})
    def __sub__(self,o):return self+(-o)
    def __rsub__(self,o):return -self+o
    def __mul__(self,o):
        o=o if isinstance(o,Poly) else Poly(o);d={}
        for (i,j),a in self.c.items():
            for (k,l),b in o.c.items():d[i+k,j+l]=d.get((i+k,j+l),0)+a*b
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,n):
        r=Poly(1)
        for _ in range(n):r=r*self
        return r
    def __truediv__(self,d):return self*F(1,d)
    def compose_t(self,a,b):
        return sum(v*(a+b*T)**i*Z**j for (i,j),v in self.c.items())
    def bernstein(self):
        n=max(i for i,j in self.c);m=max(j for i,j in self.c)
        b=[sum(v*F(comb(i,k),comb(n,k))*F(comb(j,l),comb(m,l))
               for (k,l),v in self.c.items() if k<=i and l<=j)
           for i,j in product(range(n+1),range(m+1))]
        return (n,m),b
T=Poly({(1,0):1});Z=Poly({(0,1):1});u=T*T*Z/4
small=-(120*T**4*Z**3-213*T**4*Z**2+440*T**3*Z**2-880*T**2*Z**2+204*T**2*Z-1400*T*Z+1800*T+3040*Z-3168)/5760
large=-(15*T**4*Z**3-36*T**4*Z**2+20*T**3*Z**2-100*T**2*Z**2+288*T**2*Z-320*T*Z+400*Z-336)/720
for tag,R,p,a,b in [('small',1-5*T/4,small,F(0),F(4,15)),('large',F(2,3),large,F(4,15),F(2,15))]:
    C=F(1,2)-R/4;B=R/6
    clear=F(4,5)*(T*T-2*u)*(1-u)**2-C*(T-2*u)**2-(F(5,9)-B)*u*(2-T)*(1-u)+F(4,15)*u*(1-u)**2
    assert (clear-p*T*T).c=={}
    deg,coeff=p.compose_t(a,b).bernstein()
    assert deg==(4,3) and len(coeff)==20 and min(coeff)==F(2704,253125)>0
    print(tag,'Bernstein',deg,'count',len(coeff),'minimum',min(coeff),'PASS')

# r=2,3: cluster harmonic lower bound alpha-beta*(m-2), m=degree.
# For j>=J>=r*m, A_C>=1. For the finite smaller j use j^2/(j(j-1)+r*m).
# Singleton requires p>=6, p<=(r-2)m+2, and all clusters of j<=6
# satisfy j*(7-j)<=r*m. Larger m have nonpositive affine charge.
for r,alpha,beta,mmax in [(2,F(5,6),F(1,6),6),(3,F(13,18),F(5,18),4)]:
    assert alpha-beta*(mmax+1-2)<=0
    for m in range(1,mmax+1):
        target=alpha-beta*(m-2)
        assert target<=1
        pmax=(r-2)*m+2
        if pmax>=6:assert F(1,pmax)>=target
        for j in range(2,max(7,r*m)):
            if j<=6 and j*(7-j)>r*m:continue
            assert F(j*j,j*(j-1)+r*m)>=target
    assert alpha+2*beta>=1
    print('r',r,'harmonic slope',alpha,'constant',alpha+2*beta,'PASS')

# r=4,5: combine the small-run packing with branch tangent at m=3.
# At a branch: 1/[(r-2)m+2] >= 1/D-(r-2)(m-3)/D^2, D=3(r-2)+2.
# Sum branch tangents and use S<=s(A0+L+B-1), L>=B+2.
for r,s,A0min,Smin,alpha in [(4,1,F(18,19),F(1,6),F(35,96)),(5,2,F(5,6),F(1,8),F(35,132))]:
    assert 2*s<7-s
    assert all(j*(7-j)>2*r for j in range(s+1,7-s))
    # large degree-two clusters: j>=7-s, j>=2r implies >=1.
    for j in range(7-s,2*r):assert F(j*j,j*(j-1)+2*r)>=A0min
    # small degree-two clusters: singleton bypass, and nonsingletons.
    assert F(1,2*(r-2)+2)>=Smin
    for j in range(2,s+1):assert F(j*j,j*(j-1)+2*r)>=Smin
    D=3*(r-2)+2;h=F(r-2,D*D)
    # A >= (1-h)L+(1/D+h)B+A0min*A0+Smin*S+2h
    assert alpha>=Smin
    Lcoeff=1-h-alpha-s*(alpha-Smin)
    Bcoeff=F(1,D)+h-alpha-s*(alpha-Smin)
    A0coeff=A0min-alpha-s*(alpha-Smin)
    const=alpha+2*Lcoeff+s*(alpha-Smin)+2*h
    assert Lcoeff>=0 and Lcoeff+Bcoeff>=0 and A0coeff>=0 and const>=1
    print('r',r,'harmonic slope',alpha,'L,B,A0',Lcoeff,Bcoeff,A0coeff,'constant',const,'PASS')

rho=F(16651,73260);lam=F(19147,73260);beta=F(1,6);M=F(5,9)
K=F(4,5);moment=F(81,80);delta=1+beta-K*moment
Y=F(1,6)*F(6,5)+F(1,12)*F(18,13)+F(1,20)*F(96,35)+F(1,30)*F(132,35)
assert delta==F(107,300) and Y==F(2631,4550) and Y>delta
assert lam>F(1,18) and 3*lam>F(1,3) and 3*lam>2*lam-rho
slope=beta-rho+(Y-delta)/6;const=-M-Y+1+lam+F(1,42)+beta
assert slope==F(-1579367,66666600) and const==F(10601179,33333300)
assert slope<0 and 14*slope+const==F(-45439,3333330)<0
print('all q>=14 slope',slope,'constant',const,'q=14 gap',14*slope+const,'PASS')
for q in range(7,14):
    # no fundamental cut <6; common-neighbor leverage upper bound if q<12.
    assert all(j*(7-j)>=6 for j in range(1,q//2+1))
    U=min(F(1),F(2)/(2+F(2,3)*(12-q))) if q<12 else F(1)
    gap=(beta-rho)*q-M-delta*F(q,q-1)+1+lam+F(1,42)+beta*U
    assert gap<0
    print('q',q,'U',U,'gap',gap,'PASS')
print('PASS: all orders, arbitrary original degrees, internal minimum six')
