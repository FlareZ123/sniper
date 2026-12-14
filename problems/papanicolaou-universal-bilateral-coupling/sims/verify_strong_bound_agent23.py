from itertools import product
from fractions import Fraction as F
from math import prod

def paths(length):
    out = []
    for word in product((2, -1), repeat=length):
        position = 0
        intermediate = []
        for j, step in enumerate(word):
            position += step
            if j + 1 < length:
                intermediate.append(position)
        if position == 0 and all(intermediate):
            out.append((word, tuple(intermediate)))
    return out

p3, p6, p9 = paths(3), paths(6), paths(9)
assert (len(p3), len(p6), len(p9)) == (3, 6, 21)

# Reversal pairs have opposite signed reciprocal products (five factors).
signed_reciprocal_sum = sum((F(1, prod(ns)) for _, ns in p6), F(0))
assert signed_reciprocal_sum == 0

# Exact telescoping perturbation constant for the six length-six paths.
ratio6 = sum(
    (F(sum(map(abs, ns)), prod(map(abs, ns))) for _, ns in p6), F(0)
)
assert ratio6 == F(14, 3)

# Relative error bounds after division by r^2/K^4, using K >= 2(1+r).
e6 = F(14, 3) * F(1, 4)
e9 = F(7, 3) * F(1, 16)
etail = F(8192, 27) * F(1, 7) * F(1, 128)
total = e6 + e9 + etail
assert (e6, e9, etail, total) == (
    F(7, 6), F(7, 48), F(64, 189), F(4993, 3024)
)
assert total < 2

print("primitive return counts:", len(p3), len(p6), len(p9))
print("length-six signed reciprocal sum:", signed_reciprocal_sum)
print("length-six telescoping sum:", ratio6)
print("relative error bounds:", e6, e9, etail)
print("total:", total, "< 2")
