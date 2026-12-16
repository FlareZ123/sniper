"""Exact finite algebra for the split six-cube counting theorem (SymPy)."""
from itertools import product
from math import gcd, isqrt

import sympy as sp

SLOPES = (3, 30, 55, -1, -33, -54)
FIRST = ((-2, -26), (13, -557), (-54, -135), (0, 0), (-8, 541), (55, 110))
SECOND = ((896, -1222), (4142, 28139), (21924, -111564),
          (0, 0), (-5716, -17758), (-21890, 113685))
u, v, s, t = sp.symbols("u v s t")
a = sp.Matrix(SLOPES)
A, B = sp.Matrix(FIRST), sp.Matrix(SECOND)
columns = A.row_join(B)
assert columns.rank() == 4
gram = columns.T * sp.diag(*SLOPES) * columns
assert gram[0, 3] != 0
assert gram == gram[0, 3] * sp.Matrix([[0, 0, 0, 1], [0, 0, -1, 0],
                                       [0, -1, 0, 0], [1, 0, 0, 0]])
assert a.applyfunc(lambda z: z*z).T * columns == sp.zeros(1, 4)
assert sum(z**3 for z in a) == 0

forms = (u*A + v*B) * sp.Matrix([s, t])
form = sum(z**3 for z in forms).expand()
disc = sp.Poly(sp.discriminant(form.subs(t, 1), s), u, v)
content, branch = disc.primitive()
assert content == 243 and branch.total_degree() == 12
assert branch.eval({u: 1, v: 0}) == -113648396132161
affine = sp.Poly(branch.as_expr().subs(v, 1), u)
assert affine.degree() == 12 and affine.gcd(affine.diff()).degree() == 0
seed_disc = abs(int(branch.eval({u: 1, v: 0})))
assert all(seed_disc % (j**6) for j in range(2, 230)) and 230**6 > seed_disc

fiber = form.subs({u: 1, v: 0})
assert sp.Poly(fiber.subs(t, 1), s).all_coeffs() == [10588, -361569, 4115361, -15615223]
assert gcd(10588, 15615223) == 1
assert all(int(fiber.subs({s: j, t: 1})) % 37 for j in range(37)) and 10588 % 37

def prime_by_division(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

for j, k, n in [(-32, -3, 179437), (-103, -9, 2216957)]:
    assert fiber.subs({s: j, t: k}) == n and prime_by_division(n)
    assert n % 9 in (4, 5)
assert 179437 % 9 == 4 and 2216957 % 9 == 5
# Projective charts at a smooth root of a cubic modulo p give one lift.
# An independent enumeration checks the residue and line-spacing conventions.
for p in (5, 7, 11):
    q = p*p
    directions = [(i, 1) for i in range(q)] + [(1, p*j) for j in range(p)]
    values = sp.lambdify((s, t), fiber, "math")
    root_dirs = [(x, y) for x, y in directions if values(x, y) % q == 0]
    if int(disc.eval({u: 1, v: 0})) % p:
        assert len(root_dirs) <= 3
    assert len(root_dirs) <= 3*p
    for x, y in product(range(-6, 7), repeat=2):
        if gcd(gcd(x, y), p) == 1:
            membership = sum((x*b-y*c) % q == 0 for c, b in root_dirs)
            assert membership == (values(x, y) % q == 0)
print("PASS: bilinear identity, rank-four quadric, squarefree branch polynomial,"
      " sixth-power-free seed, irreducible prime fiber and both positive prime seeds.")
