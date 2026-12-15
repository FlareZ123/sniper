#!/usr/bin/env python3
"""Exact diagnostics for affine enumerators and matching-cover edit stability.

No numerical tolerance; no external dependencies. The general theorems are
proved in the companion manuscript, not inferred from these finite tests.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial, prod
import random

rng = random.Random(115508102)

def parity(x):
    return x.bit_count() & 1

def span(gens):
    H = {0}
    for g in gens:
        H |= {h ^ g for h in H}
    return H

def info_set(H, q):
    I = 0
    for i in range(q):
        J = I | (1 << i)
        if len({h & J for h in H}) > len({h & I for h in H}):
            I = J
    assert len({h & I for h in H}) == len(H)
    assert len(H) == 1 << I.bit_count()
    return I

def test_affine():
    ncases = nwords = 0
    for q in range(1, 11):
        for _ in range(40):
            H = span([rng.randrange(1 << q) for _ in range(rng.randrange(q + 1))])
            I = info_set(H, q)
            v = rng.randrange(1 << q)
            A = {v ^ h for h in H}
            assert len({a & I for a in A}) == len(H)
            t = [F(rng.randrange(7), 6) for _ in range(q)]
            mass = lambda a: prod((t[i] for i in range(q) if (a >> i) & 1), start=F(1))
            z = prod((1 + t[i] for i in range(q) if (I >> i) & 1), start=F(1))
            assert sum(map(mass, A)) <= z
            assert sum(mass(a) for a in A if a) <= z - 1 + max(t)
            # Exact grouping of two shifted twist families by their product masks.
            J = rng.randrange(q + 1)
            short = [u for u in range(1, 1 << q) if u.bit_count() <= J]
            L = set(rng.randrange(1 << q) for _ in range(3))
            for k in L:
                direct = sum(mass(u) for h in H for u in short if h ^ u == k)
                grouped = sum(mass(u) for u in short if u ^ k in H)
                assert direct == grouped <= z - 1 + max(t)
            ncases += 1
            nwords += len(A)
    return ncases, nwords

def test_gram():
    # Full Walsh systems give exact orthogonality. Random unary signs provide
    # arbitrary nonstructured targets; the Gram argument bounds the whole list.
    checked = 0
    for q in range(2, 9):
        N = 1 << q
        for _ in range(12):
            unary = [rng.choice((-1, 1)) for _ in range(N)]
            theta = F(rng.randrange(1, 5), 5)
            coeff = [sum(unary[y] * (-1 if parity(h & y) else 1) for y in range(N)) for h in range(N)]
            E = [a for a in coeff if abs(a) > theta * N / 2]
            assert sum(a*a for a in coeff) == N*N
            assert len(E) * theta * theta < 4 if E else True
            checked += 1
    return checked

def rnd_tournament(q):
    T = [0] * q
    for i, j in combinations(range(q), 2):
        a, b = (i, j) if rng.randrange(2) else (j, i)
        T[b] |= 1 << a  # incoming parity row
    return T

def parity_target(T, S, q):
    return sum((parity(T[i] & S) << i) for i in range(q) if (S >> i) & 1)

def all_unary(T, p, m):
    q = len(T)
    B = [[F(0) for _ in range(1 << q)] for _ in range(m + 1)]
    for S in range(1 << q):
        n = S.bit_count()
        if n > m:
            continue
        w = (1 << n) * factorial(n) * prod((p[i] for i in range(q) if (S >> i) & 1), start=F(1))
        a = parity_target(T, S, q)
        free = ((1 << q)-1) ^ S
        f = free
        while True:
            B[n][a | f] += w
            if f == 0:
                break
            f = (f - 1) & free
    return B

def greedy_cover(defects, S, A):
    outside = S & ~A
    rem = outside
    picked = []
    for i, j in defects:
        e = (1 << i) | (1 << j)
        if rem & e == e:
            rem ^= e
            picked.append((i, j))
    assert all(rem & ((1 << i) | (1 << j)) != ((1 << i) | (1 << j)) for i, j in defects)
    return picked

def test_edits():
    instances = targets = covers = 0
    for q in range(3, 9):
        for _ in range(12):
            m = rng.randrange(2, q + 1)
            T0 = rnd_tournament(q)
            T = T0.copy()
            W = [rng.randrange(1, 9) for _ in range(q)]
            p = [F(w, sum(W)) for w in W]
            A = rng.randrange(1 << q) if rng.randrange(2) else 0
            defects = []
            for i, j in combinations(range(q), 2):
                if rng.randrange(4) == 0:
                    T[i] ^= 1 << j
                    T[j] ^= 1 << i
                    defects.append((i, j))
            eps = sum(p[i] for i in range(q) if (A >> i) & 1)
            delta = 2 * sum(p[i]*p[j] for i, j in defects if not (A & ((1<<i)|(1<<j))))
            B0 = all_unary(T0, p, m)
            B = all_unary(T, p, m)
            C = max(max(row) for row in B0)
            witness = F(0)
            for k in range(m + 1):
                for l in range((m-k)//2 + 1):
                    s = k + 2*l
                    # choose the exceptional anchor positions and disjoint defect pairs
                    mult = factorial(m)//(factorial(m-s)*factorial(k)*(2**l)*factorial(l))
                    witness += mult * (2**s) * eps**k * delta**l
            assert witness >= 1
            for u in range(1 << q):
                assert B[m][u] <= C*witness
                assert abs(B[m][u]-B0[m][u]) <= 2*C*(witness-1)
                targets += 1
            for S in range(1 << q):
                if S.bit_count() == m:
                    greedy_cover(defects, S, A)
                    covers += 1
            instances += 1
    return instances, targets, covers

if __name__ == '__main__':
    print('affine cases/words:', *test_affine())
    print('Walsh/Gram lists:', test_gram())
    print('edit instances/targets/endpoint covers:', *test_edits())
    print('PASS exact robust-interface diagnostics')
