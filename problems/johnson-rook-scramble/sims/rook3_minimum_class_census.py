#!/usr/bin/env python3
"""Exact conditional census of minimum rank-one divisors on K3 □ K3 □ K3.

Requires Python 3 and SymPy. The 63 square patterns are the complete list
from Agent 26's square-pencil classification. The recursive slice-rank
reduction says every non-slab minimum class has an energy-minimal
representative whose nine 2D coordinate slices all belong to this list.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
import sympy as sp

N, DEGREE, ROOT = 27, 18, 26


def square_patterns():
    out = set()

    def add(a):
        a = tuple(a)
        assert len(a) == 9 and sum(a) == 6
        out.add(a)

    # Slab classes: zero on a row/column, or complementary stack.
    for r0 in range(3):
        add([0 if r == r0 else 1 for r in range(3) for c in range(3)])
        add([2 if r == r0 else 0 for r in range(3) for c in range(3)])
    for c0 in range(3):
        add([0 if c == c0 else 1 for r in range(3) for c in range(3)])
        add([2 if c == c0 else 0 for r in range(3) for c in range(3)])

    # Mixed-cross classes: center/block, or either arm stack.
    for r0 in range(3):
        for c0 in range(3):
            cross = [0] * 9
            cross[r0 * 3 + c0] = 2
            for r in range(3):
                for c in range(3):
                    if r != r0 and c != c0:
                        cross[r * 3 + c] = 1
            add(cross)
            add([3 if r == r0 and c != c0 else 0
                 for r in range(3) for c in range(3)])
            add([3 if c == c0 and r != r0 else 0
                 for r in range(3) for c in range(3)])

    # Permutation-vacancy classes and their single-vacancy spikes.
    for p in permutations(range(3)):
        d = [0 if c == p[r] else 1 for r in range(3) for c in range(3)]
        add(d)
        for r in range(3):
            c0 = p[r]
            e = d.copy()
            e[r * 3 + c0] = 4
            for c in range(3):
                if c != c0:
                    e[r * 3 + c] = 0
            for rr in range(3):
                if rr != r:
                    e[rr * 3 + c0] = 0
            add(e)

    assert len(out) == 63
    return tuple(sorted(out))


def neighbors():
    adj = [[] for _ in range(N)]
    for a, b, c in product(range(3), repeat=3):
        v = a * 9 + b * 3 + c
        for x in range(3):
            if x != a:
                adj[v].append(x * 9 + b * 3 + c)
            if x != b:
                adj[v].append(a * 9 + x * 3 + c)
            if x != c:
                adj[v].append(a * 9 + b * 3 + x)
    assert all(len(x) == 6 for x in adj)
    return adj


def is_rank_one(d, adj):
    # Exact Dhar test at every zero; positive vertices are immediate.
    for z, chips in enumerate(d):
        if chips != 0:
            continue
        burned = {z}
        while True:
            new = {v for v in range(N) if v not in burned
                   and d[v] < sum(w in burned for w in adj[v])}
            if not new:
                break
            burned.update(new)
        if len(burned) == N:
            return False
    return True


def all_coordinate_slices_in_patterns(d, pattern_set):
    # Fix coordinate 0, 1, or 2; retain the other two in natural order.
    for a in range(3):
        s = tuple(d[a * 9 + b * 3 + c]
                  for b in range(3) for c in range(3))
        if s not in pattern_set:
            return False
    for b in range(3):
        s = tuple(d[a * 9 + b * 3 + c]
                  for a in range(3) for c in range(3))
        if s not in pattern_set:
            return False
    for c in range(3):
        s = tuple(d[a * 9 + b * 3 + c]
                  for a in range(3) for b in range(3))
        if s not in pattern_set:
            return False
    return True


def reduced_laplacian_inverse():
    L = sp.zeros(N, N)
    adj = neighbors()
    for v in range(N):
        L[v, v] = len(adj[v])
        for w in adj[v]:
            L[v, w] -= 1
    Lr = L[:ROOT, :ROOT]
    det = int(Lr.det())
    assert det == 2529990231179046912
    return Lr.inv(), det


def class_key(d, inv):
    # For equal-degree D,E, D~E iff Lr^{-1}(D-E)_red is integral.
    y = inv * sp.Matrix(d[:ROOT])
    return tuple(q % 1 for q in y)


def energy(d, inv):
    x = sp.Matrix([sp.Rational(v) - sp.Rational(2, 3) for v in d])
    return (x[:ROOT, :].T * inv * x[:ROOT, :])[0]


def slab_divisors():
    # The 9 coordinate-slab classes, in both effective representatives.
    pairs = []
    for axis in range(3):
        for fixed in range(3):
            d, e = [], []
            for a, b, c in product(range(3), repeat=3):
                on = (a, b, c)[axis] == fixed
                d.append(0 if on else 1)
                e.append(2 if on else 0)
            pairs.append((tuple(d), tuple(e)))
    return pairs


def canonical_under_automorphisms(d):
    # Aut(K3 □ K3 □ K3) = S3 wr S3: permute axes and symbols independently.
    alphabet = tuple(permutations(range(3)))
    best = None
    for p in permutations(range(3)):
        for aa in product(alphabet, repeat=3):
            out = [0] * N
            for a, b, c in product(range(3), repeat=3):
                old = (a, b, c)
                new = tuple(aa[i][old[p[i]]] for i in range(3))
                out[new[0] * 9 + new[1] * 3 + new[2]] = d[a * 9 + b * 3 + c]
            t = tuple(out)
            if best is None or t < best:
                best = t
    return best


def main():
    patterns = square_patterns()
    pattern_set = set(patterns)
    adj = neighbors()

    slice_candidates = set()
    for s0, s1, s2 in product(patterns, repeat=3):
        d = (tuple(s0[b * 3 + c] for b in range(3) for c in range(3))
             + tuple(s1[b * 3 + c] for b in range(3) for c in range(3))
             + tuple(s2[b * 3 + c] for b in range(3) for c in range(3)))
        assert sum(d) == DEGREE
        if all_coordinate_slices_in_patterns(d, pattern_set):
            slice_candidates.add(d)

    rank_one = sorted(d for d in slice_candidates if is_rank_one(d, adj))
    assert len(slice_candidates) == 147
    assert len(rank_one) == 111

    inv, det = reduced_laplacian_inverse()
    candidate_keys = [class_key(d, inv) for d in rank_one]
    assert len(set(candidate_keys)) == 111

    # Verify the 9 slab classes are mutually distinct and disjoint from these.
    slab_keys = []
    for d, e in slab_divisors():
        kd, ke = class_key(d, inv), class_key(e, inv)
        assert kd == ke
        slab_keys.append(kd)
    assert len(set(slab_keys)) == 9
    assert set(slab_keys).isdisjoint(set(candidate_keys))

    energies = Counter(str(energy(d, inv)) for d in rank_one)
    assert energies == Counter({"2/3": 12, "1": 18, "8/9": 54, "2": 27})

    orbits = defaultdict(list)
    for d in rank_one:
        orbits[canonical_under_automorphisms(d)].append(d)
    orbit_sizes = sorted(map(len, orbits.values()))
    assert orbit_sizes == [12, 18, 27, 54]

    print("square minimum-divisor patterns:", len(patterns))
    print("3D arrays with all 9 square slices minimum:", len(slice_candidates))
    print("among them, rank-one arrays:", len(rank_one))
    print("pairwise distinct classes (exact reduced-Laplacian keys):",
          len(set(candidate_keys)))
    print("distinct slab classes, disjoint from slice-balanced candidates:",
          len(set(slab_keys)))
    print("total classes, conditional on complete square classification and slice reduction:",
          111 + 9)
    print("reduced Laplacian determinant:", det)
    print("exact electrical-energy distribution:", dict(sorted(energies.items())))
    print("automorphism orbit sizes among non-slab classes:", orbit_sizes)
    for rep, orbit in sorted(orbits.items(), key=lambda x: (len(x[1]), x[0])):
        print("orbit", len(orbit), "representative slices:")
        for a in range(3):
            rows = ["".join(str(rep[a * 9 + b * 3 + c]) for c in range(3))
                    for b in range(3)]
            print("  " + "/".join(rows))


if __name__ == "__main__":
    main()
