"""Exact Bernstein certificate for the sharp height-four weighted radius-eight/nine theorem.

Uses exact SymPy integer/rational arithmetic only. Run with Python 3 and
SymPy 1.14.0. No floating point approximations or optimization.
"""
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
E = c*c/(x*(x+c)**2) + u/(2*kappa*(y+c)**2)

def bernstein(expr):
    """Bernstein coefficients after u=t/3 on the full unit interval."""
    poly = sp.Poly(expr, u)
    n = poly.degree()
    return [
        sum(poly.nth(i)*sp.binomial(j,i)/(3**i*sp.binomial(n,i))
            for i in range(j+1))
        for j in range(n+1)
    ]

# Reference allocation positivity; y is zero only at the allowed endpoint.
for name, p in (("x",x), ("kappa",kappa), ("c",c), ("y+c",y+c)):
    assert min(bernstein(p)) > 0, name

inequalities = {
    "common tangent": A-D,
    "global budget": sp.Rational(3,8)*F**3-(A*z+E*c)**2,
    "two-group mode": 2*A*E-E**2-c*F**3,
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
print("PASS: all three rational inequalities on [0,1/3]")
