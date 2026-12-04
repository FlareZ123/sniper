#!/usr/bin/env python3
"""Independent ordinary-embedding diagnostic for Agent26, no author-code import.

Reconstructs the proof's constant maps, then searches injective assignments using
only arc equations. In particular the embedding oracle does not use acyclicity,
cycle length, maximum indegree, or the claimed negative obstruction.
Run: python pattern_embedding_check26.py
The unbounded proof remains analytic; this bounded search is diagnostic.
"""
import itertools
import json
from collections import Counter

PROOF_BLOB = "7cc1120b47b2f2f4b90c1bb1baf8b37b90916350"


def cycle_present(g):
    for start in range(len(g)):
        seen = set()
        v = start
        while v != -1 and v not in seen:
            seen.add(v)
            v = g[v]
        if v != -1:
            return True
    return False


def prime_after(k):
    q = k + 1
    while any(q % d == 0 for d in range(2, int(q**0.5) + 1)):
        q += 1
    return q


def next_power_two(n):
    return 1 << (n - 1).bit_length()


def construct(g):
    k = len(g)
    incoming = Counter(v for v in g if v != -1)
    cyclic = cycle_present(g)
    if cyclic:
        q = prime_after(k)
        roots = list(range(q))
        capacity = {z: max(1, incoming[z]) for z in roots}
        d = next_power_two(sum(capacity.values()))
        capacity[0] += d - sum(capacity.values())
        root_map = {z: (z + 1) % q for z in roots}
    else:
        q = None
        r = max(incoming.values())
        d = next_power_two(r * (k + 1))
        s = (d + r - 1) // r
        roots = sorted(incoming)
        roots += [z for z in range(d) if z not in incoming][:s - len(roots)]
        spare = next(z for z in roots if z not in incoming)
        capacity = {z: r for z in roots}
        capacity[spare] = d - r * (s - 1)
        root_map = {z: z for z in roots}

    def complete(prescribed):
        f = [-1] * d
        slots = capacity.copy()
        for u, v in prescribed.items():
            assert f[u] == -1 and slots[v] > 0
            f[u] = v
            slots[v] -= 1
        unassigned = (u for u in range(d) if f[u] == -1)
        targets = (v for v in sorted(slots) for _ in range(slots[v]))
        pairs = list(zip(unassigned, targets))
        assert len(pairs) == d - len(prescribed)
        for u, v in pairs:
            f[u] = v
        assert min(f) >= 0
        return tuple(f)

    h0 = complete(root_map)
    h1 = complete({u: v for u, v in enumerate(g) if v != -1})
    assert Counter(h0) == Counter(h1) == Counter(capacity)
    vmap = [-1] * d
    for z in range(d):
        left = [u for u in range(d) if h1[u] == z]
        right = [u for u in range(d) if h0[u] == z]
        assert len(left) == len(right)
        for a, b in zip(left, right):
            vmap[a] = b
    assert sorted(vmap) == list(range(d))
    assert tuple(h0[vmap[u]] for u in range(d)) == h1
    return h0, h1, q


def ordinary_embedding(g, host):
    """Return an injective arc-preserving map, or None; extra arcs are ignored."""
    k, n = len(g), len(host)
    if k > n:
        return None
    incoming = [[u for u in range(k) if g[u] == v] for v in range(k)]
    order = sorted(range(k), key=lambda v: -(len(incoming[v]) + (g[v] >= 0)))
    assignment = [-1] * k
    used = set()

    def visit(depth):
        if depth == k:
            return tuple(assignment)
        v = order[depth]
        w = g[v]
        for x in range(n):
            if x in used:
                continue
            if w == v and host[x] != x:
                continue
            if w != -1 and assignment[w] != -1 and host[x] != assignment[w]:
                continue
            if w != -1 and w != v and assignment[w] == -1 and host[x] in used:
                continue
            if any(assignment[u] != -1 and host[assignment[u]] != x for u in incoming[v]):
                continue
            assignment[v] = x
            used.add(x)
            answer = visit(depth + 1)
            if answer is not None:
                return answer
            used.remove(x)
            assignment[v] = -1
        return None

    return visit(0)


def copies(f, count):
    n = len(f)
    return tuple(c * n + f[x] for c in range(count) for x in range(n))


def iterate(f, power):
    answer = tuple(range(len(f)))
    for _ in range(power):
        answer = tuple(f[x] for x in answer)
    return answer


def literal_oracle(g, f):
    return next((a for a in itertools.permutations(range(len(f)), len(g))
                 if all(v == -1 or f[a[u]] == a[v] for u, v in enumerate(g))), None)


def main():
    stats = Counter()
    # Check the general embedding routine against literal injections, independently
    # of the candidate gadgets, on every tiny host map and partial pattern.
    for n in range(1, 4):
        for f in itertools.product(range(n), repeat=n):
            for k in range(n + 1):
                for g in itertools.product(range(-1, k), repeat=k):
                    a = ordinary_embedding(g, f)
                    b = literal_oracle(g, f)
                    assert (a is None) == (b is None), (g, f, a, b)
                    stats['oracle_crosschecks'] += 1

    for k in range(1, 5):
        for g in itertools.product(range(-1, k), repeat=k):
            if all(v == -1 for v in g):
                for n in range(k + 2):
                    assert (ordinary_embedding(g, tuple(range(n))) is not None) == (n >= k)
                    stats['edgeless_cardinality_checks'] += 1
                continue
            h0, h1, q = construct(g)
            stats['cyclic_patterns' if q is not None else 'acyclic_patterns'] += 1
            assert ordinary_embedding(g, h1) is not None, ('missing positive', g, h1)
            stats['positive_embedding_checks'] += 1
            maps = {h0}
            if q is not None:
                maps.add(iterate(h0, q - 1))
            else:
                assert iterate(h0, 7) == h0
            for f in maps:
                for multiplicity in (1, 2):
                    target = copies(f, multiplicity)
                    assert ordinary_embedding(g, target) is None, ('false positive', g, target)
                    stats['negative_embedding_checks'] += 1
                    stats['negative_host_states'] += len(target)

    print(json.dumps({'proof_blob': PROOF_BLOB, 'max_pattern_vertices': 4,
                      'max_union_copies': 2, 'counts': dict(sorted(stats.items())),
                      'result': 'PASS'}, indent=2))


if __name__ == '__main__':
    main()
