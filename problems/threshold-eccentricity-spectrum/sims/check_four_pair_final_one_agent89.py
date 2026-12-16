"""Exact all-order certificate for four-pair cores ending in one vertex.

Run with Python 3 and SymPy.  This verifies the two positive polynomial
certificates used in four-pair-final-one-agent89.md, not a graph census.
"""
import json
from pathlib import Path
import sympy as s

a, b, c, d, e, f, g, p = s.symbols('a b c d e f g p')
ap, hp, m, n = s.symbols('ap hp m n')
L = lambda z: s.Matrix([[1, 0], [2*z, 1]])
T = lambda z: s.Matrix([[1, -2*z*p], [0, 1]])
X = T(1)*L(g)*T(f)*L(e)*T(d)*L(c)*T(b)*L(a)
A3 = -s.expand(X[0, 0]).coeff(p, 3)/64
B3 = -s.expand(X[0, 1]).coeff(p, 3)/32
C2 = s.expand(X[1, 0]).coeff(p, 2)/32
ell2 = s.expand(X[1, 1]).coeff(p, 2)/16
ell = b*c*d*e*f*g
assert s.expand(X.det()-1) == 0
assert s.expand(A3+a*ell2-a*B3-C2) == 0

S = a+c+e+g
D = b+d+f+1
M = b*c+(b+d)*e+(b+d+f)*g
N = b*b*c+(b+d)**2*e+(b+d+f)**2*g
Q = 4*D+1
H = 2*D-1
P = 8*(S*D**2-2*D*M+N)-2*D*H+4*(S*D-M)-S+H*(D-1)
K0 = 8*(S*D-2*M)*Q+32*N+4*S*H-3*H

# 8Q^2 times the competitor's necessary p^6 determinant bracket,
# using the coefficient-difference identities in the endpoint note.
cleared = (8*Q**2*(A3+ap*hp*ell2-ap*B3-hp*C2)
           -8*Q*(1+4*hp)*n
           +(8*Q**2*ap*hp+(4*ap-3)*Q*H-(1+4*hp)*K0)*m)

# Case I: (ap,hp,ell')=(2,a-1,ell), m=(a-2)ell/eta.
case1 = s.Poly(s.expand(cleared.subs({ap:2, hp:a-1, n:0})), m)
U = ell2+B3-C2
V = 16*(a-1)*Q**2+5*H*Q-(4*a-3)*K0
assert s.expand(case1.nth(0)-8*Q**2*(a-2)*U) == 0
assert s.expand(case1.nth(1)-V) == 0
R1 = -3*P*U-ell*V

# Case II: a=9, (ap,hp,ell')=(3,2,2ell),
# m=(3+k)ell/eta.  Form the polynomial without rational cancellation.
U2 = -3*ell2+6*B3-C2
V2 = 48*Q**2+9*H*Q-9*K0
case2 = s.Poly(s.expand(cleared.subs({a:9, ap:3, hp:2, n:ell})), m)
assert s.expand(case2.nth(0)-(8*Q**2*U2-72*Q*ell).subs(a,9)) == 0
assert s.expand(case2.nth(1)-V2.subs(a,9)) == 0
R2 = (-6*P*Q*U2+54*P*ell-(6*Q+H)*ell*V2).subs(a,9)

certificate = json.loads(Path(__file__).with_name(
    'four_pair_final_one_certificate89.json').read_text())
assert certificate['version'] == 1
for name, polynomial, variables, shift, count, constant in [
    ('unbounded_branch', R1, (a,b,c,d,e,f,g), [3,1,1,1,1,1,1], 1312, 18105),
    ('exceptional_branch', R2, (b,c,d,e,f,g), [1]*6, 932, 7529232),
]:
    shifted = s.Poly(polynomial, *variables).shift_list(shift)
    block = certificate[name]
    assert block['variables'] == [str(v) for v in variables]
    assert block['shift'] == shift
    stored = {tuple(exponents): s.Integer(coefficient)
              for exponents, coefficient in block['terms']}
    assert len(stored) == len(block['terms'])
    assert shifted.as_dict() == stored
    assert len(stored) == count
    assert all(value > 0 for value in stored.values())
    assert shifted.TC() == constant
    print(name, 'positive coefficients', count, 'constant', constant,
          'minimum', min(stored.values()), flush=True)
print('FOUR_PAIR_FINAL_ONE_ALL_T_PASS', flush=True)
