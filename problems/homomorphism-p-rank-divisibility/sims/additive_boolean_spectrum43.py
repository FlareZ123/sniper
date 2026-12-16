#!/usr/bin/env python3
"""Exact witnesses for additive Boolean and divisor-lattice coordinates."""

from itertools import product
from math import gcd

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
    return sum(power(x, m) == e for x in G)


h2, h7, h14 = hom_cyclic(2), hom_cyclic(7), hom_cyclic(14)
assert (h2, h7, h14) == (6, 1, 6)
delta2, delta7, delta14 = h2 - 1, h7 - 1, h14 - h2 - h7 + 1
assert (delta2, delta7, delta14) == (5, 0, 0)
assert (h2 % 3, h7 % 3, h14 % 3) == (0, 1, 0)
assert (delta2 % 3, delta7 % 3, delta14 % 3) == (2, 0, 0)

# Exact cyclic-subgroup decomposition: n_2(D8)=5, n_7=n_14=0.
assert h2 == 1 + 1 * 5
assert h7 == 1 + 6 * 0
assert h14 == 1 + 1 * 5 + 6 * 0 + 6 * 0

# Repeated-prime-power chain 1 | 2 | 4, with target C4.
h1_c4, h2_c4, h4_c4 = 1, gcd(2, 4), gcd(4, 4)
delta2_c4, delta4_c4 = h2_c4 - h1_c4, h4_c4 - h2_c4
assert (h1_c4, h2_c4, h4_c4) == (1, 2, 4)
assert (delta2_c4, delta4_c4) == (1, 2)
assert delta2_c4 % 1 == 0 and delta4_c4 % 2 == 0

print({
    "D8_witness": {
        "group_order": len(G),
        "hom_counts": {"C2": h2, "C7": h7, "C14": h14},
        "hom_counts_mod_3": {"C2": h2 % 3, "C7": h7 % 3, "C14": h14 % 3},
        "additive_boolean_interactions": {"2": delta2, "7": delta7, "14": delta14},
        "additive_boolean_interactions_mod_3": {"2": delta2 % 3, "7": delta7 % 3, "14": delta14 % 3},
    },
    "C4_target_divisor_chain": {
        "hom_counts": {"C1": h1_c4, "C2": h2_c4, "C4": h4_c4},
        "divisor_mobius_interactions": {"2": delta2_c4, "4": delta4_c4},
    },
})
