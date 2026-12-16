"""Exact switch quartic, stationary resultant, Descartes transform and rational enclosure."""
import sympy as S
from fractions import Fraction as F
x,d,u=S.symbols("x d u")
q=1/(1+d)
rho=1-d*d/(1-x*x)
y=q*x*x
z=rho*q*q*x**3
J=d*((x+1+y)/q+x)-(1-rho)*x*x*(1+x)-(1-x*x)*rho*(y+(x+z)/2)
P=-x*(x-1)**2*(x+1)**4-2*(x-1)*(x+1)**3*(x*x-x+1)*d-(x+1)*(3*x**4+3*x**3+6*x*x-4*x-6)*d*d-2*(x+1)*(2*x**3+5*x*x-2*x-3)*d**3-(3*x+2)*(2*x*x-1)*d**4
assert S.factor(2*(1-x*x)*(1+d)**2*J-P)==0
Q=(1-x*x)*S.diff(P,x)-x*d*S.diff(P,d)
R=503*x**8-406*x**7-699*x**6+324*x**5+450*x**4+4*x**3-112*x*x-40*x-4
assert S.expand(S.resultant(P,Q,d)-32*x**12*(x-1)**5*(x+1)**13*(2*x+1)**2*R)==0
assert S.cancel((1+u)**8*R.subs(x,u/(1+u)))==20*u**8+4*u**7+381*u**6-1700*u**5-2890*u**4-1732*u**3-504*u*u-72*u-4
xl=F(7913015759,10**10);xu=F(7913015760,10**10)
dl=F(13238880,10**8);du=F(13238883,10**8)
def rat(v):return S.Rational(v.numerator,v.denominator)
assert R.subs(x,rat(xl))<0<R.subs(x,rat(xu))
assert 0<dl<du and xu*xu<F(3,4) and du*du<1-xu*xu
def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(a,b):
    v=[s*t for s in a for t in b]
    return min(v),max(v)
def interval_eval(poly):
    v=(F(0),F(0))
    for c in S.Poly(poly,x).all_coeffs():
        c=F(c)
        v=add(mul(v,(xl,xu)),(c,c))
    return v
assert interval_eval(P.subs(d,rat(dl)))[1]<0
assert interval_eval(P.subs(d,rat(du)))[0]>0
lo=1-du*du/(1-xu*xu); hi=1-dl*dl/(1-xl*xl)
assert F(953117062,10**9)<lo<hi<F(953117085,10**9)
print("PASS: exact quartic, stationary resultant, one-sign-variation transform, rational switch minimum enclosure")
