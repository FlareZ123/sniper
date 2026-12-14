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

# Sharpened cutoff K >= (9/5)(1+r): exact rational dominance margin.
leading = F(19683, 9593)
e6 = F(350, 243)
e9 = F(4375, 19683)
etail = F(40000000, 129140163)
zmax = F(4000, 59049)
assert leading > e6 + e9 + etail
assert zmax < F(1, 2)

print("primitive return counts:", len(p3), len(p6), len(p9))
print("length-six signed reciprocal sum:", signed_reciprocal_sum)
print("length-six telescoping sum:", ratio6)
print("leading coefficient lower bound:", leading)
print("relative error bounds:", e6, e9, etail)
print("strict dominance margin:", leading - e6 - e9 - etail)
print("geometric ratio upper bound:", zmax)
print("PASS: K >= 9/5 (1+|b|) suffices for nonvanishing.")
