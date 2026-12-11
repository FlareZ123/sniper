#!/usr/bin/env python3
"""Exact finite exclusions for exclusive 2K2; Python 3.10+, networkx.
Usage: python matching_finite_certificate9.py [case-list.txt]
No solver or floating point calculation is needed. Isomorphism proposals
are independently checked as literal permutations before discarding a type.
"""
import collections
import itertools
import sys
import networkx as nx


def representatives(n, upto):
    edges = list(itertools.combinations(range(n), 2))
    layers = [[()]]
    for b in range(1, upto + 1):
        groups = collections.defaultdict(list)
        seen = set()
        for S in layers[-1]:
            for e in edges:
                if e in S:
                    continue
                T = tuple(sorted(S + (e,)))
                if T in seen:
                    continue
                seen.add(T)
                G = nx.Graph()
                G.add_nodes_from(range(n))
                G.add_edges_from(T)
                key = nx.weisfeiler_lehman_graph_hash(G)
                redundant = False
                for U, F in groups[key]:
                    mp = next(nx.algorithms.isomorphism.GraphMatcher(G, F).isomorphisms_iter(), None)
                    if mp is None:
                        continue
                    assert set(mp) == set(range(n)) == set(mp.values())
                    assert tuple(sorted(tuple(sorted((mp[x], mp[y]))) for x, y in T)) == U
                    redundant = True
                    break
                if not redundant:
                    groups[key].append((T, G))
        layers.append([T for grp in groups.values() for T, _ in grp])
    return layers


def search(n, missing, closed):
    E = [sum(1 << v for v in x) for x in itertools.combinations(range(n), 2)]
    missing = {sum(1 << v for v in x) for x in missing}
    H = [e for e in E if e not in missing]
    A = H if closed else E
    m = len(H)
    poss = [[f for f in A if not (e & f)] for e in H]
    ds = [(1 << len(x)) - 1 for x in poss]
    neigh = [[] for _ in H]
    for i, e in enumerate(H):
        for j, g in enumerate(H):
            if i >= j or e & g:
                continue
            hi = sum(1 << a for a, f in enumerate(poss[i]) if f & g)
            hj = sum(1 << b for b, f in enumerate(poss[j]) if f & e)
            neigh[i].append((j, hi, hj))
            neigh[j].append((i, hj, hi))
    nodes = 0

    def go(ds):
        nonlocal nodes
        nodes += 1
        Q = list(range(m))
        queued = [True] * m
        while Q:
            i = Q.pop()
            queued[i] = False
            if not ds[i]:
                return None
            for j, hi, hj in neigh[i]:
                if ds[i] & hi:
                    continue
                nd = ds[j] & hj
                if nd == ds[j]:
                    continue
                if nd == 0:
                    return None
                ds[j] = nd
                if not queued[j]:
                    Q.append(j)
                    queued[j] = True
        best = min((i for i, d in enumerate(ds) if d.bit_count() > 1),
                   key=lambda i: (ds[i].bit_count(), -len(neigh[i])), default=-1)
        if best == -1:
            return [poss[i][d.bit_length() - 1] for i, d in enumerate(ds)]
        rem = ds[best]
        while rem:
            b = rem & -rem
            rem -= b
            nd = ds.copy()
            nd[best] = b
            x = go(nd)
            if x is not None:
                return x
        return None

    return go(ds), nodes


def check_witness(n, missing, images, closed):
    E = [sum(1 << v for v in x) for x in itertools.combinations(range(n), 2)]
    H = [e for i, e in enumerate(E) if i not in missing]
    assert len(images) == len(H)
    for e, f in zip(H, images):
        assert f in (H if closed else E) and not e & f
    for i, e in enumerate(H):
        for j, g in enumerate(H):
            assert e & g or images[i] & g or images[j] & e


# The order is lexicographic on source pairs (0,1),(0,2),... .
K8_IMAGES = [12,10,6,6,6,6,18,24,48,40,68,132,40,144,136,65,130,24,96,65,129,33,65,129,33,5,5,3]
K9_MISSING = [0,1,8]  # 01, 02, 12
K9_IMAGES = [6,288,192,144,272,96,5,288,192,144,272,96,3,288,192,144,272,96,288,192,144,272,96,9,9,264,40,136,72,72,24,24,24]


def main():
    check_witness(8, [], K8_IMAGES, True)
    check_witness(9, K9_MISSING, K9_IMAGES, False)
    print('WITNESSES OK', flush=True)
    L9 = representatives(9, 5)
    L10 = representatives(10, 9)
    print('TYPE COUNTS', 9, [len(L) for L in L9], flush=True)
    print('TYPE COUNTS', 10, [len(L) for L in L10], flush=True)
    cases = []
    for n, b, closed, L in [(9, 2, False, L9[2]), (9, 3, True, L9[3]),
                            (9, 4, True, L9[4]), (9, 5, True, L9[5]),
                            (10, 9, False, L10[9])]:
        if n == 10:
            L = [S for S in L if max(collections.Counter(v for e in S for v in e).values(), default=0) <= 6]
        E = list(itertools.combinations(range(n), 2))
        nodes = 0
        for S in L:
            sol, k = search(n, S, closed)
            assert sol is None, (n, b, closed, S, sol)
            nodes += k
            cases.append(' '.join(map(str, [n, int(closed)] + [E.index(e) for e in S])))
        print('UNSAT', n, b, closed, 'types', len(L), 'nodes', nodes, flush=True)
    if len(sys.argv) > 1:
        with open(sys.argv[1], 'w', encoding='ascii') as f:
            f.write('\n'.join(cases) + '\n')
    print('ALL EXCLUSIONS VERIFIED', len(cases), flush=True)


if __name__ == '__main__':
    main()
