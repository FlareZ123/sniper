#!/usr/bin/env python3
"""Finite terminal-profile closure at the strict 1/17 threshold (q<250).
Run with the A90 finite solver's ROW output on stdin:
  g++ -O3 -std=c++17 residual-composite-terminal-finite90.cpp -o /tmp/c90
  /tmp/c90 1 17 250 34 1 | python3 composite-parity3.py
Uses exact integer arithmetic, Cauchy-Davenport, Pollard and the stated
prime inverse theorems. The final hull census is literal, not a heuristic.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import gcd, isqrt
import sys


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def support(p, a, b):
    return min(p, a + b - 1) if min(a, b) > 0 else 0


@lru_cache(None)
def G(p, a, b, u):
    # Upper bound on ordered representations landing in u residues.
    return min(a * b, min(a, b) * u,
               a * b - max(k * (min(p, a + b - k) - u)
                           for k in range(min(a, b) + 1)))


def splits(q, b, c, s, t):
    p = q // 2
    for c0 in range((c + 1) // 2, min(c, p) + 1):
        c1 = c - c0
        if c1 > p:
            continue
        for b0 in range(max(0, b + c1 - p), min(b, p - c0) + 1):
            b1 = b - b0
            a0, a1 = b0 + c0, b1 + c1
            even = max(support(p, a0, b0), support(p, a1, b1))
            odd = max(support(p, a0, b1), support(p, a1, b0))
            # Both fibers are proper by A90's index-two theorem.
            for s0 in range(max(even, s - p + 1), min(p - 1, s - odd) + 1):
                s1 = s - s0
                u0, u1 = p - s0, p - s1
                if c0 and min(c0, u0) + min(c1, u1) < t:
                    continue
                if c1 and min(c1, u0) + min(c0, u1) < t:
                    continue
                if c0 * t > G(p, c0, c0, u0) + G(p, c0, c1, u1):
                    continue
                if c1 * t > G(p, c1, c1, u0) + G(p, c0, c1, u1):
                    continue
                yield (b0, b1, c0, c1, s0, s1)


def inverse_excludes(p, split, t):
    b = split[:2]
    c = split[2:4]
    s = split[4:]
    a = tuple(b[i] + c[i] for i in range(2))
    for i in range(2):
        for j in range(2):
            if not (b[i] and c[i] and b[j]):
                continue
            e = s[i ^ j] - a[i] - b[j] + 1
            assert e >= 0  # CD and proper S fiber.
            if e > 2 or (e == 2 and p < 53):
                continue
            if min(a[i], b[j], p - s[i ^ j]) < e + 3:
                continue  # stronger than all required inverse hypotheses.
            cap = (3 if i == j else 4) * e + 1
            if t > c[1 - j] + cap:
                return True
    return False


def last_hulls():
    p = 29
    hist = Counter()
    for la in (13, 14):
        for aa in combinations(range(la), 13):
            A = set(aa)
            if min(A) != 0 or max(A) != la - 1:
                continue
            for lb in (7, 8):
                for off in range(la - lb + 1):
                    for bb in combinations(range(off, off + lb), 7):
                        B = set(bb)
                        if min(B) != off or max(B) != off + lb - 1 or not B <= A:
                            continue
                        S = {(x + y) % p for x in A for y in B}
                        if len(S) > 20:
                            continue
                        C = A - B
                        d = min(sum((x + y) % p not in S for y in C) for x in C)
                        hist[d] += 1
    assert hist == {0: 36, 1: 59, 2: 2}, hist
    assert max(hist) < 4
    return dict(sorted(hist.items()))


def main():
    rows = [tuple(map(int, line.split()[1:])) for line in sys.stdin if line.startswith('ROW ')]
    assert len(rows) == len(set(rows)) == 123
    assert all(34 <= q < 250 and q == 2 * (q // 2) and prime(q // 2)
               and gcd(q, 15015) == 1 and 1 <= ell <= 4 and ell == s - 2*b-c+1
               for q,b,c,s,t,ell in rows)
    parity_count = 0
    rem = []
    for row in rows:
        q,b,c,s,t,ell = row
        for split in splits(q,b,c,s,t):
            parity_count += 1
            if not inverse_excludes(q // 2, split, t):
                rem.append((row, split))
    assert parity_count == 1286, parity_count
    assert rem == [((58,14,12,40,10,1),(7,7,6,6,20,20))], rem
    print('scalar profiles:', len(rows), 'parity splits:', parity_count,
          'inverse survivors:', len(rem))
    print('last split:', rem[0])
    print('97 hulls; same-parity minimum histogram:', last_hulls())
    print('counterexamples: 0')


if __name__ == '__main__':
    main()
