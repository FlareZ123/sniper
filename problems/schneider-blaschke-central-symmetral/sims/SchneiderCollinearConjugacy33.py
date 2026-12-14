"""Exact first real-conjugacy constraint in the nonzero 1:3:5 branch.
Run beside SchneiderCollinearNonzero33.py with Python 3 and SymPy.
"""
import sympy as sp
import SchneiderCollinearNonzero33 as M
x, y, r, s, p, q, m, n = sp.symbols('x y r s p q m n', real=True)
a, A = x + sp.I*y, x - sp.I*y
c, u, b = r + sp.I*s, p + sp.I*q, m + sp.I*n
source = sp.symbols('a A c u b')
subs = dict(zip(source, (a, A, c, u, b)))
D = sp.expand_complex(M.Bs[0].as_expr().subs(subs) - (m - sp.I*n))
Re, Im = sp.Poly(sp.re(D), m, n), sp.Poly(sp.im(D), m, n)
assert Re.total_degree() <= 1 and Im.total_degree() <= 1
alpha, beta, R0 = (sp.factor(Re.coeff_monomial(v)) for v in (m, n, 1))
gamma, delta, I0 = (sp.factor(Im.coeff_monomial(v)) for v in (m, n, 1))
assert sp.expand(gamma + beta) == 0
assert sp.expand(delta - alpha - 2) == 0
tau = gamma
Delta = sp.factor(alpha*delta - beta*gamma)
expected = sp.Rational(9, 4096) * (
    (1215*x - 165*r + 126*p - sp.Rational(748, 3))**2
    + (1215*y - 165*s + 126*q)**2
) - 1
assert sp.expand(Delta - expected) == 0
singular_compatibility = sp.factor(tau*R0 - alpha*I0)
assert singular_compatibility != 0
assert sp.total_degree(singular_compatibility) == 4
assert len(sp.Poly(singular_compatibility, x, y, r, s, p, q).terms()) == 79
m_formula = sp.factor(-(delta*R0 + tau*I0) / Delta)
n_formula = sp.factor((tau*R0 - alpha*I0) / Delta)
assert sp.cancel(alpha*m_formula - tau*n_formula + R0) == 0
assert sp.cancel(tau*m_formula + delta*n_formula + I0) == 0
assert not (M.A[2] + 15*M.Bs[0] - sp.Rational(9, 4)*M.A[1]**2 + M.A[1])
assert not (M.a[2] + 15*M.b[0] - sp.Rational(9, 4)*M.a[1]**2 + M.a[1])
print('Exact B0-conjugacy reduction PASS')
print('alpha =', alpha)
print('tau =', tau)
print('Delta =', Delta)
print('R0 =', R0)
print('I0 =', I0)
print('Delta=0 compatibility =', singular_compatibility)
print('For Delta != 0: m =', m_formula)
print('For Delta != 0: n =', n_formula)


# The next actual conjugacy is B1 = conjugate(b1) = conjugate(b0*u).
D1 = sp.expand_complex(M.Bs[1].as_expr().subs(subs) - (m - sp.I*n)*(p - sp.I*q))
Re1, Im1 = sp.Poly(sp.re(D1), m, n), sp.Poly(sp.im(D1), m, n)
assert Re1.total_degree() <= 1 and Im1.total_degree() <= 1
alpha1, beta1, R1 = (sp.factor(Re1.coeff_monomial(v)) for v in (m, n, 1))
gamma1, delta1, I1 = (sp.factor(Im1.coeff_monomial(v)) for v in (m, n, 1))
E_re = sp.factor(alpha1*(-delta*R0 - tau*I0) + beta1*(tau*R0-alpha*I0) + R1*Delta)
E_im = sp.factor(gamma1*(-delta*R0 - tau*I0) + delta1*(tau*R0-alpha*I0) + I1*Delta)
assert sp.total_degree(E_re) == 6 and len(sp.Poly(E_re,x,y,r,s,p,q).terms()) == 443
assert sp.total_degree(E_im) == 6 and len(sp.Poly(E_im,x,y,r,s,p,q).terms()) == 425
fac_re, fac_im = sp.factor_list(E_re)[1], sp.factor_list(E_im)[1]
assert len(fac_re) == len(fac_im) == 1
assert fac_re[0][1] == fac_im[0][1] == 1
assert sp.gcd(E_re,E_im) == 1
print('Exact B1-conjugacy reduction PASS (on Delta != 0)')
print('E_re degree/terms', sp.total_degree(E_re), len(sp.Poly(E_re,x,y,r,s,p,q).terms()))
print('E_im degree/terms', sp.total_degree(E_im), len(sp.Poly(E_im,x,y,r,s,p,q).terms()))
print('gcd(E_re,E_im) = 1')
