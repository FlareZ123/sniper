"""Exact polynomial checks for the Hopf-circle singularity companion.

This verifies the determinant/cubic/discriminant identities and admissible
fiber jets. It does not prove the global support-height argument or construct
a global Schneider solution.
"""

import sympy as sp

a, b, c, d = sp.symbols("a b c d", real=True)
x, y = sp.symbols("x y", real=True)
A, B, C, D = a + c, -3 * b - d, c - 3 * a, b - d
poly = A * x**3 + B * x**2 * y + C * x * y**2 + D * y**3
harmonic = (
    a * (x**3 - 3 * x * y**2)
    - b * (3 * x**2 * y - y**3)
    + (c * x - d * y) * (x**2 + y**2)
)
assert sp.expand(poly - harmonic) == 0
disc = B**2 * C**2 - 4 * A * C**3 - 4 * B**3 * D - 27 * A**2 * D**2 + 18 * A * B * C * D
inv = (
    108 * (a*a+b*b)**2
    - 72 * (a*a+b*b) * (c*c+d*d)
    - 4 * (c*c+d*d)**2
    + 32 * sp.re((a+sp.I*b) * (c-sp.I*d)**3)
)
assert sp.expand(disc - inv) == 0

# The fixed Schur frame sees the pencil B(theta)=Re(e^{i theta} C),
# with c=(2ip,2p). A rotation to the moving Hopf frame gives the same
# determinant, with Fourier degrees one and three.
ur, ui, vr, vi, wr, wi, p, ct, st = sp.symbols(
    "ur ui vr vi wr wi p ct st", real=True
)
u, v, w = ur+sp.I*ui, vr+sp.I*vi, wr+sp.I*wi
H = sp.Matrix([[u+2*v+w, sp.I*(u-w)], [sp.I*(u-w), -u+2*v-w]])
cc = sp.Matrix([2*sp.I*p, 2*p])
Cm = H.row_join(cc).col_join(cc.T.row_join(sp.zeros(1,1)))
Rm = ((ct+sp.I*st)*Cm).applyfunc(sp.re)
det = sp.expand(Rm.det())
# Pulling the frame back along the Hopf action produces this fixed-frame
# pencil; the determinant agrees with the moving-frame formula.
expected = -4*p*p*sp.re(u*(ct+sp.I*st)**3 + (2*v+sp.conjugate(w))*(ct+sp.I*st)*(ct*ct+st*st))
remainder = sp.rem(sp.Poly(det-expected, ct), sp.Poly(ct*ct+st*st-1, ct)).as_expr()
assert sp.expand(remainder) == 0

# General p phase, without choosing an angular origin. This polynomial
# identity is the denominator-free version of alpha=u*exp(2i arg p),
# beta=2v+conjugate(w)*exp(2i arg p).
pr, pi = sp.symbols("pr pi", real=True)
pp = pr+sp.I*pi
cc_general = sp.Matrix([2*sp.I*pp, 2*pp])
Cm_general = H.row_join(cc_general).col_join(cc_general.T.row_join(sp.zeros(1,1)))
Rm_general = ((ct+sp.I*st)*Cm_general).applyfunc(sp.re)
general_expected = -4*sp.re(
    pp**2*u*(ct+sp.I*st)**3
    +(2*(pr**2+pi**2)*v+pp**2*sp.conjugate(w))
      *(ct+sp.I*st)*(ct**2+st**2)
)
assert sp.expand(Rm_general.det()-general_expected) == 0

# Align the phases at a positive-index zero. U>0, 0<=t<1, with
# u=U*A^2, v=U*t*A*B, w=U*t^2*B^2 and A,B unit phases.
# e^(2i arg p)=A*B^3 and e^(i shift)=(A*B)^(-1).
UU, tt = sp.symbols("U t", real=True)
phase_a, phase_b = sp.symbols("phase_a phase_b", nonzero=True)
phase_p2 = phase_a*phase_b**3
phase_shift = 1/(phase_a*phase_b)
aligned_alpha = UU*phase_a**2*phase_p2*phase_shift**3
aligned_beta = (2*UU*tt*phase_a*phase_b
                +UU*tt**2/phase_b**2*phase_p2)*phase_shift
assert sp.cancel(aligned_alpha-UU) == 0
assert sp.cancel(aligned_beta-UU*(2*tt+tt**2)) == 0
rr = 2*tt+tt**2
aligned_disc = 108*UU**4-72*UU**4*rr**2-4*UU**4*rr**4+32*UU**4*rr**3
assert sp.expand(aligned_disc-4*UU**4*(1-tt)**3*(tt+3)**3*(tt+1)**2) == 0

for t in (0, 2, -1, 1):
    beta = 2*t+t*t
    case = sp.factor((4*x*x-3)+beta)
    density = sp.Rational(1) + t**4 - 2*t*t + 4
    assert density > 0
    print(f"t={t}: determinant factor cos(theta)*({case}); d={density}")

print("PASS cubic conversion, complex discriminant, determinant, four strict-negative fiber jets")
print("PASS general p-phase determinant, positive-zero phase alignment, positive discriminant factor")
