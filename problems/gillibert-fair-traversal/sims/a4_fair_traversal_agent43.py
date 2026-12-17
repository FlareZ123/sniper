#!/usr/bin/env python3
"""Exact rational certificate for fair traversal in every Cayley graph of A4."""
from fractions import Fraction
from itertools import permutations
from math import lcm
from pathlib import Path

DIGITS = "0123456789AB"

def compose(p, q):
    return tuple(p[q[i]] for i in range(4))

def inverse(p):
    out = [0] * 4
    for i, j in enumerate(p):
        out[j] = i
    return tuple(out)

def even(p):
    return sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4)) % 2 == 0

G = [p for p in permutations(range(4)) if even(p)]
assert len(G) == 12 and len(set(G)) == 12
index = {g: i for i, g in enumerate(G)}
identity = (0, 1, 2, 3)
assert G[0] == identity
assert all(compose(g, h) in index for g in G for h in G)
assert all(compose(compose(g, h), k) == compose(g, compose(h, k))
           for g in G for h in G for k in G)

# The seven inverse pairs: four pairs of 3-cycles, then three involutions.
used = set()
inverse_pairs = []
for g in G[1:]:
    if g in used:
        continue
    pair = tuple(sorted({g, inverse(g)}))
    inverse_pairs.append(pair)
    used.update(pair)
assert len(inverse_pairs) == 7
assert set().union(*(set(p) for p in inverse_pairs)) == set(G) - {identity}
assert [len(p) for p in inverse_pairs] == [2, 1, 2, 2, 2, 1, 1]
pair_index = {g: j for j, pair in enumerate(inverse_pairs) for g in pair}

def generated(mask):
    gens = [s for j, pair in enumerate(inverse_pairs) if mask >> j & 1 for s in pair]
    seen, todo = {identity}, [identity]
    while todo:
        x = todo.pop()
        for s in gens:
            y = compose(x, s)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return len(seen) == 12

def conjugate(g, x):
    return compose(compose(g, x), inverse(g))

def conjugate_mask(g, mask):
    out = 0
    for j, pair in enumerate(inverse_pairs):
        if mask >> j & 1:
            image = conjugate(g, pair[0])
            out |= 1 << pair_index[image]
    return out

def canonical_mask(mask):
    return min(conjugate_mask(g, mask) for g in G)

generating_masks = [m for m in range(1, 1 << 7) if generated(m)]
assert len(generating_masks) == 116
representatives = sorted({canonical_mask(m) for m in generating_masks})
assert len(representatives) == 19

cert_path = Path(__file__).with_name("A4CayleyWitnesses.txt")
certificates = {}
for line in cert_path.read_text(encoding="utf-8").splitlines():
    if not line.strip() or line.lstrip().startswith("#"):
        continue
    mask_s, sizes_s, weights_s, paths_s = line.split(";")
    mask = int(mask_s)
    sizes = [int(x) for x in sizes_s.split(",")]
    weights = [Fraction(x) for x in weights_s.split(",")]
    paths = [[DIGITS.index(ch) for ch in p] for p in paths_s.split(",")]
    assert mask not in certificates
    certificates[mask] = (sizes, weights, paths)
assert set(certificates) == set(representatives)

max_D = 0
max_base_paths = 0
for mask in representatives:
    sizes, weights, paths = certificates[mask]
    selected = [j for j in range(7) if mask >> j & 1]
    assert len(selected) == len(sizes) == len(weights) == len(paths)
    assert sum(weights) == 1 and all(w > 0 for w in weights)

    edge_orbits = []
    for j in selected:
        orbit = set()
        for g in G:
            for s in inverse_pairs[j]:
                orbit.add(tuple(sorted((index[g], index[compose(g, s)]))))
        edge_orbits.append(orbit)
    assert [len(o) for o in edge_orbits] == sizes
    assert all(not (edge_orbits[i] & edge_orbits[j])
               for i in range(len(edge_orbits)) for j in range(i))
    edge_set = set().union(*edge_orbits)
    m_edges = len(edge_set)
    assert m_edges == sum(sizes) and m_edges % 6 == 0

    path_counts = []
    for path in paths:
        assert len(path) == 12 and len(set(path)) == 12 and path[0] == 0
        counts = [0] * len(selected)
        for x_i, y_i in zip(path, path[1:]):
            x, y = G[x_i], G[y_i]
            step = compose(inverse(x), y)
            j = pair_index[step]
            assert j in selected
            counts[selected.index(j)] += 1
            assert tuple(sorted((x_i, y_i))) in edge_set
        assert sum(counts) == 11
        path_counts.append(counts)

    assert all(sum(weights[k] * path_counts[k][i] for k in range(len(paths)))
               == Fraction(11 * sizes[i], m_edges)
               for i in range(len(selected)))

    # Clear all rational denominators; q=m_edges/6 since orbit sizes are 6 or 12.
    D = 1
    for w in weights:
        D = lcm(D, w.denominator)
    q = m_edges // 6
    coefficients = [w * D * q for w in weights]
    assert all(x.denominator == 1 for x in coefficients)
    coefficients = [x.numerator for x in coefficients]
    N = sum(coefficients)
    assert N == D * q
    max_D = max(max_D, D)
    max_base_paths = max(max_base_paths, N)
    for i, orbit in enumerate(edge_orbits):
        aggregate = sum(coefficients[k] * path_counts[k][i] for k in range(len(paths)))
        assert aggregate == D * 11 * sizes[i] // 6
        stabilizer = 12 // sizes[i]
        assert stabilizer * aggregate == 22 * D

# Conjugation transfers each representative certificate to every generating mask.
assert {canonical_mask(m) for m in generating_masks} == set(certificates)
print("PASS: enumerated all 127 nonempty inverse-closed subsets of A4.")
print("PASS: 116 generate A4 and form exactly 19 conjugacy classes.")
print("PASS: all 19 classes have exact rational Hamilton-path certificates.")
print("PASS: every edge in every connected undirected Cayley graph of A4 has equal multiplicity.")
print(f"Certificate size: {len(certificates)} classes; max denominator {max_D}; max base multiset size {max_base_paths}.")
