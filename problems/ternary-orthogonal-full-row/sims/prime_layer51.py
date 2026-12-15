#!/usr/bin/env python3
"""Exact regression for the odd determinant and prime-layer theorems.
The unrestricted proof is in ../im-results/prime-layer-classification-agent51.md.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import gcd
from random import Random
from prime_weight_screen51 import det, dot, prime, screen, valuation


def rank2(A):
    n = len(A[0])
    rows = [sum((int(x) & 1) << j for j, x in enumerate(row)) for row in A]
    rank = 0
    for j in range(n):
        pivot = next((i for i in range(rank, len(rows)) if rows[i] >> j & 1), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        for i in range(rank + 1, len(rows)):
            if rows[i] >> j & 1:
                rows[i] ^= rows[rank]
        rank += 1
    return rank


def check_minor(B):
    r = len(B)
    d = abs(det(B))
    if not d:
        return
    a, odd = valuation(d, 2)
    assert rank2(B) >= r-a
    Z = [[int(x == 0) for x in row] for row in B]
    assert rank2(Z) >= r-a-1
    assert sum(map(sum, Z)) >= max(0, r-a-1)
    assert odd**2 <= r*(r-1)**(r-1)
    # Sharper 2-adic factor, including a>=r-1.
    assert odd**2 * (4*(r-1))**a <= r*(r-1)**(r-1)*r**a


def paley(q):
    assert q % 2 and prime(q)
    residues = {i*i % q for i in range(1, q)}
    chi = lambda i: 0 if i % q == 0 else (1 if i % q in residues else -1)
    C = [[0]+[1]*q]+[[chi(-1)]+[chi(j-i) for j in range(q)] for i in range(q)]
    assert all(dot(x, y) == (q if i == j else 0) for i, x in enumerate(C) for j, y in enumerate(C))
    return C


def tensor_layer(q, H):
    C, c = paley(q), len(H)
    r = q+1
    A = [[x*y for x in row for y in H[0]] for row in C]
    A += [[int(j == i)*y for j in range(r) for y in h] for i in range(r) for h in H[1:]]
    w = [dot(x, x) for x in A]
    assert len(A) == r*c and all(len(x) == r*c for x in A)
    assert all(dot(x, y) == 0 for i, x in enumerate(A) for y in A[:i])
    t = valuation(q*c, q)[0]
    R = [x for x, u in zip(A, w) if u % q**t == 0]
    assert len(R) == r
    groups = defaultdict(list)
    for col in zip(*R):
        if any(col):
            assert col.count(0) == 1
            groups[col.index(0)].append(col)
    assert sorted(groups) == list(range(r))
    reps = []
    for i in range(r):
        cols = groups[i]
        assert len(cols) == c
        ref = cols[0]
        assert all(x == ref or x == tuple(-v for v in ref) for x in cols)
        reps.append(ref)
    assert abs(det(list(map(list, zip(*reps))))) == q**(r//2)
    for layer in range(1, t+1):
        es = [valuation(u, q)[0]-layer+1 for u in w if u % q**layer == 0]
        count, e = len(es), sum(es)
        assert q**(e+e%2) <= count*(count-1)**(count-1)
    # Literal scaled projection, not only its diagonal.
    for j in range(r*c):
        for k in range(r*c):
            x = Fraction(sum(row[j]*row[k] for row in R)*q**(t-1), q*c)
            assert x.denominator % q
    print(f"q={q}, layer={t}, repeated conference rank={r}, c={c}, ambient={r*c}")


def options(p, H, q, W, t=1):
    n, lo, hi = (259, 12, 252) if p == 37 else (329, 14, 318)
    r = q+1
    ans = []
    for c in range(lo, hi//r+1, 2):
        if q*c not in W or valuation(c, q)[0] != t-1:
            continue
        if p == 37 and c == 12 and r*c > n-H:
            continue
        if p == 47 and c == 14 and 2*r > H:
            continue
        ans.append(c)
    return ans


def capacity_table(p):
    n = 7*p
    W = screen(p)
    Hs = list(range(19, 260, 24)) if p == 37 else [36,84,132,180,228,276]
    Qs = [11,13,17,19,23,29,31] if p == 37 else [13,17,19,23,29,31,37]
    for H in Hs:
        cap = n-((1517 if p == 37 else 1692)+H)//12
        needs = [q+(1 if options(p,H,q,W) else 3) for q in Qs]
        max_count = max(i for i in range(len(needs)+1) if sum(sorted(needs)[:i]) <= cap)
        print(f"p={p}, H={H}, capacity={cap}, minima={needs}, max groups={max_count}")
        assert all(not options(p,H,q,W) for q in Qs if q >= 23)
        if p == 37:
            assert options(p,H,19,W) == ([12] if H == 19 else [])
            assert not options(p,H,11,W,t=2)
        else:
            assert options(p,H,19,W) == ([] if H == 36 else [14])
    return


def main():
    # Exhaustive small ternary matrices plus deterministic larger sampling.
    for n in (2,3):
        for a in product((-1,0,1), repeat=n*n):
            check_minor([a[i*n:(i+1)*n] for i in range(n)])
    rng = Random(5112)
    for n in range(4,13):
        for _ in range(300):
            check_minor([[rng.choice((-1,0,1)) for _ in range(n)] for _ in range(n)])
    for q in (3,5,7,11,13,17,19,23,29,31,37,47):
        tensor_layer(q, [[1,-1],[1,1]])
    # Higher layers: Paley skew conference + I gives a Hadamard of order 12 or 20.
    for q, h in ((3,11),(5,19)):
        C = paley(h)
        H = [[x+int(i==j) for j,x in enumerate(row)] for i,row in enumerate(C)]
        tensor_layer(q,H)
    for q in range(3,300):
        if prime(q):
            r=q+2
            # For t=1, an odd count forces at least two elevated weights;
            # total even valuation >=r+3. This scalar bound excludes r=q+2.
            assert r*(r-1)**(r-1) < q**(r+3)
            if q>=5:
                assert r*(r-1)**(r-1) < q**(r+1)
    capacity_table(37)
    capacity_table(47)
    print("PASS prime-layer classification and arithmetic regression")


if __name__ == '__main__':
    main()
