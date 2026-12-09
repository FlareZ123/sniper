#!/usr/bin/env python3
"""Finite cross-checks for the analytic odd-port-cycle construction.

Python 3 standard library only. Run from any directory. The output is JSON.
This program does not compute a full indicated-domination game on the assembly.
"""
from collections import Counter, deque
from itertools import combinations, product
import json

PAIRS = list(combinations(range(4), 2))


def k_four_pole():
    edges = [(a, 4+j) for j, uv in enumerate(PAIRS) for a in uv]
    edges += [(10, 5), (10, 8), (11, 6), (11, 7)]
    return 12, edges, [4, 9, 10, 11]


def fragment(r):
    """Vertex 10 in each 13-vertex sheet is p_i; 11,12 are q_i,1,q_i,2."""
    assert r >= 2
    edges = []
    ports = []
    for i in range(r):
        b = 13*i
        edges += [(b+a, b+4+j) for j, uv in enumerate(PAIRS) for a in uv]
        edges += [(b+11, b+5), (b+11, b+8), (b+12, b+6), (b+12, b+7)]
        edges += [(b+10, b+9), (b+10, 13*((i+1) % r)+4)]
        ports += [b+10, b+11, b+12]
    return 13*r, edges, ports


def assembly(m):
    assert m >= 2
    n, fe, ports = fragment(3)
    edges = [(n*j+a, n*j+b) for j in range(2*m) for a, b in fe]
    for j in range(2*m):
        labels = range(5) if j % 2 == 0 else range(5, 9)
        edges += [(n*j+ports[t], n*((j+1) % (2*m))+ports[t]) for t in labels]
    return n*2*m, edges


def adjacency(n, edges):
    adj = [0]*n
    for a, b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        assert not (adj[a] >> b & 1), ('duplicate edge', a, b)
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    return adj


def components(adj):
    unseen = (1 << len(adj))-1
    while unseen:
        comp = 0
        fringe = unseen & -unseen
        while fringe:
            comp |= fringe
            unseen &= ~fringe
            reach = 0
            q = fringe
            while q:
                bit = q & -q
                q -= bit
                reach |= adj[bit.bit_length()-1]
            fringe = reach & unseen
        yield comp


def is_bridgeless(n, edges):
    adj = adjacency(n, edges)
    assert len(list(components(adj))) == 1
    for a, b in edges:
        adj[a] ^= 1 << b
        adj[b] ^= 1 << a
        if len(list(components(adj))) != 1:
            return False
        adj[a] ^= 1 << b
        adj[b] ^= 1 << a
    return True


def k_subset_check():
    n, edges, ports = k_four_pole()
    adj = adjacency(n, edges)
    portmask = sum(1 << p for p in ports)
    hist = Counter()
    for mask in range(1 << n):
        boundary = sum((adj[v] & ~mask).bit_count() for v in range(n) if mask >> v & 1)
        boundary += (mask & portmask).bit_count()
        if mask.bit_count() >= 2:
            assert boundary >= 4, ('K rooted cut failure', mask, boundary)
            hist[boundary] += 1
    assert is_bridgeless(n, edges)
    return {'vertices': n, 'edges': len(edges), 'ports': ports,
            'all_subsets_checked': 1 << n, 'subsets_of_size_at_least_two': sum(hist.values()),
            'minimum_rooted_boundary_for_size_at_least_two': min(hist),
            'rooted_boundary_distribution': dict(sorted(hist.items())), 'bridgeless': True}


def capped_fragment_check():
    n, edges, ports = fragment(3)
    assert is_bridgeless(n, edges)
    capedges = edges+[(p, n) for p in ports]
    adj = adjacency(n+1, capedges)
    counts, singleton_counts = {}, {}
    for k in range(1, 4):
        count, singletons = 0, 0
        for cut in combinations(range(len(capedges)), k):
            count += 1
            work = adj.copy()
            for e in cut:
                a, b = capedges[e]
                work[a] ^= 1 << b
                work[b] ^= 1 << a
            for comp in components(work):
                if not (comp >> n & 1):
                    assert comp.bit_count() == 1, ('F3 capped cut failure', cut, comp)
                    singletons += 1
        counts[k], singleton_counts[k] = count, singletons
    return {'fragment_vertices': n, 'fragment_edges': len(edges), 'ports': ports,
            'fragment_bridgeless': True, 'capped_vertices': n+1,
            'capped_edges': len(capedges), 'cuts_checked_by_size': counts,
            'nonghost_singleton_components_by_cut_size': singleton_counts,
            'all_nonghost_components_after_at_most_three_deletions_are_singletons': True}


def activation_words_check():
    rows = []
    for word in product((0, 1), repeat=3):
        falls = sum(word[i] == 1 and word[(i+1) % 3] == 0 for i in range(3))
        mandatory = 3-falls
        assert mandatory >= 2
        rows.append({'word': ''.join(map(str, word)), 'cross_ports_with_no_triangle_neighbor': falls,
                     'mandatory_cross_ports': mandatory, 'forced_local_selections': 18+mandatory})
    return rows


def assembly_structure_check():
    n, edges = assembly(2)
    adj = adjacency(n, edges)
    assert all(a.bit_count() == 3 for a in adj)
    assert len(list(components(adj))) == 1
    color = [-1]*n
    color[0] = 0
    queue = deque([0])
    while queue:
        u = queue.popleft()
        rem = adj[u]
        while rem:
            bit = rem & -rem
            rem -= bit
            v = bit.bit_length()-1
            if color[v] == -1:
                color[v] = color[u] ^ 1
                queue.append(v)
            else:
                assert color[v] != color[u]
    assert n == 156 and len(edges) == 234
    return {'m': 2, 'vertices': n, 'edges': len(edges), 'simple': True,
            'connected': True, 'cubic': True, 'bipartition_sizes': [color.count(0), color.count(1)],
            'proved_lower_bound_on_indicated_domination': 80,
            'proved_lower_bound_on_gap': 2,
            'global_cyclic_connectivity_method': 'analytic Lemma 3; not an exhaustive global cut computation'}


def main():
    result = {'K_four_pole': k_subset_check(), 'F3_capped_cut_check': capped_fragment_check(),
              'r3_activation_words': activation_words_check(), 'G2_structure': assembly_structure_check(),
              'status': 'finite cross-check of analytic candidate, not an independent review'}
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
