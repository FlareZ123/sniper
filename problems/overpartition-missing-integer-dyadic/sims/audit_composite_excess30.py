#!/usr/bin/env python3
"""Independent exact audit of Agent 139's composite-fundamental reduction.
Pinned source revision: 7952c526bebc00f50a0e18bced79ee7fa8965fab.
Class numbers are computed from reduced primitive forms; predicted residues
are computed independently from Legendre/factorial data. No dependencies.
"""
from itertools import combinations
from math import gcd, isqrt, prod

def leg(a, p):
    a %= p
    if not a:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1

def primes_upto(n):
    return [p for p in range(2, n + 1)
            if all(p % d for d in range(2, isqrt(p) + 1))]

def class_number(D):
    assert D >= 7 and D % 8 == 7
    total = 0
    for a in range(1, isqrt(D // 3) + 1):
        for b in range(-a, a + 1):
            if (D + b*b) % (4*a):
                continue
            c = (D + b*b) // (4*a)
            if c < a or ((abs(b) == a or a == c) and b < 0):
                continue
            if gcd(gcd(a, b), c) == 1:
                total += 1
    return total

def half_factorial(p):
    return prod(range(1, (p + 1) // 2)) % p

def semiprime_half_class_mod4(p, q):
    assert p % 8 == 7 and q % 8 == 1
    chi = leg(p, q)
    s = (q - 1) // 4
    z = pow(p, -s, q)
    if chi == -1:
        z = (-z * half_factorial(q)) % q
    assert z in (1, q - 1), (p, q, chi, z)
    z = 1 if z == 1 else -1
    return (-int(chi == -1) * leg(half_factorial(p), p) + 1 - z) % 4

def triple_quarter_class_parity(ps):
    assert len(ps) == 3 and prod(ps) % 8 == 7
    negative = [p for p in ps if p % 8 == 7]
    if len(negative) == 1:
        p = negative[0]
        q, r = [x for x in ps if x != p]
        x, y, z = (int(leg(i, j) == -1)
                   for i, j in ((p, q), (p, r), (q, r)))
        return (x*y + x*z + y*z) % 2
    assert len(negative) == 3
    return (1 + sum(all(leg(q, p) == -1 for q in ps if q != p)
                    for p in ps)) % 2

def z_weight_table(ap, aq, k):
    """Parity of (A_D-M_D)/2 for all valuation parities and K_D mod 4."""
    u, v = (ap // 2) % 2, (aq // 2) % 2
    ep, eq = ap % 2, aq % 2
    if ep:
        return (u + 1) % 2 if not eq else 0
    if eq:
        return (v + 1) % 2 if k % 2 == 0 else 0
    return ((u + v + 1) % 2 if k == 0 else
            u if k == 1 else
            (u + v) % 2 if k == 2 else
            (u + 1) % 2)

def test_fundamental_residues():
    primes = primes_upto(299)
    p7 = [p for p in primes if p % 8 == 7]
    p1 = [p for p in primes if p % 8 == 1]
    semiprime_count = 0
    semiprime_types = set()
    for p in p7:
        for q in p1:
            h = class_number(p*q)
            predicted = semiprime_half_class_mod4(p, q)
            assert h % 2 == 0 and (h // 2) % 4 == predicted, (p, q, h, predicted)
            semiprime_types.add((leg(p, q), predicted))
            semiprime_count += 1
    assert semiprime_types == {(-1, 1), (-1, 3), (1, 0), (1, 2)}
    p7 = [p for p in p7 if p < 150]
    p1 = [p for p in p1 if p < 150]
    triples = ([(p, q, r) for p in p7 for q, r in combinations(p1, 2)]
               + list(combinations(p7, 3)))
    triple_types = set()
    for ps in triples:
        h = class_number(prod(ps))
        predicted = triple_quarter_class_parity(ps)
        assert h % 4 == 0 and (h // 4) % 2 == predicted, (ps, h, predicted)
        triple_types.add((sum(p % 8 == 7 for p in ps), predicted))
    assert triple_types == {(1, 0), (1, 1), (3, 0), (3, 1)}
    print("FUNDAMENTAL_RESIDUES_PASS", semiprime_count, len(triples),
          sorted(semiprime_types), sorted(triple_types))

def test_Z_weight_identity():
    cases = 0
    for u in range(100):
        for v in range(100):
            for z in (-1, 1):
                k = 0 if z == 1 else 2
                a = (2*v + 1) * (k - 2*u - 1)
                assert (a - 1) % 2 == 0
                lhs = ((a - 1) // 2) % 2
                rhs = (u + v + int(z == 1)) % 2
                assert lhs == rhs, (u, v, z, lhs, rhs)
                cases += 1
    print("Z_WEIGHT_M_CASES_PASS", cases)

def test_Z_weight_all_cases():
    checked = 0
    for ap in range(40):
        for aq in range(40):
            for k in range(4):
                A = (aq + 1) * ((k if ap % 2 == 0 else 0) - ap - 1)
                M = int(ap % 2 == 0 and aq % 2 == 0 and k % 2 == 0)
                assert (A - M) % 2 == 0
                direct = ((A - M) // 2) % 2
                predicted = z_weight_table(ap, aq, k)
                assert direct == predicted, (ap, aq, k, direct, predicted)
                checked += 1
    print("Z_WEIGHT_ALL_CASES_PASS", checked)

def test_two_bit_equivalence():
    checked = 0
    for M in range(16):
        bits = [(M >> j) & 1 for j in range(4)]
        if sum(bits) % 2:
            continue
        for A2 in range(1 << 4):
            Z = [(A2 >> j) & 1 for j in range(4)]
            A = [(bits[j] + 2*Z[j]) % 4 for j in range(4)]
            for X2 in range(1 << 4):
                X = [(X2 >> j) & 1 for j in range(4)]
                first = (sum(A) + 2*sum(X)) % 4 == 0
                second = (sum(Z) + sum(X) + sum(bits)//2) % 2 == 0
                assert first == second, (bits, Z, X, first, second)
                checked += 1
    print("TWO_BIT_EQUIVALENCE_PASS", checked)

def test_conductor_parity():
    checked = 0
    for ell in (7, 17, 23, 31, 41, 47, 73):
        for chi in (-1, 1):
            m = ell - chi
            ranks = [r for r in range(1, m + 1, 2) if m % r == 0]
            for a in range(8):
                for b in range(8):
                    R = sum(ell**j for j in range(a + 1))
                    N = a + 1
                    for K in range(8):
                        for e in range(1, 5):
                            L = (m // 2) * sum(ell**j for j in range(e))
                            for rank in ranks:
                                assert L % rank == 0
                                direct = K*R*(L//rank) - N*e
                                predicted = N*e*int(K % 2 == 0 or m % 4 == 0)
                                assert (direct - predicted) % 2 == 0, (
                                    ell, chi, a, K, e, rank, direct, predicted)
                                checked += 1
    print("CONDUCTOR_PARITY_PASS", checked)

if __name__ == "__main__":
    test_fundamental_residues()
    test_Z_weight_identity()
    test_Z_weight_all_cases()
    test_two_bit_equivalence()
    test_conductor_parity()
    print("COMPOSITE_EXCESS30_AUDIT_PASS")
