#!/usr/bin/env python3
"""Exact diagnostics for the odd-rectangle absorber theorem (no dependencies)."""
from itertools import combinations, product
from math import prod, comb, factorial


def subset_sums(blocks):
    out = {0}
    for b in blocks:
        out |= {x ^ b for x in out}
    return out


def paths(p, k, hamilton=False):
    if p == 1:
        return [[0, 1] for _ in range(k)]
    if hamilton:
        assert k == 2
        gray = [i ^ (i >> 1) for i in range(1 << p)]
        m = gray.index((1 << p) - 1)
        return [gray[:m+1], [0] + gray[:m-1:-1]]
    assert k <= p
    return [[0] + [(sum(1 << ((t+i) % p) for i in range(j)))
                    for j in range(1, p+1)] for t in range(k)]


def build(ps, k, hamilton=False):
    # Each record is (absorber, tiling without U, tiling with U).
    if not ps:
        return {0}, [(set(), [], [frozenset({0})]) for _ in range(k)]
    p = ps[0]
    V, inner = build(ps[1:], k, hamilton)
    U = {x << p | y for x in V for y in (0, (1 << p)-1)}
    records = []
    for t, path in enumerate(paths(p, k, hamilton)):
        assert len(path) % 2 == 0
        A = {x << p | y for x in V for y in path[1:-1]}
        T = [[], []]
        for j, (u, v) in enumerate(zip(path, path[1:])):
            B, S0, S1 = inner[(t+(j % 2)) % k]
            lifted = {x << p | y for x in B for y in (u, v)}
            assert not A & lifted
            A |= lifted
            for with_u in (0, 1):
                chosen = (j % 2 == 1-with_u)
                T[with_u] += [frozenset(x << p | y for x in F for y in (u, v))
                              for F in (S1 if chosen else S0)]
        records.append((A, T[0], T[1]))
    return U, records


def face_mask(F, r):
    a = min(F)
    mask = 0
    for x in F:
        mask |= a ^ x
    assert mask.bit_count() == r and len(F) == 1 << r
    assert F == frozenset(a ^ x for x in subset_sums([1 << i for i in range(mask.bit_length()) if mask >> i & 1]))
    return mask


def verify_tiling(T, S, r):
    seen = set()
    orientations = []
    for F in T:
        orientations.append(face_mask(F, r))
        assert not seen & F
        seen.update(F)
    assert seen == S
    return orientations


def lam(S, T):
    return sum((-1)**((x ^ T).bit_count()) for x in S if x & T == T)


def check_build(ps, hamilton=False):
    r, d = len(ps), sum(ps)
    k = 2 if hamilton else min((p for p in ps if p > 1), default=2)
    U, records = build(ps, k, hamilton)
    blocks = []
    offset = 0
    for p in ps:
        blocks.append(((1 << p)-1) << offset)
        offset += p
    assert U == subset_sums(blocks)
    taken = set(U)
    orientations = {sum(s) for s in product(*[[1 << i for i in range(d) if b >> i & 1] for b in blocks])}
    for A, T0, T1 in records:
        assert not taken & A
        taken |= A
        O = verify_tiling(T0, A, r) + verify_tiling(T1, A | U, r)
        if not hamilton:
            assert len(A) == (1 << (r-1))*(prod(ps)-1)
            assert set(O) == orientations and len(O) == len(orientations)
    if hamilton:
        assert len(taken) == 1 << d
    return len(records)


def is_rectangle(U, r):
    a = min(U)
    V = {x ^ a for x in U}
    # Minimal nonzero supports of an odd rectangle are its direction blocks.
    candidates = sorted(V - {0}, key=lambda x: (x.bit_count(), x))
    blocks = []
    for x in candidates:
        if any(x & b == b for b in blocks):
            continue
        blocks.append(x)
    return (len(blocks) == r and all(b.bit_count() % 2 for b in blocks)
            and all(a & b == 0 for a,b in combinations(blocks, 2))
            and subset_sums(blocks) == V)


def exact_small(d, r):
    masks = [s for s in range(1 << d) if s.bit_count() < r]
    vertices = range(1 << d)
    count = 0
    for size in range(1, (1 << r)+1):
        if size % 2:
            continue  # Lambda_empty forces even cardinality.
        for U in combinations(vertices, size):
            if any(lam(U, t) for t in masks):
                continue
            assert size == 1 << r and is_rectangle(U, r)
            count += 1
    labeled = sum((-1)**j * comb(r,j) * (r+1-2*j)**d for j in range(r+1)) // (1 << r)
    assert count == ((1 << (d-r))*labeled)//factorial(r)
    return count


if __name__ == '__main__':
    local = full = 0
    for r in range(1, 5):
        for ps in product(range(1, 8, 2), repeat=r):
            if sum(ps) <= 15:
                local += check_build(ps)
            if sum(ps) <= 10:
                full += check_build(ps, True)
    counts = {(d,r): exact_small(d,r) for d in range(1,5) for r in range(1,d+1)}
    counts[5,2] = exact_small(5,2)
    print('PASS', local, 'minimum absorber constructions;', full,
          'Hamilton-cycle complementary absorbers; exact small counts:', counts)
