#!/usr/bin/env python3
"""Independent exact finite specializations of the BV10 Cartan extension system.

This deliberately does not import the symbolic-pivot checker. It reconstructs
D(i,j,k) from signed exterior coordinates, checks the Jacobiator kernel and
Bianchi obstruction, and uses modular Gaussian elimination to certify rational
rank lower bounds at exact rational parameter specializations. The symbolic
all-specialization proof remains the separate certificate in
bv10_cartan_agent34.py.
"""
from itertools import combinations, product

N = 9
PAIRS = list(combinations(range(N), 2))
TRIPLES = list(combinations(range(N), 3))
QUADS = list(combinations(range(N), 4))
QIDX = {q: i for i, q in enumerate(QUADS)}
CLASSES = (
    ((0, 1, 2), (3, 4, 5), (6, 7, 8)),
    ((0, 3, 6), (1, 4, 7), (2, 5, 8)),
    ((0, 4, 8), (1, 5, 6), (2, 3, 7)),
    ((0, 5, 7), (1, 3, 8), (2, 4, 6)),
)
DIR = {tuple(sorted(line)): d for d, group in enumerate(CLASSES) for line in group}
PRIME = 1_000_003


def sign_to_sorted(items):
    if len(set(items)) != len(items):
        return None, 0
    inv = sum(items[i] > items[j] for i in range(len(items)) for j in range(i + 1, len(items)))
    return tuple(sorted(items)), (-1 if inv & 1 else 1)


def beta(params, items):
    key, sign = sign_to_sorted(items)
    if sign == 0:
        return 0
    d = DIR.get(key)
    return 0 if d is None else sign * params[d]


def form_value(form, items):
    key, sign = sign_to_sorted(items)
    return 0 if sign == 0 else sign * form[QIDX[key]]


def sigma_form(params):
    out = []
    for i, j, k, ell in QUADS:
        v = 0
        for m in range(N):
            v += beta(params, (i, j, m)) * beta(params, (k, ell, m))
            v += beta(params, (i, k, m)) * beta(params, (ell, j, m))
            v += beta(params, (i, ell, m)) * beta(params, (j, k, m))
        out.append(v)
    return out


def drow(params, i, j, k, columns=QUADS):
    row = [0] * len(columns)
    index = {q: t for t, q in enumerate(columns)}
    for p, q in PAIRS:
        a = beta(params, (i, p, q))
        if not a:
            continue
        key, sgn = sign_to_sorted((j, k, p, q))
        if sgn and key in index:
            row[index[key]] += a * sgn
    return row


def constraints(params, columns=QUADS):
    rows = []
    for i, j in PAIRS:
        rows.append(drow(params, i, i, j, columns))
        rows.append(drow(params, j, i, j, columns))
    for i, j, k in TRIPLES:
        a = drow(params, i, j, k, columns)
        b = drow(params, j, i, k, columns)
        c = drow(params, k, i, j, columns)
        rows.append([x + y for x, y in zip(a, b)])
        rows.append([x - y for x, y in zip(a, c)])
    return [r for r in rows if any(r)]


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def rank_mod(rows, p=PRIME):
    a = [[x % p for x in row] for row in rows]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for c in range(n):
        pivot = next((i for i in range(r, m) if a[i][c]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        inv = pow(a[r][c], -1, p)
        a[r] = [(x * inv) % p for x in a[r]]
        for i in range(r + 1, m):
            z = a[i][c]
            if z:
                a[i] = [(x - z * y) % p for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def bterm(params, p, q):
    return sum(beta(params, (*p, m)) * beta(params, (*q, m)) for m in range(N))


def cterm(form, p, q):
    return sum(form_value(form, (*p, *r)) * form_value(form, (*q, *r)) for r in PAIRS)


def bianchi_difference(term):
    return (2 * term((0, 1), (5, 8))
            - term((0, 5), (8, 1))
            - term((0, 8), (1, 5)))


def allowed_quads():
    active_lines = CLASSES[0] + CLASSES[1]
    return [q for q in QUADS
            if all(set(q) & set(line) and not set(line) <= set(q) for line in active_lines)]


def check_branch(params, expected_rank, columns=QUADS):
    rows = constraints(params, columns)
    rank = rank_mod(rows)
    assert rank == expected_rank, (params, len(columns), rank, expected_rank)
    sigma = sigma_form(params)
    for row in rows:
        if columns == QUADS:
            assert dot(row, sigma) == 0
        else:
            assert dot(row, [sigma[QIDX[q]] for q in columns]) == 0
    assert any(sigma)
    bb = bianchi_difference(lambda p, q: bterm(params, p, q))
    cc = bianchi_difference(lambda p, q: cterm(sigma, p, q))
    assert bb == 2 * params[0] * params[1], (params, bb)
    assert cc == 0, (params, cc)
    return rank


def equal_triple_witnesses():
    groups = CLASSES[3]
    witnesses = (
        ((1, -1, -1), (-1, -1, 1, -1, 1, 1, -1, 1, -1), 7),
        ((1, -1, 1), (-1, -1, 1, -1, -1, 1, -1, -1, 1), 7),
        ((1, 1, -1), (-1, -1, -1, -1, -1, -1, -1, -1, -1), 9),
        ((1, 1, 1), (-1, -1, 1, -1, 1, -1, -1, 1, 1), 7),
    )
    for signs, vector, lower in witnesses:
        params = (*signs, 0)
        numerator = 0
        for i, j, k in product(range(3), repeat=3):
            numerator += beta(params, (groups[0][i], groups[1][j], groups[2][k])) * vector[i] * vector[3 + j] * vector[6 + k]
        assert abs(numerator) == lower
        assert 2 * numerator * numerator > 81  # |F| = |numerator|/9 > 1/sqrt(2)


def main():
    # Normalization is immaterial for D-ranks; these are exact integer
    # representatives of the four Cartan support strata.
    check_branch((1, 1, 1, 1), 125)
    check_branch((1, 1, 2, 0), 125)
    for sign in (-1, 1):
        check_branch((1, sign, 0, 0), 44, allowed_quads())
    equal_triple_witnesses()
    print("PASS: independent exact Cartan specializations, Jacobiator, Bianchi obstruction, and equal-triple comass witnesses")


if __name__ == "__main__":
    main()
