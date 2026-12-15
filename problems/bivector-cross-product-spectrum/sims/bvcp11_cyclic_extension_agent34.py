#!/usr/bin/env python3
"""Exact extension obstruction for a cyclic 10_3 balanced trivector in R^10.

The 10 lines are translates of {i,i+1,i+3} in Z/10. Their normalized
incidence trivector beta has contraction Gram I. If F=e0^* wedge beta+gamma
were an 11-dimensional BVCP, polarization forces the mixed tensor D(beta,gamma)
to be alternating. A 330x210 integer matrix has rank 209 mod the prime
1,000,003; the nonzero Jacobiator sigma lies in its exact integer kernel, so
gamma=t*sigma. Two pair-norm equations then require incompatible t^2 values.
"""
from itertools import combinations
from fractions import Fraction

N = 10
PAIRS = list(combinations(range(N), 2))
TRIPLES = list(combinations(range(N), 3))
QUADS = list(combinations(range(N), 4))
QIDX = {q: i for i, q in enumerate(QUADS)}
PRIMES = (1_009, 65_521, 1_000_003)


def sorted_sign(items):
    if len(set(items)) != len(items):
        return None, 0
    inversions = sum(items[i] > items[j]
                     for i in range(len(items)) for j in range(i + 1, len(items)))
    return tuple(sorted(items)), (-1 if inversions & 1 else 1)


# Integer-scaled beta: actual beta is this trivector divided by sqrt(3).
BETA = {}
for i in range(N):
    line, sign = sorted_sign((i, (i + 1) % N, (i + 3) % N))
    BETA[line] = BETA.get(line, 0) + sign
BETA = {line: coeff for line, coeff in BETA.items() if coeff}


def beta(items):
    line, sign = sorted_sign(items)
    return 0 if sign == 0 else sign * BETA.get(line, 0)


def sigma_form():
    sigma = []
    for i, j, k, ell in QUADS:
        value = 0
        for m in range(N):
            value += beta((i, j, m)) * beta((k, ell, m))
            value += beta((i, k, m)) * beta((ell, j, m))
            value += beta((i, ell, m)) * beta((j, k, m))
        sigma.append(value)
    return sigma


def drow(i, j, k):
    row = [0] * len(QUADS)
    for p, q in PAIRS:
        coeff = beta((i, p, q))
        if not coeff:
            continue
        quad, sign = sorted_sign((j, k, p, q))
        if sign:
            row[QIDX[quad]] += coeff * sign
    return row


def alternation_matrix():
    rows = []
    for i, j in PAIRS:
        rows.append(drow(i, i, j))
        rows.append(drow(j, i, j))
    for i, j, k in TRIPLES:
        a, b, c = drow(i, j, k), drow(j, i, k), drow(k, i, j)
        rows.append([x + y for x, y in zip(a, b)])
        rows.append([x - y for x, y in zip(a, c)])
    return [row for row in rows if any(row)]


def rank_mod(rows, prime=PRIME):
    matrix = [[entry % prime for entry in row] for row in rows]
    m, n = len(matrix), len(matrix[0])
    rank = 0
    for col in range(n):
        pivot = next((r for r in range(rank, m) if matrix[r][col]), None)
        if pivot is None:
            continue
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        inv = pow(matrix[rank][col], -1, prime)
        matrix[rank] = [(x * inv) % prime for x in matrix[rank]]
        for r in range(rank + 1, m):
            factor = matrix[r][col]
            if factor:
                matrix[r] = [(x - factor * y) % prime
                             for x, y in zip(matrix[r], matrix[rank])]
        rank += 1
        if rank == m:
            break
    return rank


def sigma_value(sigma, items):
    quad, sign = sorted_sign(items)
    return 0 if sign == 0 else sign * sigma[QIDX[quad]]


def pair_norm_beta_squared(i, j):
    # beta has coefficient 1/sqrt(3) on each incidence triple.
    return Fraction(sum(beta((i, j, k)) ** 2 for k in range(N)), 3)


def pair_norm_sigma_squared(sigma, i, j):
    return sum(sigma_value(sigma, (i, j, p, q)) ** 2 for p, q in PAIRS)


def main():
    assert len(BETA) == 10
    degrees = [sum(i in line for line in BETA) for i in range(N)]
    assert degrees == [3] * N
    pair_occurrences = {}
    for line in BETA:
        for pair in combinations(line, 2):
            pair_occurrences[pair] = pair_occurrences.get(pair, 0) + 1
    assert len(pair_occurrences) == 30 and max(pair_occurrences.values()) == 1

    # The normalized trivector has contraction Gram I.
    for i in range(N):
        for j in range(N):
            gram = sum(beta((i, p, q)) * beta((j, p, q)) for p, q in PAIRS)
            assert gram == (3 if i == j else 0)

    sigma = sigma_form()
    assert sum(value != 0 for value in sigma) == 30
    assert set(sigma) <= {-1, 0, 1}
    matrix = alternation_matrix()
    assert len(matrix) == 330 and len(matrix[0]) == 210
    for row in matrix:
        assert sum(a * b for a, b in zip(row, sigma)) == 0
    ranks = [rank_mod(matrix, prime) for prime in PRIMES]
    assert ranks == [209, 209, 209], ranks
    rank = ranks[0]
    # rank_Q >= rank_Fp = 209; nonzero sigma in ker(D) gives rank_Q <= 209.
    # Therefore the real kernel is exactly span_R{sigma}.

    beta04 = pair_norm_beta_squared(0, 4)
    beta03 = pair_norm_beta_squared(0, 3)
    sigma04 = pair_norm_sigma_squared(sigma, 0, 4)
    sigma03 = pair_norm_sigma_squared(sigma, 0, 3)
    assert (beta04, sigma04) == (Fraction(0), 4)
    assert (beta03, sigma03) == (Fraction(1, 3), 3)
    support04 = [(pq, sigma_value(sigma, (0, 4, *pq))) for pq in PAIRS
                 if sigma_value(sigma, (0, 4, *pq))]
    support03 = [(pq, sigma_value(sigma, (0, 3, *pq))) for pq in PAIRS
                 if sigma_value(sigma, (0, 3, *pq))]
    assert support04 == [((1, 6), -1), ((1, 9), -1), ((2, 3), 1), ((5, 8), -1)]
    assert support03 == [((2, 4), -1), ((5, 9), -1), ((8, 9), -1)]
    # For gamma=t*sigma, the two pair-norm identities force distinct t^2.
    t2_from_04 = Fraction(1, sigma04)
    t2_from_03 = (Fraction(1) - beta03) / sigma03
    assert t2_from_04 == Fraction(1, 4)
    assert t2_from_03 == Fraction(2, 9)
    assert t2_from_04 != t2_from_03

    print("PASS: cyclic 10_3 beta is balanced; D has exact rational rank 209 and kernel span(sigma)")
    print("PASS: pair (0,4) forces t^2=1/4, while pair (0,3) forces t^2=2/9")
    print("CONCLUSION: this balanced trivector has no BVCP 4-form extension to R^11")


if __name__ == "__main__":
    main()
