"""Exact checks for arbitrary-gauge cubic rigidity and its energy barrier.

No numerical quadrature. Geometry, zero multiplicity, and the C2 jet argument
remain in the accompanying proofs.
"""

import sympy as S


def check(label, expression):
    assert S.factor(expression) == 0, (label, S.factor(expression))
    print("PASS", label)


z1, z2, c1, c2 = S.symbols("z1 z2 c1 c2")
A, B, C, D = S.symbols("A B C D")


def P(f):
    return -z2 * S.diff(f, c1) + z1 * S.diff(f, c2)


def Q(f):
    return -c2 * S.diff(f, z1) + c1 * S.diff(f, z2)


G = A * (z1**2*c1 - 2*z1*z2*c2) + B*z1**2*c2 \
    + C*z2**2*c1 + D*(z2**2*c2 - 2*z1*z2*c1)
p = B*z1**3 - 3*A*z1**2*z2 + 3*D*z1*z2**2 - C*z2**3
check("general cubic harmonicity", S.diff(G, z1, c1) + S.diff(G, z2, c2))
check("general cubic P image", P(G) - p)
check("general cubic QP eigenvalue", Q(p) + 3*G)
check("general cubic highest weight", P(p))

g = z1**2*c2
check("canonical p", P(g) - z1**3)
check("canonical u", Q(Q(g)) - 2*c2**3)
check("canonical v", Q(P(g)) + 3*z1**2*c2)
check("canonical w", P(P(g)))

a, b, s = S.symbols("a b s")
null = (Q(P(g)) - 2*a*P(g))**2 - Q(Q(g))*(P(P(g))+4*b*P(g)) - 4*s*P(g)**2
divided = 9*z1*c2**2 + 12*a*z1**2*c2 + 4*(a*a-s)*z1**3 - 8*b*c2**3
check("exact divided self-null equation", null - z1**3*divided)
check("canonical first derivative", Q(z1/c2) + 1)
check("forced negative ell", S.Rational(1,2)-S.Rational(9,8)+S.Rational(5,8))

t, a0, b0 = S.symbols("t a0 b0", real=True)
E = a0+b0*t
ell = S.Rational(1,2)-b0*b0*t*(1-t)/E**2+(1-2*t)*b0/E
s_abs = b0*b0*t*(1-t)/E**2
check("positive Schur minus", 2*E*(ell-s_abs)-(a0-b0*t)*(a0+2*b0-b0*t)/E)
check("positive Schur plus", 2*E*(ell+s_abs)-(a0+2*b0-3*b0*t))
integrand = E**2*(9*t*t*(1-t)-2*(1-t)**3) \
    - 12*b0*E*t**3*(1-t)-4*b0*b0*t**4*(1-t)
J = S.integrate(integrand, (t, 0, 1))
bound = S.integrate(4*b0*b0*t**4*(1-t), (t, 0, 1))
check("exact J integral", J-(15*a0*a0+6*a0*b0-16*b0*b0)/60)
check("exact absolute-value bound", bound-2*b0*b0/15)
check("exact coercivity difference", J-bound-(5*a0*a0+2*a0*b0-8*b0*b0)/20)
example = {a0: S.Integer(1), b0: S.Rational(19,20)}
check("rational J", J.subs(example)-S.Rational(313,3000))
check("rational bound", bound.subs(example)-S.Rational(361,3000))
check("strict rational failure", (J-bound).subs(example)+S.Rational(2,125))
print("19 exact checks passed")
