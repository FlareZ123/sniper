#!/usr/bin/env python3
"""Independent exact checks for Agent48 B review and rank-two TP4 companion."""
import sympy as s
x,y,z,q,r,d,e,u=s.symbols('x y z q r d e u')
Dm=(1-z)*(1-x)-(x-y)**2
Dp=(1+z)*(1+x)-(x+y)**2
H=x**3-2*x*y+x*y*y+(1-x*x)*z
assert s.expand(2*H-((1-x)*Dp-(1+x)*Dm))==0
f0=1-x*x; f1=x*x*(1+x)
g0=1-r; g1=r*(y+(x+z)/2)
w0=1/q-1;w1=((x+1+y)/q+x)/2
C0=w0*w0-f0*g0; C1=2*w0*w1-f0*g1-f1*g0
subs={q:y/x**2,r:x*z/y**2}
assert s.factor(C0.subs(subs)-x*H/y**2)==0
S=(d**4+2*d**3+3*d*d-2*d+2)*e**2+(-5*d*d+8*d-7)*e+2*(d-1)*(d-3)
face={x:1-e,y:1-e*(1+d),z:1-e*d*d}
assert s.factor(C1.subs(subs).subs(face, simultaneous=True)+e*(1-e)*(2-e)*S/(2*(1-e*(1+d))**2))==0
N=(d*d-d-1)*(d**4-3*d**3-d*d+d-2)-2*d-1
assert s.factor(S.subs(e,1/d**2)-2*N/d**4)==0
assert s.factor(Dp.subs(face,simultaneous=True)+2*e*(d+1)*(d+2*e-3))==0
params={y:q*x*x,z:r*q*q*x**3}
c=x+r*(1-x)
assert s.expand(Dm.subs(params,simultaneous=True)-(1-x-x*x+2*x**3*q-c*x**3*q*q))==0
rho=1-d*d/(1-x*x);q0=1/(1+d)
assert s.factor(Dm.subs(params,simultaneous=True).subs({q:q0,r:rho})-(d+1-x*x)*(1-x*x-d*(2*x*x-1))/((1+d)**2*(1+x)))==0
J=d*((x+1+y)/q+x)-(1-r)*x*x*(1+x)-(1-x*x)*r*(y+(x+z)/2)
P=s.factor(2*(1-x*x)*(1+d)**2*J.subs(params,simultaneous=True).subs({q:q0,r:rho}))
P0=-x*(x-1)**2*(x+1)**4-2*(x-1)*(x+1)**3*(x*x-x+1)*d-(x+1)*(3*x**4+3*x**3+6*x*x-4*x-6)*d*d-2*(x+1)*(2*x**3+5*x*x-2*x-3)*d**3-(3*x+2)*(2*x*x-1)*d**4
assert s.expand(P-P0)==0
R=503*x**8-406*x**7-699*x**6+324*x**5+450*x**4+4*x**3-112*x*x-40*x-4
res=s.resultant(P,(1-x*x)*s.diff(P,x)-x*d*s.diff(P,d),d)
assert s.factor(res-32*x**12*(x-1)**5*(x+1)**13*(2*x+1)**2*R)==0
assert s.cancel((1+u)**8*R.subs(x,u/(1+u)))-(20*u**8+4*u**7+381*u**6-1700*u**5-2890*u**4-1732*u**3-504*u*u-72*u-4)==0
# Interval polynomial by shifting to lower endpoint; exact rational sign bound.
lo=s.Rational('0.7913015759'); hi=s.Rational('0.7913015760')
dl=s.Rational('0.13238880'); dh=s.Rational('0.13238883')
assert R.subs(x,lo)<0<R.subs(x,hi)
def interval(expr):
    p=s.Poly(expr.subs(x,lo+u*(hi-lo)),u)
    terms=[coef for (_,),coef in p.terms() if _>0]
    z0=p.nth(0)
    return z0+sum(min(0,k) for k in terms),z0+sum(max(0,k) for k in terms)
assert interval(P.subs(d,dl))[1]<0<interval(P.subs(d,dh))[0]
rl=1-dh**2/(1-hi**2);rh=1-dl**2/(1-lo**2)
assert s.Rational('.953117062')<rl<=rh<s.Rational('.953117085')
print('PASS: reflection identity, singular-face slope and factorization, feasible endpoint, switch quartic/resultant, Descartes polynomial, exact rational boxes')
# Independent rank-two slope identity: a+c=2*x*b, a*c=b*b-(1-x*x).
a,b,c=s.symbols('a b c'); h=1-x*x
numer=b*((1+2*x)*b*b+a*c)-(1+x)*(a*(a*a-h)+c*(c*c-h))
gb=s.groebner([a+c-2*x*b,a*c-b*b+h],a,c,b,x)
assert gb.reduce(s.expand(numer-b*h*(2*x+1)**2*(2*b*b-1)))[1]==0
print('PASS: rank-two all-offset slope identity')
