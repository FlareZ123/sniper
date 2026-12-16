#!/usr/bin/env python3
"""Reproduce the exact partial reduction for adjacent-extra orbit 11.

Run from this directory with SymPy installed. The source System is
six_depend37.System; p=None requests characteristic-zero polynomial rings.
This script does not claim that the remaining q(t0)q(t1)!=0 branch is empty.
"""
import sympy as sp
from six_depend37 import System


def unit_ideal(polys, generators, extension=None):
    kwargs = {"order": "grevlex"}
    if extension is not None:
        kwargs["extension"] = extension
    basis = sp.groebner(polys, *generators, **kwargs)
    if not basis.contains(sp.Integer(1)):
        raise AssertionError("expected unit ideal, got a non-unit Groebner basis")
    return basis


S = System("adj", 11, None, 0)
S.init()
t0, t1, t2, t3 = S.var
eqs = {name: poly.as_expr() for name, poly in S.polys}
E03, E12 = eqs["E03"], eqs["E12"]
S0127 = S.sphere(9, (0, 1, 2, 7)).as_expr()
S0137 = S.sphere(9, (0, 1, 3, 7)).as_expr()
S2347 = S.sphere(9, (2, 3, 4, 7)).as_expr()

q0 = 7*t0**2 - 6*t0 - 5
q1 = 7*t1**2 - 6*t1 - 5
F0 = sp.cancel(S0127 / (27648000000*q0))
F1 = sp.cancel(S0137 / (27648000000*q1))

assert sp.expand(S0127 - 27648000000*q0*F0) == 0
assert sp.expand(S0137 - 27648000000*q1*F1) == 0
assert sp.factor(sp.discriminant(E03, t3) -
                 57600*(t0**2 + 6*t0 + 1)*(5*t0**2 - 6*t0 + 5)) == 0
assert sp.factor(sp.discriminant(E12, t2) -
                 57600*(t1**2 + 6*t1 + 1)*(5*t1**2 - 6*t1 + 5)) == 0

R0 = sp.factor(sp.resultant(E12, F0, t2))
R1 = sp.factor(sp.resultant(E03, F1, t3))
P0 = sp.cancel(R0 / ((t1 + 1)**2*(5*t1**2 - 6*t1 + 5)**3))
P1 = sp.cancel(R1 / ((t0 + 1)**2*(5*t0**2 - 6*t0 + 5)**3))
assert sp.simplify(P1 - P0.xreplace({t0: t1, t1: t0})) == 0
H = sp.cancel((P0 - P1) / (t0 - t1))
assert sp.expand(P0 - P1 - (t0 - t1)*H) == 0

# Branch q(t0)=q(t1)=0.
GA = unit_ideal([q0, q1, E03, E12, S2347], (t0, t1, t2, t3))

t_plus = (3 + 2*sp.sqrt(11)) / 7

# Branch q(t0)=0, q(t1)!=0. The discriminant condition selects t_plus.
GB = unit_ideal(
    [P1.subs(t0, t_plus), E12, E03.subs(t0, t_plus),
     S2347.subs(t0, t_plus)],
    (t1, t2, t3),
    extension=sp.sqrt(11),
)

# Branch q(t1)=0, q(t0)!=0. The symmetric resultant selects P0.
GC = unit_ideal(
    [P0.subs(t1, t_plus), E12.subs(t1, t_plus), E03,
     S2347.subs(t1, t_plus)],
    (t0, t2, t3),
    extension=sp.sqrt(11),
)

print("orbit 11: exact factorization and discriminant identities verified")
print("branch q0=q1=0: unit ideal, basis length", len(GA))
print("branch q0=0, q1!=0: unit ideal over Q(sqrt(11)), basis length", len(GB))
print("branch q1=0, q0!=0: unit ideal over Q(sqrt(11)), basis length", len(GC))
print("remaining branch: q0*q1!=0 and F0=F1=0; not resolved")
