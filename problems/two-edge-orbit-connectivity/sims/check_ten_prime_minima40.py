"""Exact arithmetic support for ten conditional prime-minimum proofs.

The graph-to-parameter bridge, complement inequalities and stabilizer
obstruction are proved in the accompanying manuscript. This calculator
checks the complete finite candidate table and the attaining parameters;
it does not assert existence of a graph for an arbitrary surviving tuple.
"""
import json
from math import isqrt

CLAIMS = [(127, 96, 3, 32, 1), (151, 112, 2, 4, 14),
          (163, 123, 3, 41, 1), (283, 208, 2, 4, 26),
          (499, 352, 2, 8, 22), (619, 432, 2, 12, 18),
          (643, 448, 2, 14, 16), (829, 576, 2, 12, 24),
          (919, 640, 2, 10, 32), (937, 648, 2, 18, 18)]

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

def check():
    output = []
    for p, bound, m, x, y in CLAIMS:
        assert prime(p) and p % 6 == 1
        source = (2 * p + 7) // 3
        three = (3 * (p + 1) + 3) // 4
        assert bound <= three
        a = x * y
        r = x - 1 if y == 1 else (x - 1) * (y - 1)
        assert m * a == bound and bound + r == p
        rows = []
        for c in range(source, bound):
            if c % 4:
                continue
            aa, rr = c // 2, p - c
            ss = aa - 1 - rr
            assert ss > 0 and aa % 2 == 0
            if 2 * rr > ss * (ss - 1):
                reason = 'two-common-neighbor inequality'
            elif aa % 6 == 4 and 6 * rr > ss * (ss - 1):
                reason = 'triangle congruence inequality'
            else:
                assert prime(rr) and rr > ss, (p, c, aa, rr, ss)
                reason = 'prime stabilizer propagation'
            rows.append(dict(kappa=c, a=aa, r=rr, s=ss, excluded_by=reason))
        output.append(dict(p=p, minimum=bound, source_lower=source,
                           m_ge_3_lower=three,
                           attainer=dict(m=m, a=a, r=r,
                               kind='clique' if y == 1 else 'categorical_product',
                               parameters=[x] if y == 1 else [x, y]),
                           lower_checks=rows))
    return output

if __name__ == '__main__':
    print(json.dumps(check(), indent=2))
