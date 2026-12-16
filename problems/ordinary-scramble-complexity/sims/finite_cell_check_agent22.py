#!/usr/bin/env python3
"""Exact small checks for the three-terminal finite-cell transfer.

No automaton or general scramble-FPT claim.  Standard library only.
Checks finite unary profiles, matched global traces, tight binary cuts,
disconnected cells, and exact directional decisions in small contexts.
"""

from collections import Counter
from itertools import combinations
import json
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask -= bit


class Graph:
    def __init__(self, n, edges):
        self.n = n
        self.full = (1 << n) - 1
        self.edges = tuple((min(u, v), max(u, v), w) for u, v, w in edges)
        self.adj = [0] * n
        for u, v, w in self.edges:
            assert u != v and w >= 0
            self.adj[u] |= 1 << v
            self.adj[v] |= 1 << u
        self.costs = [self.cost(s) for s in range(1 << n)]

    def cost(self, s):
        return sum(w for u, v, w in self.edges if ((s >> u) ^ (s >> v)) & 1)

    def comps(self, mask):
        out = []
        while mask:
            todo = mask & -mask
            comp = 0
            while todo:
                bit = todo & -todo
                todo -= bit
                if comp & bit:
                    continue
                comp |= bit
                u = bit.bit_length() - 1
                todo |= self.adj[u] & mask & ~comp
            out.append(comp)
            mask &= ~comp
        return tuple(out)

    def trace(self, boundary, s, h):
        allowed = self.full & ~(boundary & ~s) & ~h
        return sum(c for c in self.comps(allowed) if c & s)

    def tight(self, s, terminals):
        return all(c & terminals for c in self.comps(s) + self.comps(self.full ^ s))


def local_profile(g, labels, r=6, budget=2):
    boundary = sum(1 << x for x in labels)
    interiors = list(bits(g.full ^ boundary))
    subsets = [sum(1 << labels[i] for i in bits(m)) for m in range(1 << len(labels))]
    cutlists = [[x for x in range(1 << g.n) if x & boundary == q] for q in subsets]
    mu = tuple(min(r, min(g.costs[x] for x in row)) for row in cutlists)
    typed = []
    for j in range(budget + 1):
        bucket = {}
        for vv in combinations(interiors, j):
            h = sum(1 << x for x in vv)
            pi = []
            nu = []
            for s in subsets:
                comps = g.comps(g.full & ~(boundary & ~s) & ~h)
                pi.append(tuple(sorted(c & s for c in comps if c & s)))
                trace = sum(c for c in comps if c & s)
                for row in cutlists:
                    nu.append(min([r] + [g.costs[x] for x in row if trace & ~x == 0]))
            typ = (tuple(pi), tuple(nu))
            bucket.setdefault(typ, []).append(h)
        typed.append(bucket)
    signature = (mu, tuple(frozenset(bucket) for bucket in typed))
    return signature, typed


def network(cell):
    """Three unit two-edge arms join boundary ports 0,1 via T vertices.

    Ports 0,1 form one 3-edge class even for a disconnected cell.
    No cell connectedness is used.
    """
    n = cell.n
    terminals = tuple(range(n, n + 3))
    edges = list(cell.edges)
    for t in terminals:
        edges.extend([(0, t, 1), (1, t, 1)])
    return Graph(n + 3, edges), terminals


def map_retained(mask, old_cell, new_cell):
    """Map new ports and three T vertices to corresponding old vertices."""
    out = mask & 3
    for j in range(3):
        if mask & (1 << (new_cell.n + j)):
            out |= 1 << (old_cell.n + j)
    return out


def matched_traces(old_cell, new_cell, r, counters):
    op, ot = local_profile(old_cell, (0, 1), r)
    np, nt = local_profile(new_cell, (0, 1), r)
    assert op == np
    old, old_t = network(old_cell)
    new, new_t = network(new_cell)
    old_T = sum(1 << t for t in old_t)
    new_T = sum(1 << t for t in new_t)
    retained_new = new_T | 3
    old_core = old_cell.full
    new_core = new_cell.full
    # Full simultaneous type matching: a local H may be mapped once, and
    # its whole type serves EVERY original terminal subset S.
    type_of_new = {h: typ for bucket in nt for typ, hs in bucket.items() for h in hs}
    old_for = {(j, typ): hs[0] for j, bucket in enumerate(ot) for typ, hs in bucket.items()}
    pairs = []
    for j in range(3):
        for vv in combinations(list(bits(new.full ^ new_T)), j):
            Hn = sum(1 << v for v in vv)
            hb = Hn & 3
            hi = Hn & (new_core ^ 3)
            Ho = hb | old_for[(hi.bit_count(), type_of_new[hi])]
            for sm in range(1, 8):
                Sn = sum(1 << new_t[i] for i in bits(sm))
                So = sum(1 << old_t[i] for i in bits(sm))
                cn = new.trace(new_T, Sn, Hn)
                co = old.trace(old_T, So, Ho)
                assert map_retained(cn & retained_new, old_cell, new_cell) == co & (old_T | 3)
                assert bool(cn & new_core) == bool(co & old_core)
                # Unary global cut extensions with fixed original-T assignment.
                for qm in range(8):
                    Qn = sum(1 << new_t[i] for i in bits(qm))
                    Qo = sum(1 << old_t[i] for i in bits(qm))
                    an = min([r] + [new.costs[x] for x in range(1 << new.n)
                                    if x & new_T == Qn and cn & ~x == 0])
                    ao = min([r] + [old.costs[x] for x in range(1 << old.n)
                                    if x & old_T == Qo and co & ~x == 0])
                    assert an == ao
                    counters['unary_extensions'] += 1
                pairs.append((cn, co))
                counters['matched_traces'] += 1
    # Audit every relevant tight cut, including disconnected cells.
    for x in range(1, new.full):
        if new.costs[x] >= 3 or not new.tight(x, new_T):
            continue
        assert x & new_core in (0, new_core)
        old_x = map_retained(x, old_cell, new_cell)
        if x & new_core:
            old_x |= old_core
        assert old.costs[old_x] == new.costs[x]
        for cn, co in pairs:
            assert (cn & ~x == 0) == (co & ~old_x == 0)
            assert (cn & x == 0) == (co & old_x == 0)
            counters['tight_trace_transfers'] += 1
        counters['tight_cuts'] += 1
    return old, new, old_t, new_t


def ordinary_directional(g, roots, h, r):
    """Exact component-CSP oracle; no cap or heuristic acceptance."""
    if h <= 0:
        return True
    if roots.bit_count() < h or g.n < h:
        return False
    domains_masks = []
    candidates = set()
    for vv in combinations(range(g.n), h - 1):
        deleted = sum(1 << v for v in vv)
        domain = tuple(c for c in g.comps(g.full ^ deleted) if c & roots)
        if not domain:
            return False
        domains_masks.append(domain)
        candidates.update(domain)
    candidates = sorted(candidates)
    idx = {c: i for i, c in enumerate(candidates)}
    domains = set(sum(1 << idx[c] for c in d) for d in domains_masks)
    # Inclusion-minimal domains suffice.
    ordered = sorted(domains, key=int.bit_count)
    minimal = []
    for d in ordered:
        if not any(e & d == e for e in minimal):
            minimal.append(d)
    full = (1 << len(candidates)) - 1
    compat = [full] * len(candidates)
    for cut in range(1, 1 << (g.n - 1)):
        if g.costs[cut] >= r:
            continue
        left = sum(1 << i for i, c in enumerate(candidates) if c & ~cut == 0)
        right = sum(1 << i for i, c in enumerate(candidates) if c & cut == 0)
        for i in bits(left):
            compat[i] &= ~right
        for i in bits(right):
            compat[i] &= ~left
    memo = set()

    def solve(allowed, pending):
        if not pending:
            return True
        key = (allowed, pending)
        if key in memo:
            return False
        choices = min((d & allowed for d in pending), key=int.bit_count)
        if not choices:
            memo.add(key)
            return False
        for c in bits(choices):
            bit = 1 << c
            new_pending = tuple(d for d in pending if not d & bit)
            if solve(allowed & compat[c], new_pending):
                return True
        memo.add(key)
        return False

    return solve(full, tuple(minimal))


def attach_context(w, terminals, exterior_edges, extra=3):
    # Exterior vertices 0,1,2 are the terminals; 3,... new exterior vertices.
    tr = list(terminals) + list(range(w.n, w.n + extra))
    edges = list(w.edges) + [(tr[u], tr[v], c) for u, v, c in exterior_edges]
    return Graph(w.n + extra, edges), sum(1 << x for x in tr)


def equality_cover_checks(counters):
    # Three labelled terminals 0,1,2; exterior nonterminals 3,...,8.
    possible = list(combinations(range(9), 2))
    # Exactly three occurrences, with repetitions allowed in a separate test.
    for es in combinations(possible, 3):
        cover = 9
        for size in range(4):
            if any(all(u < 3 or v < 3 or u in chosen or v in chosen for u, v in es)
                   for chosen in combinations(range(3, 9), size)):
                cover = size
                break
        saturated = cover == 3
        disjoint = len({v for e in es for v in e}) == 6 and all(u >= 3 and v >= 3 for u, v in es)
        assert saturated == disjoint
        counters['matching_equality_graphs'] += 1
    for e in possible:
        for f in possible:
            # A repeated positive occurrence cannot require three vertices.
            es = [e, e, f]
            assert any(all(u < 3 or v < 3 or u in chosen or v in chosen for u, v in es)
                       for size in range(3) for chosen in combinations(range(3, 9), size))
            counters['parallel_equality_exclusions'] += 1


def main():
    counters = Counter()
    # Cell pair 1: nontrivial serial length, while three external arms force
    # the two boundary vertices into one original 3-edge class.
    path3 = Graph(4, [(0, 2, 1), (2, 3, 1), (3, 1, 1)])
    path4 = Graph(5, [(0, 2, 1), (2, 3, 1), (3, 4, 1), (4, 1, 1)])
    # Pair 2: deliberately disconnected cells.  All components meet ports;
    # deleting a port can create components with no remaining boundary.
    disc2 = Graph(4, [(0, 2, 1), (1, 3, 1)])
    disc3 = Graph(5, [(0, 2, 1), (0, 4, 1), (1, 3, 1)])
    pairs = [(path3, path4), (disc2, disc3)]
    samples = []
    for old_cell, new_cell in pairs:
        for r in (3, 4, 6):
            old, new, ot, nt = matched_traces(old_cell, new_cell, r, counters)
            counters['cell_profile_pairs'] += 1
            if r == 6:
                samples.append((old, new, ot, nt))
    rng = random.Random(20261204)
    contexts = []
    # Nontrivial 6-threshold YES: A alone has six vertices with degree-five
    # terminals, whereas the added network raises their mutual cut threshold.
    contexts.append([(u, v, 2 if u >= 3 and v >= 3 else 1)
                     for u, v in combinations(range(6), 2)])
    contexts.append([(0, 3, 1), (1, 4, 1), (2, 5, 1), (3, 4, 1), (4, 5, 1)])
    for _ in range(14):
        contexts.append([(u, v, rng.choice((1, 1, 2, 3)))
                         for u, v in combinations(range(6), 2)
                         if rng.randrange(5) < 3])
    for old, new, ot, nt in samples:
        for edges in contexts:
            go, ro = attach_context(old, ot, edges)
            gn, rn = attach_context(new, nt, edges)
            for h, r in ((4, 4), (5, 5), (6, 6)):
                a = ordinary_directional(go, ro, h, r)
                b = ordinary_directional(gn, rn, h, r)
                assert a == b
                counters['directional_decisions'] += 1
                counters['directional_yes'] += int(a)
                counters['directional_no'] += int(not a)
    equality_cover_checks(counters)
    result = {'status': 'PASS', 'seed': 20261204, **dict(sorted(counters.items()))}
    print(json.dumps(result, sort_keys=True))


if __name__ == '__main__':
    main()
