#!/usr/bin/env python3
"""Exact replay and bounded census for four-block integral distance spectra."""
from itertools import permutations, product
from math import isqrt


def poly_add(a, b):
    n = max(len(a), len(b))
    out = [0] * n
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] += x
    while len(out) > 1 and out[-1] == 0: out.pop()
    return out


def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    while len(out) > 1 and out[-1] == 0: out.pop()
    return out


def divisors(n):
    n = abs(n)
    if n == 0: return [0]
    out = []
    for q in range(1, isqrt(n) + 1):
        if n % q == 0:
            out.append(q)
            if q*q != n: out.append(n // q)
    return out


def sign_of(permutation):
    inversions = sum(permutation[i] > permutation[j]
                     for i in range(4) for j in range(i + 1, 4))
    return -1 if inversions % 2 else 1


def quotient_matrix(a, b, c, d):
    # Equitable quotient of D+I = J + A(complement(G)), block order S1,T1,S2,T2.
    return [[2*a-1, b, 2*c, d],
            [a, b, 2*c, d],
            [2*a, 2*b, 2*c-1, d],
            [a, b, c, d]]


def det_charpoly(matrix):
    total = [0]
    for perm in permutations(range(4)):
        term = [sign_of(perm)]
        for i, j in enumerate(perm):
            entry = [-matrix[i][j]]
            if i == j: entry.append(1)
            term = poly_mul(term, entry)
        total = poly_add(total, term)
    return total


def formula(a, b, c, d):
    return [b*c*d*(1-a),
            2*a*b*c + a*b + a*d + b*c*d - 2*b*c - b - d + c*d,
            1 + a*b + a*d - 2*b*c - 2*b - 2*a - 2*c - 2*d + c*d,
            2 - 2*a - b - 2*c - d, 1]


def synthetic_division(p, r):
    # p is in ascending coefficient order; use Horner on the reversed list.
    descending = list(reversed(p))
    q_desc = [descending[0]]
    for z in descending[1:-1]: q_desc.append(z + q_desc[-1]*r)
    remainder = descending[-1] + q_desc[-1]*r
    return list(reversed(q_desc)), remainder


def all_integer_roots(p):
    """For a monic integer polynomial, use the rational-root theorem exactly."""
    roots = []
    while len(p) > 1:
        if p[0] == 0:
            roots.append(0)
            p = p[1:]
            continue
        found = None
        for q in divisors(p[0]):
            for r in (q, -q):
                quotient, remainder = synthetic_division(p, r)
                if remainder == 0:
                    found = (r, quotient)
                    break
            if found: break
        if found is None: return None
        r, p = found
        roots.append(r)
    return roots


def verify_example():
    a, b, c, d = 6, 3, 8, 7
    roots = (35, 3, 2, -4)
    det = det_charpoly(quotient_matrix(a, b, c, d))
    assert det == formula(a, b, c, d)
    factor = [1]
    for r in roots: factor = poly_mul(factor, [-r, 1])
    assert det == factor
    spectrum = ([-2] * (a+c-2) + [-1] * (b+d-2) + [r-1 for r in roots])
    assert len(spectrum) == a+b+c+d
    assert sorted(spectrum) == sorted([-2]*12 + [-1]*8 + [-5, 1, 2, 34])
    print("four-block witness:", (a,b,c,d), "order", sum((a,b,c,d)))
    print("quotient roots of D+I:", roots)
    print("full D spectrum:", {z:spectrum.count(z) for z in sorted(set(spectrum))})
    print("ascending quotient characteristic coefficients:", det)


def bounded_census(bound=20):
    hits = []
    for a, b, c, d in product(range(2, bound+1), range(1, bound+1),
                              range(1, bound+1), range(1, bound+1)):
        p = det_charpoly(quotient_matrix(a, b, c, d))
        roots = all_integer_roots(p)
        if roots is not None and len(roots) == 4:
            hits.append((a,b,c,d,tuple(sorted(roots, reverse=True))))
    print(f"exact census 2<=a<= {bound}, 1<=b,c,d<= {bound}: {len(hits)} hit(s)")
    for hit in hits: print("  ", hit)
    return hits


if __name__ == "__main__":
    verify_example()
    hits = bounded_census(20)
    assert hits == [(6, 3, 8, 7, (35, 3, 2, -4))]
    print("PASS: determinant, factorization, multiplicities, and bounded census")
