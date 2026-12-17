#!/usr/bin/env python3
"""Direct rooted true-twin/leaf/false-twin strip permutations.

Algorithms use fixed vertex labels (integer bit sets), not graph enumeration.
The unprotected single-root, corrected false-twin map is on rooted *unlabeled*
classes: the exceptional star center is selected arbitrarily.
"""
from __future__ import annotations
import argparse
from collections import Counter
from itertools import permutations
import json
import random

T, L, F = range(3)
ID = (T, L, F)
TL = (L, T, F)
TF = (F, L, T)
PERMS = list(permutations(range(3)))


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def full(rows):
    return (1 << len(rows)) - 1


def eligible(rows, live, protected, root):
    """Return exact vertex sets, not just sizes. True/false twins use ALL
    graph adjacencies, irrespective of optional colors on vertices."""
    rb = 1 << root
    rn = rows[root] & live
    out = [0, 0, 0]
    for v in bits(live & ~protected):
        vb = 1 << v
        vn = rows[v] & live
        if (vn | vb) == (rn | rb):
            out[T] |= vb
        if vn == rb:
            out[L] |= vb
        if vn == rn:
            out[F] |= vb
    return tuple(out)


def connected(rows, live):
    if not live:
        return False
    seen = live & -live
    old = 0
    while old != seen:
        old = seen
        for v in bits(seen):
            seen |= rows[v] & live
    return seen == live


def valid(rows, live):
    for i in bits(live):
        assert not (rows[i] >> i & 1)
        for j in bits(live):
            assert (rows[i] >> j & 1) == (rows[j] >> i & 1)
    assert connected(rows, live)


def strip(rows, protected, root, types=(T, L, F), live=None):
    """Delete complete eligible sets; record outer-to-inner sequence.
    K1/K2 are terminal for the unprotected one-root special case."""
    live = full(rows) if live is None else live
    stack = []
    while live.bit_count() >= 3:
        sets = eligible(rows, live, protected, root)
        choices = [(k, sets[k]) for k in types if sets[k]]
        assert len(choices) <= 1, (rows, live, protected, root, choices)
        if not choices:
            break
        kind, block = choices[0]
        if stack:
            assert stack[-1][0] != kind
        stack.append((kind, block))
        live ^= block
    assert live & protected == protected
    return live, stack


def add(rows, live, root, block, kind):
    """Add a disjoint block with the prescribed relation to root."""
    assert block and not (live & block) and live >> root & 1
    rb = 1 << root
    rn = rows[root] & live
    if kind == T:
        nbr = rn | rb
    elif kind == L:
        nbr = rb
    else:
        assert kind == F and rn, 'false copies at an isolated root disconnect'
        nbr = rn
    for v in bits(live):
        rows[v] &= ~block
        if nbr >> v & 1:
            rows[v] |= block
    for v in bits(block):
        rows[v] = nbr | ((block ^ (1 << v)) if kind == T else 0)
    return live | block


def protected_permute(rows, protected, root, perm=TL, types=(T, L)):
    """Literal labeled action. For three types require >=2 protected vertices."""
    assert protected >> root & 1
    assert sorted(perm[k] for k in types) == sorted(types)
    if F in types:
        assert protected.bit_count() >= 2
    if len(rows) <= 2:
        return rows
    live, stack = strip(rows, protected, root, types)
    out = list(rows)
    for kind, block in reversed(stack):
        live = add(out, live, root, block, perm[kind])
    assert live == full(rows)
    return tuple(out)


def root_only_neighborhood_complement(rows, protected, root):
    """Independent O(n^2) implementation of the two-type strip flip.
    The stripped set is obtained using degrees inside the root neighborhood;
    complement exactly the pairs incident to it in that neighborhood."""
    if len(rows) <= 2:
        return rows
    rn = rows[root]
    rest = rn
    outside = full(rows) & ~(rn | (1 << root))
    candidates = sum(1 << v for v in bits(rn & ~protected)
                     if not rows[v] & outside)
    degree = {v: (rows[v] & rn).bit_count() for v in bits(rn)}
    removed = 0
    while candidates:
        m = rest.bit_count()
        zero = sum(1 << v for v in bits(candidates) if degree[v] == 0)
        top = sum(1 << v for v in bits(candidates) if degree[v] == m - 1)
        assert not (zero and top)
        block = zero | top
        if not block:
            break
        removed |= block
        rest ^= block
        candidates &= ~block
        for v in bits(rest):
            degree[v] -= (rows[v] & block).bit_count()
    out = list(rows)
    for v in bits(rn):
        mask = rn ^ (1 << v) if removed >> v & 1 else removed
        out[v] ^= mask
    return tuple(out)


def separated(rows, protected, i, j, triple=False):
    ri = rows[i] & protected
    rj = rows[j] & protected
    if ri | (1 << i) == rj | (1 << j):
        return False
    if triple:
        if ri == rj:
            return False
        if ri >> j & 1 and (ri.bit_count() < 2 or rj.bit_count() < 2):
            return False
    return True


def simultaneous(rows, protected, choices, types):
    """Strip all chosen roots, then rebuild in reverse order with permutations."""
    live = full(rows)
    stacks = []
    for root, perm in choices:
        live, stack = strip(rows, protected, root, types, live)
        stacks.append((root, perm, stack))
    out = list(rows)
    for root, perm, stack in reversed(stacks):
        for kind, block in reversed(stack):
            live = add(out, live, root, block, perm[kind])
    assert live == full(rows)
    return tuple(out)


def rooted_encoding(rows, root):
    """Normalize the exceptional innermost block, ignoring its arbitrary
    star center. Ordinary core and vertex-block identities remain exact."""
    if len(rows) <= 2:
        return full(rows), [], False
    live, stack = strip(rows, 1 << root, root)
    if live.bit_count() >= 3:
        return live, stack, False
    assert stack
    kind, block = stack[-1]
    if live.bit_count() == 1:
        assert kind in (T, L) and block.bit_count() >= 2
    else:
        assert kind == F
        block |= live ^ (1 << root)
        assert block.bit_count() >= 2
    return 1 << root, stack[:-1] + [(kind, block)], True


def rooted_signature(rows, root):
    live, stack, exceptional = rooted_encoding(rows, root)
    return live, tuple((v, rows[v] & live) for v in bits(live)), tuple(stack), exceptional


def rooted_permute(rows, root, perm):
    """Three-type action on uncolored rooted isomorphism classes.
    A star-leaf's inner block includes its center, giving the correction +1."""
    if len(rows) <= 2:
        return rows
    live, stack, exceptional = rooted_encoding(rows, root)
    out = list(rows)
    if exceptional:
        kind, block = stack[-1]
        kind = perm[kind]
        if kind == F:
            center_bit = block & -block
            live = add(out, live, root, center_bit, L)
            live = add(out, live, root, block ^ center_bit, F)
        else:
            live = add(out, live, root, block, kind)
        stack = stack[:-1]
    for kind, block in reversed(stack):
        live = add(out, live, root, block, perm[kind])
    assert live == full(rows)
    return tuple(out)


def corrected_stats(rows, root):
    vals = [m.bit_count() for m in eligible(rows, full(rows), 1 << root, root)]
    n = len(rows)
    if n == 2 or (n >= 3 and vals[F] == n - 2):
        vals[F] += 1
    return tuple(vals)


def compose(p, q):
    """p after q."""
    return tuple(p[q[k]] for k in range(3))


def check_protected(rows, protected, roots, triple, counts, exhaustive_pairs=True):
    n = len(rows)
    live = full(rows)
    types = (T, L, F) if triple else (T, L)
    perms = (TL, TF) if triple else (TL,)
    before = {i: eligible(rows, live, protected, i) for i in roots}
    images = {}
    for i in roots:
        for p in perms:
            out = protected_permute(rows, protected, i, p, types)
            images[i, p] = out
            assert connected(out, live)
            assert all((rows[v] & protected) == (out[v] & protected) for v in bits(protected))
            after = eligible(out, live, protected, i)
            for k in types:
                assert after[p[k]] == before[i][k]
            assert protected_permute(out, protected, i, p, types) == rows
            if not triple:
                assert out == root_only_neighborhood_complement(rows, protected, i)
            counts['protected_triple_swaps' if triple else 'protected_pair_swaps'] += 1
            for j in roots:
                if j == i or not separated(rows, protected, i, j, triple):
                    continue
                obs = eligible(out, live, protected, j)
                for k in types:
                    assert obs[k] == before[j][k]
                counts['other_anchor_set_preservations'] += 1
        if triple:
            out = protected_permute(images[i, TL], protected, i, TF, types)
            assert out == protected_permute(rows, protected, i, compose(TF, TL), types)
            cyc = compose(TF, TL)
            assert protected_permute(protected_permute(out, protected, i, cyc, types),
                                     protected, i, cyc, types) == rows
            counts['s3_relations'] += 1
    for pos, i in enumerate(roots):
        for j in roots[pos+1:]:
            if not separated(rows, protected, i, j, triple):
                continue
            for p in perms:
                for q in perms:
                    a = protected_permute(images[i, p], protected, j, q, types)
                    b = protected_permute(images[j, q], protected, i, p, types)
                    assert a == b
                    if exhaustive_pairs:
                        c = simultaneous(rows, protected, [(i, p), (j, q)], types)
                        d = simultaneous(rows, protected, [(j, q), (i, p)], types)
                        assert a == c == d
                    counts['cross_anchor_commutations'] += 1


def graph_rows(G):
    return tuple(sum(1 << u for u in G[v]) for v in range(len(G)))


def random_rows(n, rng):
    out = [0] * n
    def edge(i, j):
        out[i] |= 1 << j
        out[j] |= 1 << i
    for i in range(1, n):
        edge(i, rng.randrange(i))
    p = rng.random()
    for i in range(n):
        for j in range(i):
            if rng.random() < p:
                edge(i, j)
    return tuple(out)


def relabel(rows, perm):
    out = [0] * len(rows)
    for i, j in enumerate(perm):
        out[j] = sum(1 << perm[v] for v in bits(rows[i]))
    return tuple(out)


def check_rooted(rows, root, counts, all_compositions=False):
    sig = rooted_signature(rows, root)
    stats = corrected_stats(rows, root)
    for p in PERMS:
        out = rooted_permute(rows, root, p)
        valid(out, full(out))
        after = corrected_stats(out, root)
        assert all(after[p[k]] == stats[k] for k in range(3)), (rows, root, p, stats, after)
        inv = tuple(p.index(k) for k in range(3))
        assert rooted_signature(rooted_permute(out, root, inv), root) == sig
        counts['rooted_permutations'] += 1
        if all_compositions:
            for q in PERMS:
                lhs = rooted_signature(rooted_permute(out, root, q), root)
                rhs = rooted_signature(rooted_permute(rows, root, compose(q, p)), root)
                assert lhs == rhs
                counts['rooted_group_compositions'] += 1


def run(atlas_order=6, rooted_order=7, random_cases=200):
    import networkx as nx
    counts = Counter()
    rooted_distributions = {}
    raw_distributions = {}
    for G in nx.graph_atlas_g():
        n = len(G)
        if not n or n > max(atlas_order, rooted_order) or not nx.is_connected(G):
            continue
        rows = graph_rows(G)
        live = full(rows)
        if n <= atlas_order:
            counts['atlas_protected_graphs'] += 1
            for P in range(1, live+1):
                roots = list(bits(P))
                check_protected(rows, P, roots, False, counts)
                if len(roots) >= 2:
                    check_protected(rows, P, roots, True, counts)
                counts['protected_sets'] += 1
        if n <= rooted_order:
            # Count actual rooted isomorphism classes within each unrooted atlas class.
            seen = []
            for root in range(n):
                H = G.copy()
                nx.set_node_attributes(H, False, 'root')
                H.nodes[root]['root'] = True
                if any(nx.is_isomorphic(H, K, node_match=lambda x,y:x['root']==y['root']) for K in seen):
                    continue
                seen.append(H)
                check_rooted(rows, root, counts, all_compositions=n <= 5)
                raw = tuple(m.bit_count() for m in eligible(rows, live, 1 << root, root))
                raw_distributions.setdefault(n, Counter())[raw] += 1
                rooted_distributions.setdefault(n, Counter())[corrected_stats(rows, root)] += 1
                counts['rooted_classes'] += 1
    diffs = {}
    for n, hist in sorted(rooted_distributions.items()):
        for tup, multiplicity in hist.items():
            assert all(hist[tuple(tup[p.index(k)] for k in range(3))] == multiplicity for p in PERMS)
        if n >= 3:
            raw = raw_distributions[n]
            ts = Counter(); fs = Counter()
            for v, m in raw.items():
                ts[v[T]] += m; fs[v[F]] += m
            difference = {k: ts[k]-fs[k] for k in ts.keys() | fs.keys() if ts[k]!=fs[k]}
            assert difference == {n-2: -1, n-1: 1}
            diffs[n] = difference
    rng = random.Random(45020261215)
    for _ in range(random_cases):
        n = rng.randrange(3, 32)
        rows = random_rows(n, rng)
        protected = sum(1 << i for i in rng.sample(range(n), rng.randrange(1,n+1)))
        roots = list(bits(protected))
        # Bounded sample of roots, while checking arbitrary protected witnesses.
        roots = rng.sample(roots, min(5,len(roots)))
        check_protected(rows, protected, roots, False, counts)
        if protected.bit_count() >= 2:
            check_protected(rows, protected, roots, True, counts)
        root = roots[0]
        check_rooted(rows, root, counts, all_compositions=True)
        perm = list(range(n)); rng.shuffle(perm)
        P2 = sum(1 << perm[i] for i in bits(protected))
        for p, types in [(TL,(T,L))] + ([(TF,(T,L,F))] if protected.bit_count()>=2 else []):
            a = relabel(protected_permute(rows, protected, root, p, types), perm)
            b = protected_permute(relabel(rows,perm), P2, perm[root], p, types)
            assert a == b
            counts['literal_relabelings'] += 1
    # Worst-case alternating singleton blocks outside a 2-vertex inner block.
    for n in range(3,41):
        root = 0
        for types in [(T,L), (T,L,F)]:
            for phase in range(len(types)):
                rows = [0]*n
                live = add(rows, 1, 0, 6, T if phase % 2 == 0 else L)
                last = T if phase % 2 == 0 else L
                for v in range(3,n):
                    choices = [k for k in types if k!=last]
                    kind = choices[(v+phase)%len(choices)]
                    live = add(rows,live,0,1<<v,kind)
                    last = kind
                rows = tuple(rows)
                check_rooted(rows,0,counts,all_compositions=True)
                counts['long_strip_fixtures'] += 1
    # Separation is necessary in general: K3 with two protected adjacent roots.
    rows = (6,5,3); P = 3
    assert eligible(rows,7,P,0)[T] == eligible(rows,7,P,1)[T] == 4
    assert not separated(rows,P,0,1)
    # False clones of a protected leaf can simultaneously be leaves of its active parent.
    rows = (2,5,2); P = 3
    assert eligible(rows,7,P,0)[F] == eligible(rows,7,P,1)[L] == 4
    assert not separated(rows,P,0,1,True)
    print(json.dumps({'counts':dict(sorted(counts.items())),
                      'rooted_true_minus_false_exact_counts':diffs,
                      'rooted_classes_by_order':{n:sum(h.values()) for n,h in sorted(rooted_distributions.items())},
                      'networkx':nx.__version__, 'seed':45020261215}, indent=2, sort_keys=True))


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--atlas-order',type=int,default=6)
    ap.add_argument('--rooted-order',type=int,default=7)
    ap.add_argument('--random',type=int,default=200)
    a = ap.parse_args()
    run(a.atlas_order,a.rooted_order,a.random)
