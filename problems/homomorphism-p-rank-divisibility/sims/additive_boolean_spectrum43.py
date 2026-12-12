#!/usr/bin/env python3
"""Exact small witness for nonunit multiplicative Boolean interactions."""

from itertools import product

# D_8 = C_4 semidirect C_2, with the C_2 action by inversion.
G = list(product(range(4), range(2)))
e = (0, 0)


def mul(x, y):
    i, j = x
    k, ell = y
    return ((i + (-1 if j else 1) * k) % 4, (j + ell) % 2)


def power(x, n):
    out = e
    for _ in range(n):
        out = mul(out, x)
    return out


def hom_cyclic(m):
    # A homomorphism C_m -> G is uniquely determined by x with x^m = 1.
    return sum(power(x, m) == e for x in G)


h2 = hom_cyclic(2)
h7 = hom_cyclic(7)
h14 = hom_cyclic(14)
assert (h2, h7, h14) == (6, 1, 6)

# Additive Boolean/Mobius coordinates on {empty, {2}, {7}, {2,7}}.
delta2 = h2 - 1
delta7 = h7 - 1
delta14 = h14 - h2 - h7 + 1
assert (delta2, delta7, delta14) == (5, 0, 0)

# Reduction modulo 3: h2 is zero, so the multiplicative interaction
# h14 * h2^{-1} * h7^{-1} is not defined, while additive differences are.
assert (h2 % 3, h7 % 3, h14 % 3) == (0, 1, 0)
assert (delta2 % 3, delta7 % 3, delta14 % 3) == (2, 0, 0)

# Exact cyclic-subgroup decomposition: n_2(D8)=5, n_7=n_14=0.
# phi(2)=1, phi(7)=phi(14)=6.
assert h2 == 1 + 1 * 5
assert h7 == 1 + 6 * 0
assert h14 == 1 + 1 * 5 + 6 * 0 + 6 * 0

print({
    "group": "D8 = C4 semidirect C2 (inversion)",
    "group_order": len(G),
    "hom_counts": {"C2": h2, "C7": h7, "C14": h14},
    "hom_counts_mod_3": {"C2": h2 % 3, "C7": h7 % 3, "C14": h14 % 3},
    "additive_interactions": {"2": delta2, "7": delta7, "14": delta14},
    "additive_interactions_mod_3": {"2": delta2 % 3, "7": delta7 % 3, "14": delta14 % 3},
    "result": "multiplicative interaction undefined (h_C2 = 0 mod 3); additive Mobius coordinates remain defined",
})
