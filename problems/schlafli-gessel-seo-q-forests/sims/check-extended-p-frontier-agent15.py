#!/usr/bin/env python3
"""Exact rational/symbolic checks for the extended rho=0 frontier."""
from fractions import Fraction as Q
from math import isqrt
import sympy as sp

p,L,t=sp.symbols('p L t')
D=(p-1)*L**4+(-2*p**2+6*p+12)*L**3+(9*p**3+15*p**2+16*p+8)*L**2+(6*p**5+12*p**4+14*p**3+10*p**2+4*p+2)*L+p**7+3*p**6+4*p**5+4*p**4+3*p**3+p**2
B=sp.Matrix(3,3,lambda i,j:p**((i-j)**2)*(1+L*p**(i+j-4))**(i+j))
assert sp.cancel(B.det()-(1-p)**3/p**2*D)==0
N=(L+p**3)*(L+p)**3-(L+p**2)**4
assert sp.expand(N-(1-p)*p*(L+p**3)*(L+p)**2)==sp.expand(p*(p-2)*(p-1)*L**3+p**2*(p-1)*(p**2-3*p-1)*L**2-p**4*(p-1)*(2*p+1)*L-p**7*(p-1))
N0=(L+p**3)*(L+1)**4-(L+p**2)**2*(L+p)**3
assert sp.expand(N0)==sp.expand((p-1)*(p**2-p-4)*L**4-(p-1)*(p**3+3*p**2+6*p+6)*L**3-(p-1)*(3*p**4+9*p**3+4*p**2+4*p+4)*L**2-(p-1)*(3*p**5+5*p**4+5*p**3+p**2+p+1)*L-p**3*(p-1)*(p+1)*(p**2+1))
Qphi=sp.expand((2*L+p**2+p**3)*(1+L)*sp.diff(D,L)-(2*(1+L)+4*(2*L+p**2+p**3))*D)
assert Qphi==sp.expand((2-2*p)*L**5+(8*p**2-18*p-54)*L**4+(2*p**5-72*p**3-114*p**2-72*p)*L**3+(-18*p**6-102*p**5-146*p**4-88*p**3-30*p**2)*L**2+(-18*p**8-64*p**7-90*p**6-64*p**5-20*p**4)*L-4*p**10-16*p**9-22*p**8-16*p**7-8*p**6+2*p**4)

def upper(poly,a,b):
    return sum(Q(int(c))*((b if c>0 else a)**k[0]) for k,c in sp.Poly(poly,p).terms())
for a,b,cut in [(Q(0),Q(1,16),15),(Q(1,16),Q(1,4),40),(Q(1,2),Q(5,8),60)]:
    bounds=[upper(f,a,b) for f in sp.Poly(sp.expand(D.subs(L,cut+t)),t).all_coeffs()]
    assert max(bounds)<0
    print('permanent exclusion',a,b,cut,'PASS')
def prod(xs):
    r=Q(1)
    for x in xs:r*=x
    return r
P=Q(5,8)
C=prod(1-P**(2*j) for j in range(1,41))*(1-P**82/(1-P**2))
H=prod(1-P**(2*j-1) for j in range(1,41))*(1-P**81/(1-P**2))
assert C>Q(2,5) and C*H**2>Q(1,50)
assert 18*P**242<Q(1,2**130)
def tails(a,b,N,Z,M,dmax):
    S=1+2/a+2+2*b**3/(1-b)
    near=2*Z*(2*N+3)*b**(2*N-5)*S
    far=4*M*b**((N//2+1)**2)
    assert Z*(2*N+3)*b**(N-5)<Q(1,2)
    return near+far,near/Z+dmax*far
r,_=tails(Q(1,16),Q(1,4),18,40,2**28,4096);assert r<Q(1,2**15)
r,rp=tails(Q(1,16),Q(1,4),24,40,2**28,4096);assert r<Q(1,2**27) and rp<Q(1,2**32)
r,_=tails(Q(1,2),Q(5,8),32,10,2**36,8);assert r<Q(1,2**26)
r,rp=tails(Q(1,2),Q(5,8),40,10,2**36,8);assert r<Q(1,2**36) and rp<Q(1,2**39)
assert Q(1,50*2**18)>Q(1,2**26) and Q(1,50*2**6)-Q(1,2**26)>Q(1,2**12)
print('extended Gaussian constants PASS')

P=Q(1,16)
# The common original tail (indices >=3) and its shifted derivative.
M=1/(1-6*15*P**2)
assert 2*M*(P+P**4/(1-P**5))<Q(1,5)
assert Q(1,5)*6*P**2<Q(1,200)
assert (Q(17,32))**2/(1-P)<Q(3,5)**2
assert (Q(1,4)+P**2)**2<Q(1,8)
assert (16*P**6+Q(9,4)*P**2)/Q(3,4)<Q(3,8)
assert (P**2+P)**2/(1-P)<Q(1,8)**2
assert (P**4/64+Q(41,16)**2*P/3)/Q(3,4)<Q(3,4)
# Small L row-norm estimates after summing geometric Gaussian tails.
assert P**6*(P+Q(1,4))**3+P**16*Q(5,4)**4+4*P**25<P**5
assert Q(5,4)**4*P**4+4*P**9<3*P**4
assert (P+P**4/(1-P**5))*Q(9,8)<Q(5,4)*P
assert P**5*(P**2+Q(1,4))**2+P**13*(P+Q(1,4))**3+4*P**25<P**4
assert P*(P+Q(1,4))**3+Q(5,4)**4*P**9+4*P**16<P/16
assert Q(5,4)**4*P+Q(9,8)*P**4/(1-P**5)<Q(5,2)*P

# L in [1/4,15]. Tail bounds after cancellation/scaling.
assert 28>(1+15*P)**5
assert M/Q(5,4)**2<1
assert 16**4*P**15+56*P**24<Q(1,2**40)
assert 112*P**10+14*P**17<Q(1,2**32)
assert P**4/(1-P**5)<Q(1,2**15)
assert Q(15,16)*2/(Q(65,64)**2*15)>Q(1,9)
assert P**5*(15+P)**3+Q(1,2**40)<Q(1,250)
assert P**5*16**4/15+Q(1,2**32)<Q(1,200)
assert P**6*(15+P)**3+Q(1,2**40)<Q(1,4000)
assert Q(4,5)-Q(1,4000)**2-Q(9,1000)**2*9>Q(3,4)
assert 3*Q(65,64)/(2*(1-P))<2
def xmax(a,b):return max((1+a)**4/a,(1+b)**4/b)
def ymax(a,b):return P*max((1+P*a)**5/(1+a)**2,(1+P*b)**5/(1+b)**2)
for a,b in [(Q(1,4),Q(1)),(Q(1),Q(4)),(Q(4),Q(8)),(Q(8),Q(12))]:
    x0=(b+P)**3
    x=P**5*(xmax(a,b)+x0)+Q(1,2**31)
    y=ymax(a,b)+P**6*x0+Q(1,2**14)
    z=y+2*x
    phi=Q(75,176)*(8*b+2)/(1+b)**4
    assert z*z/Q(3,4)<phi
assert ymax(Q(12),Q(15))+Q(1,2**15)<Q(1,100)
assert P**2/12**2<Q(1,30000)
assert 3*P/(Q(11,4)*12**2)+2*P**2/(Q(11,4)*12**3)+Q(2,12*13)+P**2/(2*12**2)<Q(3,200)
assert Q(9,1000)/3+Q(1,30000)*Q(1,250)<Q(31,10000)
assert (Q(1,100)+Q(1,4000))/3+Q(1,72)*Q(1,4000)<Q(7,2000)
assert Q(7,2000)+2*Q(31,10000)+Q(3,100)*Q(9,1000)<Q(1,100)
assert Q(1,200)+2*Q(1,4000)**2/3+2*Q(9,1000)*Q(31,10000)*9+Q(9,1000)**2*9/6<Q(3,500)
assert 23*Q(225,256)*Q(225,16**5)/Q(129,64)**2>Q(1,1000)
assert 2*Q(113,4000)*Q(1,100)/Q(3,4)+Q(3,500)*Q(113,4000)**2/Q(3,4)**2<Q(1,1000)
print('analytic shifted crossing PASS')

# Unshifted: exact upper bounds for the four terms in the cancelled cross row.
def sqrt_up(x,scale=10**6):
    n=(x.numerator*scale**2+x.denominator-1)//x.denominator
    return Q(isqrt(n)+1,scale)
for a,b,cap in [(Q(1,4),Q(1),Q(1,10)),(Q(1),Q(15),Q(9,40))]:
    c=min(max(Q(4),a),b)
    terms=[16*P**4*b**3/(1+P*b)**5,36*P**4*c/(1+P*c)**5,16*P**4/a/(1+P*a)**5,P**4/a**3/(1+P*a)**5]
    assert sum(sqrt_up(x) for x in terms)<cap
assert P**5*(15+P)**6/(15*(1+15*P)**5)<Q(19,100)**2
assert 2*16**4*P**10+112*P**17<Q(1,10**6)
assert P**5*(15+P**2)**2+P**13*(15+P)**3+2*16**4*P**20<Q(1,4000)
assert 224*P**5+25*P**10+Q(1,10**6)<Q(1,1000)
assert 4*P**5<Q(1,500)**2
assert Q(1,4000)+Q(1,500)*Q(1,5)<Q(1,1000)
assert Q(4,5)-Q(1,5)**2>Q(3,4)
assert Q(11,4)/(15*(1+P**3)*(1+P)**3)>Q(1,8)
assert (Q(1,1000)**2+Q(1,4)**2)/Q(3,4)<Q(15,128)
print('analytic unshifted positivity PASS')
