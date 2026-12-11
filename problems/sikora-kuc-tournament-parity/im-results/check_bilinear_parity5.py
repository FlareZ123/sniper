#!/usr/bin/env python3
"""Independent exact census of parity profiles, including fixed label suffixes."""
from collections import Counter, defaultdict
from itertools import product
from functools import reduce
from operator import xor


def matrices(d):
    pairs = [(i, j) for i in range(d) for j in range(i, d)]
    for mask in range(1 << len(pairs)):
        rows = [0] * d
        for k, (i, j) in enumerate(pairs):
            if mask >> k & 1:
                rows[i] |= 1 << j
                rows[j] |= 1 << i
        yield rows


def mul(rows, x):
    return sum(((row & x).bit_count() & 1) << i for i, row in enumerate(rows))


def rank(xs):
    basis = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in basis:
                x ^= basis[j]
            else:
                basis[j] = x
                break
    return len(basis)


def direct_profile(xs, table):
    out = 0
    for i, x in enumerate(xs):
        for j in range(i):
            if table[x][xs[j]]:
                out ^= (1 << i) | (1 << j)
    return out


def check(d, m):
    q = 1 << d
    cases = 0
    for rows in matrices(d):
        r = rank(rows)
        images = {mul(rows, x) for x in range(q)}
        assert len(images) == 1 << r
        table = [[(mul(rows, x) & y).bit_count() & 1 for y in range(q)] for x in range(q)]
        # For a uniform prefix of length a, hold the suffix fixed. Build the
        # histogram directly from graph edge flips, never the theorem formula.
        hist = [defaultdict(Counter) for _ in range(m + 1)]
        for xs in product(range(q), repeat=m):
            out = direct_profile(xs, table)
            assert out.bit_count() % 2 == 0
            for a in range(1, m + 1):
                hist[a][xs[a:]][out] += 1
        for a in range(1, m + 1):
            b = m - a
            denom = q ** a
            for ys, counts in hist[a].items():
                t = rank(mul(rows, y) for y in ys)
                patterns = {sum(((f & y).bit_count() & 1) << j for j, y in enumerate(ys)) for f in images}
                assert len(patterns) == 1 << t
                for out in range(1 << m):
                    if out.bit_count() % 2:
                        assert counts[out] == 0
                        continue
                    suffix = out >> a
                    # Multiply both sides of exact probability formula by
                    # 2^(r+a-1); avoid every floating-point operation.
                    rhs = ((1 << (r - t)) if suffix in patterns else 0)
                    rhs -= int(suffix == 0)
                    rhs += (1 << (a - 1)) * int(out == 0)
                    assert counts[out] * (1 << (r + a - 1)) == denom * rhs, (d,m,rows,a,ys,out,counts[out],rhs)
                    cases += 1
    return cases


if __name__ == '__main__':
    cases = 0
    for d, maxm in [(0, 7), (1, 7), (2, 7), (3, 4)]:
        for m in range(1, maxm + 1):
            cases += check(d, m)
    print(f'PASS: {cases} exact even-profile/fixed-suffix cases; all symmetric binary matrices d<=3, all m<=7 for d<=2 and m<=4 for d=3')
