#!/usr/bin/env python3
"""Exact replay of the finite obligations in the charged-component proof.
Requires Python 3, NetworkX and a C++17 compiler. A failed fixed-set certificate
is NOT a losing game: retain every such case in the boundary-profile census.
"""
import collections
import itertools
import pathlib
import subprocess
import tempfile
import networkx as nx


def graph(n, edges):
    g = nx.Graph()
    g.add_nodes_from(range(n))
    g.add_edges_from(edges)
    return g


def encode(g):
    return sum(1 << i for i, (u, v) in enumerate(itertools.combinations(range(len(g)), 2)) if g.has_edge(u, v))


def decode(n, bits):
    return graph(n, [(u, v) for i, (u, v) in enumerate(itertools.combinations(range(n), 2)) if bits >> i & 1])


def unique(g, seen):
    if any(nx.is_isomorphic(g, h) for h in seen):
        return False
    seen.append(g)
    return True


def theta(k):
    path = [0] + list(range(4, 4 + 2*k - 1)) + [1]
    return graph(2*k + 3, [(0, 2), (2, 1), (0, 3), (3, 1)] + list(zip(path, path[1:])))


def families():
    c4 = graph(4, [(i, (i+1) % 4) for i in range(4)])
    u6 = [graph(6, [(i, (i+1) % 6) for i in range(6)])]
    for ed in [[(0, 4), (4, 5)], [(0, 4), (1, 5)], [(0, 4), (2, 5)]]:
        g = c4.copy()
        g.add_nodes_from(range(6))
        g.add_edges_from(ed)
        u6.append(g)
    by = {5: [theta(1)], 6: [], 7: [theta(2)], 8: []}
    for h in range(5, 8):
        for g in by[h]:
            for v in g:
                if g.degree(v) < 3:
                    G = g.copy()
                    G.add_edge(v, h)
                    unique(G, by[h+1])
    return [('TREE4', 6, [nx.path_graph(4), nx.star_graph(3)], False),
            ('C4', 7, [c4], True), ('U6', 10, u6, True),
            ('T8', 14, by[8], True)]


def extension(g, nei):
    G = g.copy()
    h = len(g)
    G.add_node(h)
    G.add_edges_from((v, h) for v in nei)
    return G


def all_cases(fs):
    seen = collections.defaultdict(list)
    rows = []
    for name, base, gs, tri_only in fs:
        for g in gs:
            eligible = [v for v in g if g.degree(v) <= 2]
            for k in (1, 2, 3):
                for nei in itertools.combinations(eligible, k):
                    G = extension(g, nei)
                    if tri_only and not any(nx.triangles(G).values()):
                        continue
                    if unique(G, seen[name, k]):
                        rows.append((name, len(g), k, base+k, len(G), encode(G)))
    assert collections.Counter(r[0] for r in rows) == {'TREE4': 9, 'C4': 2, 'U6': 10, 'T8': 14}
    return rows


def run(exe, rows):
    data = ''.join(' '.join(map(str, r))+'\n' for r in rows)
    out = subprocess.run([exe], input=data, text=True, capture_output=True, check=True).stdout
    result = [r.split() for r in out.splitlines()]
    assert len(result) == len(rows)
    for r, s in zip(rows, result):
        assert list(map(str, r)) == s[:6]
        print(' '.join(s))
    return result


def profiles(C, failed):
    h = len(C)
    cap = [3-C.degree(v) for v in range(h)]
    sets = []
    for k in (1, 2, 3):
        for nei in itertools.combinations([v for v in C if cap[v]], k):
            if any(nx.is_isomorphic(extension(C, nei), F) for F in failed.get(k, [])):
                sets.append(nei)
    # Nondecreasing indices enumerate every multiset, including repeated neighborhoods.
    def rec(i, left, chosen):
        if not any(left):
            yield tuple(chosen)
            return
        for j in range(i, len(sets)):
            nei = sets[j]
            if any(left[v] == 0 for v in nei):
                continue
            nxt = list(left)
            for v in nei:
                nxt[v] -= 1
            yield from rec(j, nxt, chosen+[nei])
    yield from rec(0, cap, [])


def main():
    fs = families()
    with tempfile.TemporaryDirectory() as td:
        exe = str(pathlib.Path(td)/'checker')
        subprocess.run(['c++', '-O2', '-std=c++17', str(pathlib.Path(__file__).with_name('charged_component_check.cpp')), '-o', exe], check=True)
        ans = run(exe, all_cases(fs))
        failed = collections.defaultdict(list)
        for r in ans:
            if r[7] == '0':
                failed[r[0], int(r[2])].append(decode(int(r[4]), int(r[5])))
        assert sum(map(len, failed.values())) == 8
        assert not any(k == 1 for _, k in failed)
        assert not any(name == 'C4' for name, _ in failed)
        rows = []
        seen = collections.defaultdict(list)
        for fam, base, gs, _ in fs:
            if fam == 'C4':
                continue
            for C in gs:
                for ns in profiles(C, {k: failed[fam, k] for k in (1, 2, 3)}):
                    G = C.copy()
                    h = len(C)
                    for i, nei in enumerate(ns):
                        G.add_edges_from((v, h+i) for v in nei)
                    if unique(G, seen[fam, len(ns)]):
                        rows.append((fam+'PROFILE', h, len(ns), base+len(ns)+sum(map(len, ns))-1, len(G), encode(G)))
                        print('PROFILE', fam, encode(C), ns, encode(G))
        assert rows == [('TREE4PROFILE', 4, 3, 14, 7, 215385)]
        assert all(r[7] == '1' for r in run(exe, rows))
        print('PASS: 35 extension cases, 27 certificates, 8 retained failures, 1 saturated profile certified.')


if __name__ == '__main__':
    main()
