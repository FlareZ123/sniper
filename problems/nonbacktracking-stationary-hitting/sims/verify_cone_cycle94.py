import sympy as S
from fractions import Fraction as F
from itertools import product
from math import comb
T,X,Y,Z=S.symbols('T X Y Z'); vs=(T,X,Y,Z)
t=T/3;x=t+(1-T)*X/3;y=t+(1-T)*Y/3;h=2*t*(1-(3+Z)/4)
U=lambda x,y:(1-2*t)*(t-h/2)+(x-t)*(y-t)
D=lambda x:(1-t-x)*(x+t-h)
G=S.cancel(((1-x-y)*U(x,y)-D(x)*D(y)+U(x,y)**2)/t)
p=S.Poly(G,vs); deg=p.degree_list();assert deg==(3,2,2,2)
coef={}
for j in product(*[range(n+1) for n in deg]):
    b=sum(c*S.prod(S.Rational(comb(jj,ii),comb(nn,ii)) for jj,ii,nn in zip(j,i,deg)) for i,c in p.terms() if all(ii<=jj for ii,jj in zip(i,j)))
    assert (1296*b).is_Integer
    coef[j]=int(1296*b)
    assert 48-16*j[0]<=coef[j]<=1296
print('108 Bernstein coefficients: lower t(1-3t)/27, upper t')
t=S.symbols('t');h=6*t/17;x=S.Rational(1,4);y=S.Rational(1,6)
c=lambda x,y:1/(1-x-y)
R=lambda x,y:c(x,y)*(U(x,y)-c(x,y)*(D(x)*D(y)-U(x,y)**2))/D(x)
PLL=(R(x,x)-R(x,y)/2)/c(x,x)**2+U(x,x)**2/D(x)
PLH=R(x,y)/(2*c(x,x)*c(x,y))+U(x,x)*U(x,y)/D(x)
assert S.cancel(PLL-U(x,x)-(720*t*t-568*t+119)/(952*(4*t-3)))==0
assert S.cancel(PLH-U(x,y)-(6*t-1)*(24*t-17)/(204*(4*t-3)))==0
assert 568**2-4*720*119<0
# Exact two-class quotient row sums, and small-order exclusions.
for s in (12,18):
    t=F(1,s);h=F(6,17*s);x=F(1,4);y=F(1,6)
    c1=1/(1-t-x);c2=1/(1-t-y);c3=F(12,7);cH=F(3,2)
    Q1=c1+c3;Q2=c2+2*c3;det=Q1*Q2-2*c3*c3
    margin=Q1/det-D(y)-3*U(y,y)
    if s==12:assert margin<0
    if s==18:assert margin<4*cH*U(y,y)/(c2+2*c3+3*cH)
print('PASS: (3,5) low-triangle identities and s=12,18 exclusions')
