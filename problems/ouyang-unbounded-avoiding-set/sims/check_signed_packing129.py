#!/usr/bin/env python3
"""Exact standard-library replay of signed packing and parity counts.

The mathematical input is the established absence of balanced coefficient-two
relations of positive mass at most four. This script checks the new finite
combinatorial reductions; it does not re-prove the input theorem.
"""
import itertools
import json
from collections import Counter

K = 6
W = [v for v in itertools.product((-1, 0, 1), repeat=K)
     if sum(v) == 0 and sum(max(x, 0) for x in v) <= 2]
F4 = [v for v in itertools.product((0, 1, 2), repeat=K) if sum(v) == 4]
assert len(W) == 121 and len(set(W)) == 121
assert len(F4) == 90 and len(set(F4)) == 90
pairs = 0
for i, v in enumerate(W):
    for w in W[:i]:
        d = tuple(a-b for a, b in zip(v, w))
        assert any(d) and sum(d) == 0
        assert max(map(abs, d)) <= 2
        assert 1 <= sum(max(x, 0) for x in d) <= 4
        pairs += 1
assert pairs == 7260

def image(v, p):
    z = 0
    for a, x in zip(v, p):
        if a % 2:
            z ^= x
    return z

def histograms(p, q):
    R = [0]*q
    T = [0]*q
    for i, j in itertools.combinations(range(K), 2):
        R[p[i] ^ p[j]] += 1
    for U in itertools.combinations(range(K), 4):
        z = 0
        for i in U:
            z ^= p[i]
        T[z] += 1
    P = 0
    for x in p:
        P ^= x
    assert all(T[z] == R[P ^ z] for z in range(q))
    B = [(z == 0) + 2*R[z] + 6*T[z] for z in range(q)]
    C = [15*(z == 0) + 4*R[z] + T[z] for z in range(q)]
    actual_b = Counter(image(v, p) for v in W)
    actual_c = Counter(image(v, p) for v in F4)
    assert B == [actual_b[z] for z in range(q)]
    assert C == [actual_c[z] for z in range(q)]
    assert sum(B) == 121 and sum(C) == 90
    return R, T, B, C

tables = {}
for q in (2, 8):
    minimum = None
    witness = None
    count = 0
    j_peaks = {}
    for a, b, d, e in itertools.product(range(q), repeat=4):
        p = (a, b, 0, d, e, 0)
        R, T, B, C = histograms(p, q)
        assert R[0] >= 1 and C[0] >= 19
        peak = max(B+C)
        if minimum is None or peak < minimum:
            minimum, witness = peak, p
        if q == 2:
            j = a+b+d+e
            old = j_peaks.setdefault(j, peak)
            assert old == peak
        else:
            if R[0] == 1:
                assert len(set(p)) == 5 and T[0] >= 1
            assert C[0] >= 20
        count += 1
    assert minimum == {2:64, 8:20}[q]
    tables[q] = {"assignments":count, "minimum_peak":minimum,
                 "order_bound":q*minimum, "witness":witness,
                 "j_peaks":j_peaks}
assert tables[2]["j_peaks"] == {0:121, 1:70, 2:64, 3:67, 4:64}
print(json.dumps({"status":"PASS", "signed_vectors":len(W),
                  "weight_four_vectors":len(F4), "checked_pairs":pairs,
                  "parity":tables}, sort_keys=True))
