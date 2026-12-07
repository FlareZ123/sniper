#!/usr/bin/env python3
"""Exact certificate for Li--Yuan Conjectures 4.1 and 4.2 (arXiv:2607.02239v1).
No external libraries, random search, finite-field factorization, or numerical tests.
"""
from collections import Counter
from math import comb

N, F, R = 431, 43, 10
REPS = (1, 5, 7, 11, 13, 19, 23, 31, 35, 47)
P = (2, 2, 2, 2, 0, 1, 1, 2, 0, 2)
SEEDS = (
    (2, 2, 1, 2, 1, 2, 1, 2, 2, 2),
    (2, 2, 1, 2, 1, 1, 1, 2, 1, 1),
    (2, 2, 2, 2, 2, 2, 2, 1, 1, 1),
    (2, 2, 1, 1, 2, 1, 1, 1, 1, 2),
    (2, 2, 1, 1, 1, 2, 1, 1, 2, 1),
    (2, 2, 1, 2, 2, 2, 1, 2, 2, 1),
    (1, 1, 2, 1, 1, 1, 1, 2, 2, 2),
)
assert all(N % d for d in range(2, N))
assert pow(3, F, N) == 1 and all(pow(3, j, N) != 1 for j in range(1, F))
assert F % 2 == 1 and R * F == N - 1
C = tuple(tuple(a * pow(3, j, N) % N for j in range(F)) for a in REPS)
I = {a: i for i, c in enumerate(C) for a in c}
assert set(I) == set(range(1, N)) and len(I) == sum(map(len, C))

# Coefficients of nonzero e in F_3[X]/(X^N-1).
e = [F % 3] + [P[I[-k % N]] for k in range(1, N)]
assert e[0] == 1 and P[0] != F % 3
# Check E_i e = P_i e coefficient by coefficient (stronger than the
# representative-only check, which suffices by multiplication-by-3 invariance).
for i, c in enumerate(C):
    for k in range(N):
        assert sum(e[(k-j) % N] for j in c) % 3 == P[i] * e[k] % 3

M = []
for s in SEEDS:
    assert len(s) == R and all(a in (1, 2) for a in s)
    assert (1 + F * sum(s)) % 3 == 0
    values = tuple((1 + sum(s[j] * P[I[a*b % N]]
                            for j, b in enumerate(REPS))) % 3 for a in REPS)
    M.append(sum(1 << i for i, v in enumerate(values) if v))
assert M == [55, 59, 71, 86, 109, 124, 186]
assert M[3].bit_count() == 4
print('Seed masks:', M)

D = {sum(1 << I[a*REPS[i] % N] for i in range(R) if m >> i & 1)
     for m in M for a in REPS}
assert len(D) == 65
U = {m for m in range(1 << R) if any(m & w == w for w in D)}
assert len(U) == 501
counts = Counter(m.bit_count() for m in U)
assert [counts[k] for k in range(R+1)] == [0,0,0,0,15,120,190,120,45,10,1]
predicted = sum(comb(R, j) for j in range(R//2+1))
assert predicted == 638 and (1 << R) - len(U) == 523 < predicted
print('Known full-weight supports by size:', [counts[k] for k in range(R+1)])
print('No-full-weight cyclic codes <= 523 < 638; four-coset witness PASS')
