"""Exact rational certificates for the Agent49 Jacobi doubling theorem."""
import sympy as sp
from math import comb, factorial
from fractions import Fraction
X,E=sp.symbols('X E')
U=sp.symbols('U', positive=True)
r=-(1-E*U**2)*(3-(8-E)*U**2+4*E*U**4)/(4*U**2*(1-U**2)**3)
D=-4*r
PD=sp.cancel(-sp.diff(D,U)*U**3*(1-U**2)**4/2).subs(U**2,X)
PN=sp.cancel((3*sp.diff(D,U)**2-4*D**3*(1-U**2)/(1-E*U**2)**2)*U**2*(1-U**2)**8/16).subs(U**2,X)
F=1+(E-sp.Rational(1,2))*X/3-(1-E)*(E+sp.Rational(1,2))*X**2/(5*(1-E*X))
G=sp.cancel(sp.Rational(1,3)-(r.subs(U**2,X)+3/(4*X*F**2))*(1-X)**3/(X*(3-2*E-E*X)**2))
PG=sp.cancel(G*12*(E*X+2*E-3)**2*(4*E**2*X**2-2*E*X**2+20*E*X+3*X**2+5*X-30)**2)
def minimum(P,i,j,m,n):
    Q=sp.Poly(P.subs({X:(X+i)/m,E:(E+j)/n},simultaneous=True),X,E)
    dx,dy=Q.degree(X),Q.degree(E)
    return min(sum(Q.coeff_monomial(X**a*E**b)*sp.Rational(comb(k,a),comb(dx,a))*sp.Rational(comb(l,b),comb(dy,b))
                   for a in range(k+1) for b in range(l+1))
               for k in range(dx+1) for l in range(dy+1))
low=[minimum(PN,i,0,4,1) for i in range(4)]
up=[[minimum(PG,i,j,4,4) for j in range(4)] for i in range(4)]
assert minimum(PD,0,0,1,1)==0
assert low==list(map(sp.Rational,["1539/1024","1/8","3/1024","0"]))
assert up==[[sp.Rational(t) for t in row] for row in [
["1966783761/262144","13730985/4096","268010625/262144","147825/1024"],
["203417/32","4905/2","76575/128","175/4"],
["1300781745/262144","6273081/4096","65621025/262144","3825/1024"],
["899829/256","756","13125/256","0"]]]
assert all(t>=0 for t in low) and all(t>=0 for row in up for t in row)
s=sum((-1)**j*Fraction(361,100)**j/(factorial(j)*factorial(j+1)) for j in range(6))
assert s==Fraction(5335536865199,864000000000000)>0
assert Fraction(40,63)/Fraction(31,10)<Fraction(21,100)
assert (1-Fraction(3,4)/Fraction(27,8)**2)>Fraction(93,100)
assert Fraction(93,100)*3*Fraction(31,10)/40>Fraction(21,100)
print("PASS: 21 exact Bernstein cells; Bessel series and phase constants; no numerical roots")
