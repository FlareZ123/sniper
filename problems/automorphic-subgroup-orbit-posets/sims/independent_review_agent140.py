#!/usr/bin/env python3
"""Independent finite audit of the p^2-marked quotient-cover argument.

The literal quotient and subgroup enumerators are independent of the author's
coordinate formulas. The script imports those formulas only for comparison.
This is finite corroboration, not a proof of the all-exponent theorem.
"""
from collections import Counter
from itertools import product
import random

from low_square_order15 import coordinate_data, quotient_invariants


def add(x, y, moduli):
    return tuple((a + b) % m for a, b, m in zip(x, y, moduli))


def scale(c, x, moduli):
    return tuple(c * a % m for a, m in zip(x, moduli))


def log_p(n, p):
    z = 0
    while n > 1:
        assert n % p == 0, (n, p)
        n //= p
        z += 1
    return z


def literal_invariants(objects, v, p):
    lengths, _, _, _, blocks = coordinate_data(objects)
    moduli = [p ** t for t in lengths]
    n, bound = len(lengths), max(lengths)
    zero = (0,) * n
    vector = tuple(p ** (t - 1) if (v >> k) & 1 else 0
                   for k, t in enumerate(lengths))
    line = {scale(c, vector, moduli) for c in range(p)}

    def canonical(x):
        return min(add(x, k, moduli) for k in line)

    marked = {zero}
    for obj, inds in blocks:
        if obj[0] == "P":
            _, t, ell = obj
            if ell == 0:
                continue
            gen = [0] * n
            gen[inds[0]] = p ** (t - ell)
            order = p ** ell
        else:
            _, t, w = obj
            gen = [0] * n
            gen[inds[0]] = p ** (t - 2)
            gen[inds[1]] = p ** (w - 1)
            order = p * p
        cyclic = [scale(c, tuple(gen), moduli) for c in range(order)]
        marked = {add(x, y, moduli) for x in marked for y in cyclic}

    elements = list(product(*[range(m) for m in moduli]))
    filtration = []
    for i in range(bound + 1):
        filtration.append({canonical(scale(p ** i, x, moduli))
                           for x in elements})
    marked_bar = {canonical(x) for x in marked}

    def p_image(x):
        return canonical(scale(p, x, moduli))

    marked_socle = {x for x in marked_bar if p_image(x) == canonical(zero)}
    u = [log_p(len(marked_socle & filtration[i]), p)
         for i in range(bound + 1)]
    w = []
    for i in range(bound + 1):
        marked_i = marked_bar & filtration[i]
        p_marked_i = {p_image(x) for x in marked_i}
        w.append([log_p(len(p_marked_i & filtration[j]), p)
                  for j in range(bound + 1)])

    sizes = [log_p(len(x), p) for x in filtration]
    layers = [sizes[i] - sizes[i + 1] for i in range(bound)]
    ambient = Counter({i + 1: layers[i] -
                       (layers[i + 1] if i + 1 < bound else 0)
                       for i in range(bound)})
    return +ambient, u, w


def line_choices(objects):
    _, _, _, _, blocks = coordinate_data(objects)
    for selected in product(*([[0] + [1 << k for k in inds]
                               for _, inds in blocks])):
        v = sum(selected)
        if v:
            yield v


def quotient_audit():
    random_count = 0
    rng = random.Random(1402026)
    objects = ([('P', t, ell) for t in range(1, 5)
                for ell in range(min(t, 2) + 1)] +
               [('T', t, w) for t in range(3, 5) for w in range(1, t - 1)])
    for p in (2, 3, 5):
        for _ in range(30):
            sample = tuple(sorted(rng.choices(objects, k=rng.randint(1, 2))))
            lengths, _, _, _, _ = coordinate_data(sample)
            if p ** sum(lengths) > 1500:
                continue
            for v in line_choices(sample):
                assert quotient_invariants(sample, v) == literal_invariants(sample, v, p)
                random_count += 1

    small = ([('P', t, ell) for t in range(1, 4)
              for ell in range(min(t, 2) + 1)] + [('T', 3, 1)])
    exhaustive_count = 0
    for p in (2, 3):
        for count in (1, 2):
            for indices in product(range(len(small)), repeat=count):
                sample = tuple(sorted(small[i] for i in indices))
                for v in line_choices(sample):
                    assert quotient_invariants(sample, v) == literal_invariants(sample, v, p)
                    exhaustive_count += 1

    three_count = 0
    rng = random.Random(140314)
    for p in (2, 3):
        for _ in range(12):
            sample = tuple(sorted(rng.choices(small, k=3)))
            for v in line_choices(sample):
                assert quotient_invariants(sample, v) == literal_invariants(sample, v, p)
                three_count += 1
    return random_count, exhaustive_count, three_count


def ambient_orbit_graph(p):
    """Enumerate all subgroups and automorphisms of R_3 direct-sum R_2."""
    n1, n2 = p ** 3, p ** 2
    zero = (0, 0)

    def add2(x, y):
        return ((x[0] + y[0]) % n1, (x[1] + y[1]) % n2)

    def mul2(k, x):
        return ((k * x[0]) % n1, (k * x[1]) % n2)

    elements = list(product(range(n1), range(n2)))

    def order(x):
        y = zero
        for k in range(1, p ** 4 + 1):
            y = add2(y, x)
            if y == zero:
                return k
        raise AssertionError("order bound exceeded")

    orders = {x: order(x) for x in elements}
    subgroups = {frozenset((zero,))}
    frontier = [frozenset((zero,))]
    while frontier:
        h = frontier.pop()
        for g in elements:
            if g in h:
                continue
            cyc = [mul2(k, g) for k in range(orders[g])]
            extension = frozenset(add2(x, y) for x in h for y in cyc)
            if extension not in subgroups:
                subgroups.add(extension)
                frontier.append(extension)

    autos = []
    for a in range(n1):
        if a % p == 0:
            continue
        for d in range(n2):
            if d % p == 0:
                continue
            for b in range(n2):
                for c in range(n2):
                    def f(x, a=a, b=b, c=c, d=d):
                        return ((a * x[0] + p * b * x[1]) % n1,
                                (c * x[0] + d * x[1]) % n2)
                    autos.append(f)

    images = {h: {frozenset(f(x) for x in h) for f in autos}
              for h in subgroups}
    unseen, orbits = set(subgroups), []
    while unseen:
        h = next(iter(unseen))
        orbit = images[h]
        orbits.append(orbit)
        unseen -= orbit

    reps = [next(iter(orbit)) for orbit in orbits]
    edges = set()
    for i, h in enumerate(reps):
        for j, k in enumerate(reps):
            if len(k) == p * len(h) and any(x <= k for x in images[h]):
                edges.add((i, j))
    ranks = [log_p(len(h), p) for h in reps]
    adjacency = {i: set() for i in range(len(reps))}
    for i, j in edges:
        adjacency[i].add(j)
    return {
        "group_order": len(elements), "subgroups": len(subgroups),
        "automorphisms": len(autos), "orbits": len(orbits),
        "covers": len(edges), "ranks": ranks, "adjacency": adjacency,
        "rank_counts": dict(Counter(ranks)),
    }


def rank_preserving_graph_isomorphic(a, b):
    if len(a["ranks"]) != len(b["ranks"]):
        return False
    n, A, B = len(a["ranks"]), a["adjacency"], b["adjacency"]
    indeg_a = [sum(i in A[j] for j in range(n)) for i in range(n)]
    indeg_b = [sum(i in B[j] for j in range(n)) for i in range(n)]
    outdeg_a = [len(A[i]) for i in range(n)]
    outdeg_b = [len(B[i]) for i in range(n)]
    ca = [(a["ranks"][i], indeg_a[i], outdeg_a[i]) for i in range(n)]
    cb = [(b["ranks"][i], indeg_b[i], outdeg_b[i]) for i in range(n)]
    if Counter(ca) != Counter(cb):
        return False
    mapping, used = {}, set()

    def compatible(i, j):
        if ca[i] != cb[j] or ((i in A[i]) != (j in B[j])):
            return False
        return all(((old_i in A[i]) == (old_j in B[j]) and
                    (i in A[old_i]) == (j in B[old_j]))
                   for old_i, old_j in mapping.items())

    def search():
        if len(mapping) == n:
            return True
        best, candidates = None, None
        for i in range(n):
            if i in mapping:
                continue
            possible = [j for j in range(n)
                        if j not in used and compatible(i, j)]
            if not possible:
                return False
            if candidates is None or len(possible) < len(candidates):
                best, candidates = i, possible
        for j in candidates:
            mapping[best] = j
            used.add(j)
            if search():
                return True
            used.remove(j)
            del mapping[best]
        return False

    return search()


def main():
    random_count, exhaustive_count, three_count = quotient_audit()
    p2, p3 = ambient_orbit_graph(2), ambient_orbit_graph(3)
    assert rank_preserving_graph_isomorphic(p2, p3)
    print({
        "quotient_checks": {
            "random_1_2_summands_p2_p3_p5": random_count,
            "exhaustive_1_2_summands_p2_p3": exhaustive_count,
            "random_3_summands_p2_p3": three_count,
            "total": random_count + exhaustive_count + three_count,
        },
        "ambient_R3_plus_R2": {
            "p2": {k: v for k, v in p2.items() if k not in ("ranks", "adjacency")},
            "p3": {k: v for k, v in p3.items() if k not in ("ranks", "adjacency")},
            "rank_preserving_cover_graph_isomorphic": True,
        },
        "result": "PASS",
    })


if __name__ == "__main__":
    main()
