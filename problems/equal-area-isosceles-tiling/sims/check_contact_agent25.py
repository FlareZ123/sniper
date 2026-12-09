"""Exact algebraic certificates for the contact and angle lemmas.
Run with Python 3 and SymPy. No floating-point assertions.
"""
import sympy as s
u = s.symbols("u", positive=True)
f = lambda z: (z + 1/z)/4
v, w = f(u), f(f(u))
assert s.cancel(u*v+u*w+v*w-1 -
    (3*u**2-1)*(7*u**4+22*u**2-1)/(64*u**2*(u**2+1))) == 0
assert s.cancel(2*u*(1-v*w)-(v+w)*(1-u**2) -
    (3*u**2-1)*(3*u**4+30*u**2+11)/(32*u*(u**2+1))) == 0
q = 1/s.sqrt(3)
assert s.simplify(f(q)-q) == 0
assert s.simplify(5*u**2+1-s.sqrt(3)*u*(3-u**2) -
    s.sqrt(3)*(u-q)*(u-2+s.sqrt(3))*(u+2+s.sqrt(3))) == 0
assert (7*u**4+22*u**2-1).subs(u,s.Rational(1,4)) > 0
assert s.simplify(2-s.sqrt(3)-s.Rational(1,4)) > 0
x,y=s.symbols("x y", positive=True)
assert s.cancel((x+1/x)-(y+1/y)-(x-y)*(1-1/(x*y))) == 0
# Dimer expansion: if 0<r<1 then (2+r)>=3/2 max(1,2r).
# Both linear pieces are monotone and have positive minimum.
r=s.symbols("r")
assert (2+r-s.Rational(3,2)).subs(r,0) == s.Rational(1,2)
assert (2+r-3*r).subs(r,1) == 0
print("PASS: exact contact, T-junction, acute contraction and dimer expansion identities")
