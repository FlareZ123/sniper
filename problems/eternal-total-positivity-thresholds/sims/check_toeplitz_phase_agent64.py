import sympy as s
from fractions import Fraction
x,y,z,q,r,d,e,u=s.symbols('x y z q r d e u')
Dplus=(1+z)*(1+x)-(x+y)**2
Dminus=(1-z)*(1-x)-(x-y)**2
H=x**3-2*x*y+x*y**2+(1-x**2)*z
assert s.expand(2*H-(1-x)*Dplus+(1+x)*Dminus)==0
w0=1/q-1
w1=((x+1+y)/q+x)/2
f0=1-x*x; f1=x*x*(1+x)
g0=1-r; g1=r*(y+(x+z)/2)
C1=2*w0*w1-f0*g1-f1*g0
sing={x:1-e,y:1-e*(1+d),z:1-e*d*d}
S=(d**4+2*d**3+3*d**2-2*d+2)*e**2+(-5*d*d+8*d-7)*e+2*(d-1)*(d-3)
assert s.factor(C1.subs({q:y/x**2,r:x*z/y**2}).subs(sing,simultaneous=True)+e*(1-e)*(2-e)*S/(2*(1-e*(1+d))**2))==0
assert s.expand(Dplus.subs(sing,simultaneous=True)+2*e*(d+1)*(d+2*e-3))==0
N=d**6-4*d**5+d**4+5*d**3-2*d**2-d+1
assert s.factor(S.subs(e,1/d**2)-2*N/d**4)==0
assert s.expand(N-((d*d-d-1)*(d**4-3*d**3-d*d+d-2)-2*d-1))==0
rho=1-d*d/(1-x*x)
sub={y:x*x/(1+d),z:rho*x**3/(1+d)**2}
assert s.factor(Dminus.subs(sub,simultaneous=True)-(d+1-x*x)*(1-x*x-d*(2*x*x-1))/((1+d)**2*(1+x)))==0
J=d*((x+1+y)*(1+d)+x)-(1-rho)*x*x*(1+x)-(1-x*x)*rho*(y+(x+z)/2)
P=s.factor(2*(1-x*x)*(1+d)**2*J.subs(sub,simultaneous=True))
P0=-x*(x-1)**2*(x+1)**4-2*(x-1)*(x+1)**3*(x*x-x+1)*d-(x+1)*(3*x**4+3*x**3+6*x*x-4*x-6)*d*d-2*(x+1)*(2*x**3+5*x*x-2*x-3)*d**3-(3*x+2)*(2*x*x-1)*d**4
assert s.expand(P-P0)==0
Q=(1-x*x)*s.diff(P,x)-x*d*s.diff(P,d)
R=503*x**8-406*x**7-699*x**6+324*x**5+450*x**4+4*x**3-112*x*x-40*x-4
assert s.factor(s.resultant(P,Q,d)-32*x**12*(x-1)**5*(x+1)**13*(2*x+1)**2*R)==0
assert s.cancel((1+u)**8*R.subs(x,u/(1+u)))-(20*u**8+4*u**7+381*u**6-1700*u**5-2890*u**4-1732*u**3-504*u*u-72*u-4)==0
# Exact rational bracket, interval arithmetic in expanded x-polynomial.
xl=Fraction(7913015759,10**10);xu=Fraction(7913015760,10**10)
dl=Fraction(13238880,10**8);du=Fraction(13238883,10**8)
assert R.subs(x,xl)<0<R.subs(x,xu)
def mul(I,J):
    p=[a*b for a in I for b in J];return min(p),max(p)
def horner(poly,lo,hi):
    out=(Fraction(0),Fraction(0))
    for coeff in s.Poly(poly,x).all_coeffs():
        out=mul(out,(lo,hi));out=tuple(v+Fraction(coeff) for v in out)
    return out
assert horner(P.subs(d,dl),xl,xu)[1]<0<horner(P.subs(d,du),xl,xu)[0]
assert xu*xu<Fraction(3,4) and du*du<1-xu*xu
assert Fraction(953117062,10**9)<1-du**2/(1-xu**2)<1-dl**2/(1-xl**2)<Fraction(953117085,10**9)
# For general shift limits use c=2/3 and gap A=1-e^-1 in (1/2,3/4).
c=Fraction(2,3)
assert Fraction(1,2)**2<1-c
assert (1/c-1)**2>(1-c)**2
assert (1/c-1)**2> (1-Fraction(1,3))*(1-c)
print('PASS: independent PSD identities, quartic/resultant, exact interval signs, and uniform gap-limit inequalities')
