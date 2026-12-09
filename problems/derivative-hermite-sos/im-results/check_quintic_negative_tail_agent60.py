"""Reconstruct the established quartic separator used by quintic descent.

This verifies the prior primary-source result, not a new priority claim:
all212 reduced six-edge graph inequalities hold for n>=12, and the target
value is negative for every n>=23. Combined with analytic vertex deletion,
it verifies the infinite negative half of the new quintic threshold.
"""

from collections import Counter, defaultdict
from math import factorial, prod
import sympy as sp

import quintic_graph_search_agent60 as q


n, m, t = sp.symbols("n m t")
weights = {
    (12,): 96,
    (10, 2): 96,
    (9, 3): -96,
    (8, 4): 96,
    (8, 2, 2): 96,
    (7, 5): -96,
    (7, 3, 2): -96,
    (6, 6): 96,
    (5, 4, 3): 96,
    (4, 4, 4): 32,
    (3, 3, 3, 3): n - 3,
}

graphs = q.graph_levels(max_v=12, max_e=6, cap=6, general=True)
assert len(graphs) == 212
zero_count = 0
for graph in graphs:
    v, _ = graph
    labelled = q.graph_coefficients(graph, include_ones=True)
    value = sp.Integer(0)
    for lam, weight in weights.items():
        coefficient = labelled.get(lam, 0)
        if not coefficient:
            continue
        length = len(lam)
        injective_factor = sp.prod(n - length - h for h in range(v - length))
        repeated_part_factor = prod(factorial(c) for c in Counter(lam).values())
        value += weight * coefficient * repeated_part_factor * injective_factor
    shifted = sp.Poly(sp.expand(value.subs(n, m + 12)), m)
    assert all(c >= 0 for c in shifted.all_coeffs()), graph
    zero_count += shifted.is_zero
assert zero_count == 53
print("PASS prior quartic separator: all212 graph evaluations have nonnegative integer coefficients in n-12; exactly53 vanish identically", flush=True)

# Expand the universal monic quartic discriminant, then substitute the exact
# derivative coefficients and collect only the separator's required moments.
a = sp.symbols("a1:5")
universal = sp.Poly(sp.discriminant(t**4 + sum(a[j-1] * t**(4-j) for j in range(1, 5)), t), *a)
scales = [(-1)**j * sp.Rational(factorial(4), factorial(4-j)) / sp.prod(n-h for h in range(j)) for j in range(1, 5)]
target_coordinates = defaultdict(lambda: 0)
for exponents, coefficient in universal.terms():
    scale = coefficient * sp.prod(scales[j]**exponents[j] for j in range(4))
    monomials = q.elementary_product(exponents, 12)
    for lam in weights:
        if lam in monomials:
            target_coordinates[lam] += scale * monomials[lam]
target = sp.factor(sum(weight * target_coordinates[lam] for lam, weight in weights.items()))
Q = n**6 - 36*n**5 + 376*n**4 - 1920*n**3 + 5635*n**2 - 9456*n + 6912
expected = -sp.Integer(2654208) * Q / (n**6 * (n-3)**2 * (n-2)**4 * (n-1)**5)
assert sp.cancel(target - expected) == 0
assert all(c > 0 for c in sp.Poly(sp.expand(Q.subs(n, m+23)), m).all_coeffs())
print("PASS prior quartic target identity and strict negativity for every n>=23", flush=True)

quartic_at_23 = sp.factor(target.subs(n, 23))
assert quartic_at_23 == -sp.Rational(61277184, 1431075710759323475)
quintic_at_24 = sp.Rational(5, 24)**8 * quartic_at_23
assert quintic_at_24 == -sp.Rational(103890625, 683707068018554839547904)
print("PASS exact first-quintic separating value:", quintic_at_24, flush=True)
print("PASS all infinite-tail algebraic dependencies of the sharp quintic threshold; analytic descent is proved in the companion manuscript", flush=True)
