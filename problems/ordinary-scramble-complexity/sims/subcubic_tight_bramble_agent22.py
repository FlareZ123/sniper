#!/usr/bin/env python3
"""Independent exact finite diagnostics for the subcubic ctp/scramble theorem.

Standard library only.  This is exhaustive subset arithmetic on small graphs,
not an implementation of the stated XP algorithm and not the analytic proof.
The three decision routines deliberately use different representations:
cheap-cut orientations, full component arc consistency, and tight compatibility.
"""

from collections import Counter
from functools import lru_cache
from itertools import combinations
from random import Random
from time import perf_counter


def bits(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


def components(adj, mask):
    out = []
    while mask:
        reached = front = mask & -mask
        mask ^= front
        while front:
            low = front & -front
            front ^= low
            add = adj[low.bit_length() - 1] & mask
            mask ^= add
            reached |= add
            front |= add
        out.append(reached)
    return tuple(sorted(out))


def adjacency(n, edges):
    adj = [0] * n
    for u, v in edges:
        assert u != v and not (adj[u] >> v & 1)
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return tuple(adj)


def cheap_cuts(adj, k):
    full = (1 << len(adj)) - 1
    return tuple((side, full ^ side) for side in range(2, full, 2)
                 if sum((adj[v] & ~side).bit_count() for v in bits(side)) < k)


def deletion_domains(adj, k):
    full = (1 << len(adj)) - 1
    return tuple(sorted(set(components(adj, full ^ sum(1 << v for v in d))
                            for d in combinations(range(len(adj)), k - 1))))


def orientation_decision(domains, cuts, k):
    """Independent exact oracle by choosing allowed shores of all cheap cuts."""
    free = []
    current = domains
    for a, b in cuts:
        if a.bit_count() < k and b.bit_count() < k:
            return False
        if a.bit_count() < k or b.bit_count() < k:
            allowed = b if a.bit_count() < k else a
            current = tuple(tuple(c for c in d if c & allowed) for d in current)
            if not all(current):
                return False
        else:
            free.append((a, b))
    current = tuple(sorted(set(current)))

    @lru_cache(None)
    def visit(i, remaining):
        if i == len(free):
            return True
        for allowed in free[i]:
            next_domains = tuple(tuple(c for c in d if c & allowed)
                                 for d in remaining)
            if all(next_domains) and visit(i + 1, tuple(sorted(set(next_domains)))):
                return True
        return False

    return visit(0, current)


def ordinary_arc_consistency(domains, cuts):
    """No initial small-shore or rooted filtering: full raw component domains."""
    @lru_cache(None)
    def compatible(a, b):
        return bool(a & b) or all(not ((a & s == a and b & t == b) or
                                      (a & t == a and b & s == b))
                                  for s, t in cuts)

    live = [set(d) for d in domains]
    rounds = 0
    while all(live):
        values = set().union(*live)
        bad = {a for a in values
               if any(not any(compatible(min(a, b), max(a, b)) for b in d)
                      for d in live)}
        if not bad:
            return True, rounds
        live = [d - bad for d in live]
        rounds += 1
    return False, rounds


def tight_decision(adj, domains):
    """Exact branch search for tight-bramble components, without ordinary cuts."""
    domains = tuple(sorted(set(tuple(c for c in d if c.bit_count() >= 2)
                               for d in domains)))
    if not all(domains):
        return False

    @lru_cache(None)
    def compatible(a, b):
        return bool(a & b) or sum((adj[v] & b).bit_count() for v in bits(a)) >= 2

    @lru_cache(None)
    def visit(remaining):
        # Simultaneously satisfy forced domains; this also keeps recursion depth
        # independent of a long list of already determined singleton choices.
        while remaining:
            forced = {d[0] for d in remaining if len(d) == 1}
            if not forced:
                break
            if any(not compatible(min(a, b), max(a, b))
                   for a, b in combinations(forced, 2)):
                return False
            next_domains = tuple(tuple(b for b in d
                                       if all(compatible(min(a, b), max(a, b))
                                              for a in forced))
                                 for d in remaining if not forced.intersection(d))
            if not all(next_domains):
                return False
            remaining = tuple(sorted(set(next_domains)))
        if not remaining:
            return True
        chosen = min(remaining, key=len)
        for a in chosen:
            others = [d for d in remaining if a not in d]
            next_domains = tuple(tuple(b for b in d
                                       if compatible(min(a, b), max(a, b)))
                                 for d in others)
            if all(next_domains) and visit(tuple(sorted(set(next_domains)))):
                return True
        return False

    return visit(domains)


def crossing_cover_check():
    """All 3x3 crossing graphs and all one-side trace families.

    The opposite family is made maximal subject to pairwise >=2 crossing edges.
    A hitter for it covers every subfamily too, so no opposite family is omitted.
    """
    traces = range(1, 8)
    cases = 0
    for edge_mask in range(1, 1 << 9):
        edges = [(i, 3 + j) for i in range(3) for j in range(3)
                 if edge_mask >> (3 * i + j) & 1]
        vertices = 0
        for u, v in edges:
            vertices |= (1 << u) | (1 << v)
        valid_covers = [z for z in range(1 << 6) if z & ~vertices == 0
                        and all(z >> u & 1 or z >> v & 1 for u, v in edges)]
        allowed = {a: [b << 3 for b in traces
                       if sum(bool(a >> u & 1 and b >> (v - 3) & 1)
                              for u, v in edges) >= 2] for a in traces}
        for family_mask in range(1, 1 << 7):
            left = [a for a in traces if family_mask >> (a - 1) & 1]
            right = set(allowed[left[0]])
            for a in left[1:]:
                right.intersection_update(allowed[a])
            if not right:
                continue
            feasible = [z for z in valid_covers
                        if all(z & a for a in left) and all(z & b for b in right)]
            assert feasible
            z = min(feasible, key=int.bit_count)
            assert z.bit_count() <= len(edges)
            cases += 1
    return cases


def random_cubic(n, rng):
    while True:
        stubs = [v for v in range(n) for _ in range(3)]
        rng.shuffle(stubs)
        pairs = [tuple(sorted((u, v))) for u, v in zip(stubs[::2], stubs[1::2])]
        if any(u == v for u, v in pairs) or len(set(pairs)) < len(pairs):
            continue
        adj = adjacency(n, pairs)
        if len(components(adj, (1 << n) - 1)) == 1:
            return adj


def main():
    start = perf_counter()
    totals = Counter()
    totals['crossing_family_cases'] = crossing_cover_check()
    print('PASS crossing-cover lemma cases=', totals['crossing_family_cases'], flush=True)

    def check(adj, thresholds):
        totals['graphs'] += 1
        assert max(x.bit_count() for x in adj) <= 3
        assert len(components(adj, (1 << len(adj)) - 1)) == 1
        for k in thresholds:
            domains = deletion_domains(adj, k)
            cuts = cheap_cuts(adj, k)
            exact = orientation_decision(domains, cuts, k)
            arc, rounds = ordinary_arc_consistency(domains, cuts)
            tight = tight_decision(adj, domains)
            assert exact == arc == tight, (adj, k, exact, arc, tight)
            totals['decisions'] += 1
            totals['yes' if exact else 'no'] += 1
            totals['max_raw_ac_rounds'] = max(totals['max_raw_ac_rounds'], rounds)

    # Every labelled connected simple subcubic graph on 2,...,5 vertices.
    for n in range(2, 6):
        pairs = list(combinations(range(n), 2))
        for code in range(1 << len(pairs)):
            adj = adjacency(n, [e for i, e in enumerate(pairs) if code >> i & 1])
            if max(x.bit_count() for x in adj) > 3:
                continue
            if len(components(adj, (1 << n) - 1)) > 1:
                continue
            check(adj, range(2, n + 1))
        print('PASS all labelled connected subcubic graphs through n=', n,
              'decisions=', totals['decisions'], flush=True)

    rng = Random(220170)
    for n in (6, 8, 10, 12):
        for _ in range(15):
            check(random_cubic(n, rng), range(2, min(5, n) + 1))
        print('PASS seeded cubic n=', n, 'decisions=', totals['decisions'], flush=True)

    # Explicit cubic strict-gap graph from Agent16: tw=4, sn=5, dsn<=4.
    edges = [(0,3),(0,4),(0,7),(1,3),(1,9),(1,12),(2,5),(2,6),(2,9),
             (3,8),(4,6),(4,10),(5,7),(5,11),(6,12),(7,10),(8,11),
             (8,13),(9,11),(10,13),(12,13)]
    check(adjacency(14, edges), (5,))
    print('PASS', dict(totals), 'seconds=', round(perf_counter() - start, 3), flush=True)


if __name__ == '__main__':
    main()
