"""Exact rational certificate for seven inequalities in the p=8 universal theorem."""
import sympy as sp

u = sp.symbols("u")
c = (1-u)/2
z = (1+u)/2
kappa = (17+18*u-15*u*u)/32
y = u*kappa
x = (z-y)/2
F = 2*c*c/(x*(x+c)) + u/(kappa*(y+c))
A = c*c*(2*x+c)/(2*x*x*(x+c)**2)
D = (2*y+c)/(2*kappa*kappa*(y+c)**2)
Eb = c*c/(2*x*(x+c)**2)
Es = u/(2*kappa*(y+c)**2)
E = 2*Eb+Es

def bernstein(expr):
    """Bernstein coefficients after u=t/3, entire unit interval."""
    poly = sp.Poly(expr, u)
    n = poly.degree()
    return [sum(poly.nth(i)*sp.binomial(j,i)/(3**i*sp.binomial(n,i))
                for i in range(j+1)) for j in range(n+1)]

for name, p in (("x",x), ("kappa-1/2",kappa-sp.Rational(1,2)),
                ("c",c), ("y+c",y+c)):
    assert min(bernstein(p)) > 0, name

inequalities = {
    "common tangent": A-D,
    "global budget": sp.Rational(3,8)*F**3-(A*z+E*c)**2,
    "two-group mode": 2*A*E-E**2-c*F**3,
    "default slack": 7*A*E-2*F**3,
    "large private slack": 7*A*(E-Eb)-2*z*F**3,
    "residual private slack": 7*A*(E-Es)-2*(1-u)*F**3,
    "pair private slack": 49*A*A*(A*A-c*F**3)-(7*A*(A-2*E)+4*z*F**3)**2,
}
for name, expr in inequalities.items():
    num, den = sp.fraction(sp.factor(expr))
    assert den.subs(u,0) != 0
    sign = 1 if den.subs(u,0)>0 else -1
    bn, bd = bernstein(sign*num), bernstein(sign*den)
    assert min(bn) >= 0, name
    assert min(bd) > 0, name
    print(name, "degrees", len(bn)-1, len(bd)-1,
          "zero numerator coefficients", sum(v==0 for v in bn))
print("PASS: all seven rational inequalities on [0,1/3]")
