#!/usr/bin/env python3
"""Exact symbolic audit of the one-peak endpoint inequality in issue #5644."""
import sympy as s

p, q, U = s.symbols("p q U", positive=True)
T, t, X = s.symbols("T t X", positive=True)
d, Tn, tn, Xn = s.symbols("d Tn tn Xn", positive=True)

# Coordinates and quantities exactly as in Section 1 of the disjoint-arc proof.
U_pq = (1 - p*q)/(p + q)
x, y, z = p*q, U_pq*q, U_pq*p
h = s.factor(z * 2*p/(1+p**2))
l = s.factor(z * (1-p**2)/(1+p**2) - x)
A = s.factor(z * 2*U_pq/(1+U_pq**2))
Y = s.factor(y + z*(U_pq**2-1)/(1+U_pq**2))
L = 1 - (p+q)**2 - p**2*q**2
D = (1+p**2)**2*(1+q**2) - 4*(p+q)**2

# Exact source identities: l>0 iff L>0; D is the near-base high condition.
assert s.factor(l - p*L/((p+q)*(1+p**2))) == 0
assert s.factor(((1+U_pq**2)*(1+p**2)-4) - D/(p+q)**2) == 0

# Strong endpoint estimate. Put T=U^2, t=U*p, and
# X=T+t^2*(1+1/T)-3; the high condition is exactly X>0.
Texpr = U**2
t_expr = U*p
Xexpr = Texpr + t_expr**2*(1+1/Texpr) - 3
Qnum = (T-1)**2 + (1-t)*(2*(T-1)*(T+1) + (1-t)*(3*T+1))
cert = T**2*X + t*Qnum
ratio = s.factor((2*A/h - 1 - Y/l).subs({
    p: t_expr/U, q: U*(1-t_expr)/(Texpr+t_expr)
}))
expected = s.factor(
    (U*(1-t_expr)/(Texpr+t_expr)) * (1+(t_expr/U)**2)**2 * cert.subs(
        {T:Texpr,t:t_expr,X:Xexpr}) /
    ((t_expr/U) * (1+(U*(1-t_expr)/(Texpr+t_expr))**2) *
     (1-(t_expr/U+U*(1-t_expr)/(Texpr+t_expr))**2-
      (t_expr/U)**2*(U*(1-t_expr)/(Texpr+t_expr))**2) *
     U*(U+t_expr/U)**3*Texpr)
)
assert s.factor(ratio-expected) == 0

# Denominator clearing: d^4 * cert(Tn/d,tn/d,Xn/d) is the Lean integer polynomial.
cert_rational = cert.subs({T:Tn/d,t:tn/d,X:Xn/d})
cert_integer = (
    d*Tn*Tn*Xn + tn*d*(Tn-d)*(Tn-d)
    + 2*tn*(d-tn)*(Tn-d)*(Tn+d)
    + tn*(d-tn)*(d-tn)*(3*Tn+d)
)
assert s.factor(d**4*cert_rational-cert_integer) == 0

# Independently verify the compact endpoint identity in the issue reviewer's notation.
# The manuscript's Y is F_y+l; the reviewer's Y is F_y.
Yf = s.factor(Y - l)
G = 1-p**2-2*p*q-3*q**2-3*p**2*q**2
prefactor = 2*p**2*(1-p*q)**2/((p+q)*(1+p**2)**2*(1+q**2))
assert s.factor(2*A*l-h*(l+Yf)-prefactor*G) == 0

# The original manuscript's P-sign factorization is also correct as written.
P = 3*p**2*q**4 - 6*p**2*q**2 - p**2 - 4*p*q**3 + 4*p*q + 3*q**4 + 2*q**2 - 1
bracket = p**3*(1+q**2)**2 + p*(5*q**4-6*q**2-3) - 12*q**3 - 4*q
assert s.factor(P+(1+q**2)*D-p*bracket) == 0
assert s.factor(
    (p**2*(1+q**2)**2 + 5*q**4-6*q**2-3)
    - 2*(q**2-1)*(3*q**2+1) - (p**2-1)*(1+q**2)**2
) == 0

# Exact rational sanity point from the independent review comment.
p0, q0 = s.Rational(1,2), s.Rational(1,20)
U0 = (1-p0*q0)/(p0+q0)
vals = {p:p0, q:q0, U:U0}
h0, l0, A0, Y0 = [s.factor(v.subs(vals)) for v in (h,l,A,Y)]
rho0 = s.sqrt(h0**2+l0**2)
margin0 = s.simplify(A0*(l0+rho0)-h0*(l0+Y0))
assert U0 == s.Rational(39,22)
assert U0**2 > s.Rational(5,2)
assert (1+U0**2)*(1+p0**2) > 4
assert s.ask(s.Q.positive(margin0)) is True

print("PASS: exact coordinate, D, compact endpoint, stronger ratio and denominator-clearing identities")
print("PASS: original P-factorization/sign and rational sanity point")
print(f"sanity point U={U0}; exact endpoint margin={margin0}")
