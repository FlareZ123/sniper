"""Independent exact twelve-index PSD obstruction, standard library only."""
from fractions import Fraction
import json

indices = [2, 3, 12, 18, 72, 108, 432, 648, 2592, 3888, 15552, 23328]
a = [-2, 2, 1, -5, 1, 6, -4, -5, 5, 2, -3, 0]
b = [-2, -2, 5, 1, -6, 1, 5, -4, -2, 5, 0, -3]

def prescribed(quotient):
    if quotient == 1:
        return Fraction(1)
    if quotient in (4, 6):
        return Fraction(1, 2)
    return Fraction(0)

constants = [Fraction(0), Fraction(0)]
unknown = {}
for i, m in enumerate(indices):
    for j, n in enumerate(indices):
        lo, hi = sorted((m, n))
        assert lo > 0
        if hi % lo == 0:
            for f, v in enumerate((a, b)):
                constants[f] += v[i] * v[j] * prescribed(hi // lo)
        else:
            key = tuple(sorted((i, j)))
            coeff = unknown.setdefault(key, [0, 0])
            for f, v in enumerate((a, b)):
                coeff[f] += v[i] * v[j]

assert constants == [-28, 27]
assert sum(constants) == -1
assert len(unknown) == 6
assert all(sum(c) == 0 for c in unknown.values())
assert max(abs(c) for v in (a, b) for c in v) == 6
assert all(pair == (2*t, 2*t+1) for t, pair in enumerate(sorted(unknown)))
print(json.dumps({
    "indices": indices, "a": a, "b": b,
    "constant_variances": [str(c) for c in constants],
    "unknown_coefficients": {str(k): v for k, v in unknown.items()},
    "sum_of_variances": str(sum(constants)),
    "all_unspecified_coefficients_cancel": True,
}, indent=2))
