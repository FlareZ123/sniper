"""Exact scalar algebra for the weak first-Hopf cubic obstruction.

This checks the polar determinant coefficients, the independent complex-null
reduction, and the integrating-factor algebra. It does not formalize weak
mixed-area convergence, convexity, root counting, or the divergent integral.
"""

import sympy as s

t = s.symbols("t", positive=True)
a, ap, app, lam = s.symbols("a ap app lam", real=True)
b = t**2 / (1 + t**2)
bp, bpp = s.diff(b, t), s.diff(b, t, 2)
P, Q = ap, a - t*ap
A = s.diag(app, P/t, Q)
Bc = s.Matrix([[bpp, 0, 0],
               [0, bp/t - 4*b/t**2, 2*b/t],
               [0, 2*b/t, -t*bp]])
Bs = s.Matrix([[0, -2*(bp/t - b/t**2), bp],
               [-2*(bp/t - b/t**2), 0, 0],
               [bp, 0, 0]])


def check(label, residual):
    assert s.factor(residual) == 0, (label, s.factor(residual))
    print("PASS", label)


Dc = bpp*((bp/t - 4*b/t**2)*Q - P*bp) - app*(bp - 2*b/t)**2
Ds = -(P/t)*bp**2 - 4*Q*(bp/t - b/t**2)**2
for label, B, D in (("cosine determinant coefficient", Bc, Dc),
                     ("sine determinant coefficient", Bs, Ds)):
    coefficient = s.Poly((A + lam*B).det(), lam).coeff_monomial(lam**2)
    check(label, coefficient - D)

ode = t**3*(1+t**2)*app + (t**4+5*t**2-4)*ap - t*(t**2+5)*a
check("difference gives the weak cubic ODE",
      Dc - Ds + 4*t**3*ode/(1+t**2)**5)

# Replace the angular mode (2,-1) by (2,+1), i.e. conjugate z2.
# A torus-invariant gauge is unchanged; only these two matrix signs change.
Bc_plus = Bc.copy()
Bc_plus[1,2] = Bc_plus[2,1] = -2*b/t
Bs_plus = Bs.copy()
Bs_plus[0,2] = Bs_plus[2,0] = -bp
check("holomorphic cubic cosine angular-sign invariance",
      s.trace(A*Bc_plus.cofactor_matrix())-Dc)
check("holomorphic cubic sine angular-sign invariance",
      s.trace(A*Bs_plus.cofactor_matrix())-Ds)

coefficients = (t**3*(1+t**2), t**4+5*t**2-4, -t*(t**2+5))
assert tuple(s.diff(ode, jet) for jet in (app, ap, a)) == coefficients
print("PASS ODE coefficient polynomials")

# Independent reduction of E v^2 - 4p[(QE)v+(PE)u] - 4p^2 Q^2E.
# On the real meridian, z1=t*z2, p=t^3*z2^3, v=-3*t^2*z2^3,
# u=2*z2^3. Divide the null expression by z2^7.
qe = (t*a - (1+t**2)*ap)/2
qqe = ((1+t**2)**2*app + (t**3 - 1/t)*ap - t**2*a)/4
null = 9*t**4*a - 4*t**3*((-3*t**2)*qe + 2*qe) - 4*t**6*qqe
check("independent complex-null reduction", null + t**3*(1+t**2)*ode)

log_mu_prime = 9/t - 4/t**3 - 8*t/(1+t**2)
P_ode = coefficients[1]/coefficients[0]
Q_ode = (t**2+5)/(t**2*(1+t**2))
check("integrating-factor logarithmic derivative", log_mu_prime-P_ode)
check("positive zeroth-order coefficient", Q_ode + coefficients[2]/coefficients[0])
mu = t**9*s.exp(2/t**2)/(1+t**2)**4
check("actual integrating-factor derivative", s.diff(mu, t)-mu*P_ode)
check("positive divergent-integrand factor",
      mu*Q_ode - t**7*s.exp(2/t**2)*(t**2+5)/(1+t**2)**5)

# Standard symmetric mixed area: D(A,B,B)=q_A(B)/3.
# Hence the even determinant difference is q_A(B)=3D(A,B,B).
a00,a01,a02,a11,a12,a22 = s.symbols("a00 a01 a02 a11 a12 a22")
b00,b01,b02,b11,b12,b22 = s.symbols("b00 b01 b02 b11 b12 b22")
AA=s.Matrix([[a00,a01,a02],[a01,a11,a12],[a02,a12,a22]])
BB=s.Matrix([[b00,b01,b02],[b01,b11,b12],[b02,b12,b22]])
cofactor_contraction=s.trace(AA*BB.cofactor_matrix())
check("mixed-area factor three",
      (AA+BB).det()+(AA-BB).det()-2*AA.det()-2*cofactor_contraction)

print("All twelve exact scalar/matrix checks passed.")
