#!/usr/bin/env python3
"""Independent exact replay of the C3 completion table and its 4D lifts."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product


def cat(d):
    p = d - 1
    return [
        (0,) + (0,) * p,
        (0,) + (1,) * p,
    ] + [
        (1,) + (1,) * i + (2,) + (0,) * (p - 1 - i)
        for i in range(p)
    ] + [
        (2,) + (0,) * i + (2,) + (1,) * (p - 1 - i)
        for i in range(p)
    ]


def distance(a, b):
    return sum(x != y for x, y in zip(a, b))


def box_contains(t, x):
    return all(a != b for a, b in zip(t, x))


def exact_two(T):
    d = len(T[0])
    return len(set(T)) == len(T) and all(
        sum(box_contains(t, x) for t in T) in (0, 2)
        for x in product(range(3), repeat=d)
    )


def restriction_coloring(T, z):
    n = len(T)
    adj = [[] for _ in T]
    for i, j in combinations(range(n), 2):
        if not any(len({T[i][k], T[j][k], z[k]}) == 3
                   for k in range(len(z))):
            adj[i].append(j)
            adj[j].append(i)
    color = [None] * n
    color[0] = 0
    stack = [0]
    while stack:
        i = stack.pop()
        for j in adj[i]:
            wanted = 1 - color[i]
            if color[j] is None:
                color[j] = wanted
                stack.append(j)
            elif color[j] != wanted:
                return None
    if any(c is None for c in color):
        return None
    return tuple(color)


def canonical_root(U):
    root = U[0]
    return tuple(sorted(tuple((x - y) % 3 for x, y in zip(w, root))
                        for w in U))


def isomorphic(T, U):
    d = len(T[0])
    target = canonical_root(U)
    for root in T:
        shifted = [tuple((x - y) % 3 for x, y in zip(w, root))
                   for w in T]
        for scales in product((1, 2), repeat=d):
            relabeled = [tuple(x * s % 3 for x, s in zip(w, scales))
                         for w in shifted]
            for order in permutations(range(d)):
                candidate = tuple(sorted(tuple(w[i] for i in order)
                                          for w in relabeled))
                if candidate == target:
                    return True
    return False


T = cat(3)
assert T == [
    (0, 0, 0), (0, 1, 1), (1, 2, 0),
    (1, 1, 2), (2, 2, 1), (2, 0, 2),
]
assert exact_two(T)

fibers = defaultdict(list)
for z in product(range(3), repeat=3):
    bits = restriction_coloring(T, z)
    assert bits is not None, ("disconnected or non-bipartite", z)
    fibers[bits].append(z)

assert len(fibers) == 16, len(fibers)
cut_histogram = Counter()
extensions = []
for bits, allowed in fibers.items():
    assert len(set(allowed)) == len(allowed)
    for i, t in enumerate(T):
        lhs = sum(1 << (3 - distance(t, z)) for z in allowed)
        rhs = sum(1 << (3 - distance(t, u))
                  for j, u in enumerate(T) if bits[i] != bits[j])
        assert lhs == rhs, (bits, t, lhs, rhs)
    left_size = sum(bits)
    cut_histogram[min(left_size, len(T) - left_size), len(allowed)] += 1
    if left_size >= 2 and len(T) - left_size >= 2:
        K = [t + (bits[i],) for i, t in enumerate(T)]
        K.extend(z + (2,) for z in allowed)
        assert exact_two(K), (bits, allowed)
        extensions.append((len(allowed), K))

expected = Counter({(1, 1): 6, (3, 2): 9, (3, 3): 1})
assert cut_histogram == expected, cut_histogram
assert len(extensions) == 10

C4 = cat(4)
Q = [(a, b, (a + b) % 3, (a + 2 * b) % 3)
     for a, b in product(range(3), repeat=2)]
assert exact_two(C4)
assert exact_two(Q)
for z_count, K in extensions:
    if z_count == 2:
        assert isomorphic(K, C4), K
    else:
        assert z_count == 3
        assert isomorphic(K, Q), K

print("C3 fibers: 6 singleton, 9 two-word balanced, 1 three-word balanced")
print("C3 non-singleton extensions: 9 x C4, 1 x Q")
print("Independent direct-incidence and isomorphism replay: PASS")
