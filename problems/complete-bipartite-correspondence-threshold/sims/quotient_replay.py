#!/usr/bin/env python3
"""Exact standard-library replay of the four-color correspondence threshold.

Usage: python3 quotient_replay.py [13] [jobs]
Requires a C++17 compiler (assertions enabled); no optimizer, SAT solver,
third-party Python library, external data, or random seed is needed.
"""
from concurrent.futures import ThreadPoolExecutor
from itertools import permutations, product
from pathlib import Path
import re
import subprocess
import sys
import tempfile


def instance(s):
    p = list(permutations(range(s)))
    n = len(p)
    ind = {a: i for i, a in enumerate(p)}
    t = [[ind[tuple(a[x] for x in b)] for b in p] for a in p]
    inv = [r.index(0) for r in t]
    d = [c for c in p if all(x != c[x] for x in range(s))]
    b = [(i, j) for i, a in enumerate(p) for j, b in enumerate(p)
         if not any(all(c[x] != a[x] and c[x] != b[x] for x in range(s))
                    for c in d)]
    return p, n, t, inv, b


def prepare(root):
    p, n, t, inv, b = instance(4)
    N = n * n
    assert n == 24 and len(b) == 80
    U = set(range(N))
    def mul(a, h):
        return t[a // n][h // n] * n + t[a % n][h % n]
    def inverse(a):
        return inv[a // n] * n + inv[a % n]
    S = [set(mul(n * a + b, h) for a, b in b) for h in range(N)]
    assert len(set(map(frozenset, S))) == N
    assert all(len(s) == 80 for s in S)
    witness = [2, 36, 75, 92, 145, 189, 270, 281, 305, 394, 409, 539, 550, 565]
    assert set().union(*(S[h] for h in witness)) == U
    V = [i for i, a in enumerate(p)
         if all(a[a[j]] == j for j in range(4))
         and sum(a[j] == j for j in range(4)) in (0, 4)]
    assert len(V) == 4 and 0 in V
    assert all(t[a][b] in V for a in V for b in V)
    assert all(t[t[a][b]][inv[a]] in V for a in range(n) for b in V)
    cosets = []
    seen = set()
    for i in range(n):
        if i not in seen:
            h = sorted(t[i][v] for v in V)
            assert len(h) == 4 and not seen.intersection(h)
            cosets.append(h)
            seen.update(h)
    assert len(cosets) == 6 and len(seen) == n
    Q = [[a * n + b for a in A for b in B] for A, B in product(cosets, repeat=2)]
    qm = {a: i for i, q in enumerate(Q) for a in q}
    assert len(Q) == 36 and len(qm) == N
    pos = {a: j for q in Q for j, a in enumerate(q)}
    def mask(s):
        return sum(1 << pos[a] for a in s)
    parts = []
    for q in Q:
        row = []
        for g in Q:
            blocks = {frozenset(set(q) & S[j]) for j in g}
            if blocks == {frozenset()}:
                row.append((0, 0, 0, 0))
                continue
            assert len(blocks) == 4 and all(len(z) == 4 for z in blocks)
            assert set().union(*blocks) == set(q)
            row.append(tuple(sorted(map(mask, blocks))))
        assert sum(bool(z[0]) for z in row) == 20
        parts.append(row)
    assert all(sum(bool(parts[y][q][0]) for y in range(36)) == 20
               for q in range(36))
    # Exact automorphisms of the entire cover incidence structure.
    def conj(c, a):
        return t[t[c][a]][inv[c]]
    gens = [tuple(conj(c, a // n) * n + conj(c, a % n) for a in range(N))
            for c in range(n)]
    gens += [tuple((a % n) * n + a // n for a in range(N)),
             tuple(inv[a // n] * n + t[inv[a // n]][a % n] for a in range(N))]
    gens += [tuple(mul(a, q[0]) for a in range(N)) for q in Q]
    gs = []
    for g in gens:
        assert set(g) == U
        assert all({g[a] for a in S[i]} == S[g[i]] for i in range(N))
        h = tuple(qm[g[q[0]]] for q in Q)
        assert len(set(h)) == 36
        assert all({g[a] for a in q} == set(Q[h[i]]) for i, q in enumerate(Q))
        gs.append(h)
    G = [tuple(range(36))]
    seen = set(G)
    for g in G:
        for h in gs:
            x = tuple(h[i] for i in g)
            if x not in seen:
                seen.add(x)
                G.append(x)
    assert len(G) == 1296 and len({g[0] for g in G}) == 36
    # Transport cell y to cell 0. Check the precise partition masks,
    # not just the active incidence, so the local-test cache is justified.
    rel = []
    for y, q in enumerate(Q):
        h = inverse(q[0])
        assert {mul(a, h) for a in q} == set(Q[0])
        rr = [qm[mul(g[0], h)] for g in Q]
        assert len(set(rr)) == 36
        for i, g in enumerate(Q):
            assert {mul(a, h) for a in g} == set(Q[rr[i]])
            translated = tuple(sorted(sum(1 << pos[mul(a, h)]
                               for j, a in enumerate(q) if z >> j & 1)
                               for z in parts[y][i]))
            assert translated == parts[0][rr[i]]
        rel.append(rr)
    # The normal subgroup acts on every class simply transitively on the
    # right; this verifies the anchor used in the offset search.
    assert Q[0] == [a * n + b for a, b in product(V, repeat=2)]
    assert all({mul(a, h) for h in Q[0]} == set(q) for q in Q for a in q)
    assert all({mul(a, h) for a in q} == set(q) for q in Q for h in Q[0])
    with (root / 'cover4sets.txt').open('w') as f:
        for s in S:
            print(*sorted(s), file=f)
    with (root / 'cell_q.txt').open('w') as f:
        for q in Q:
            print(*q, file=f)
    with (root / 'cell_parts.txt').open('w') as f:
        for row in parts:
            for z in row:
                print(*z, file=f)
    with (root / 'profile-group.txt').open('w') as f:
        print(len(G), file=f)
        for g in G:
            print(*g, file=f)
        for r in rel:
            print(*r, file=f)
    print('PASS: 14-cover, 36 cells, exact quotient group and partition transport', flush=True)


def main():
    target = int(sys.argv[1]) if len(sys.argv) > 1 else 13
    jobs = int(sys.argv[2]) if len(sys.argv) > 2 else 2
    assert 8 <= target <= 13 and 1 <= jobs <= 16
    src = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as d:
        root = Path(d)
        prepare(root)
        for name in ('quotient_profiles', 'quotient_offsets'):
            subprocess.run(['g++', '-O3', '-std=c++17', str(src / (name+'.cpp')),
                            '-o', str(root / name)], check=True)
        # Partition by the number of occupied quotient cells. Each exact
        # support range is enumerated once, and the ranges cover 1..target.
        cuts = [(1, min(7, target)), *[(j, j) for j in range(8, target+1)]]
        assert [j for a, b in cuts for j in range(a, b+1)] == list(range(1, target+1))
        def run(ab):
            a, b = ab
            fn = root / f'profiles-{a}-{b}.txt'
            with fn.open('w') as f:
                x = subprocess.run([str(root/'quotient_profiles'), str(target), str(a), str(b)],
                                   cwd=root, stdout=f, stderr=subprocess.PIPE, text=True, check=True)
            m = re.search(r'DONE leaves (\d+) passed (\d+) nodes (\d+)\s*$', x.stderr)
            assert m, x.stderr
            leaves, num, pnodes = map(int, m.groups())
            profiles = []
            for line in fn.read_text().splitlines():
                q = [tuple(map(int, s.split(':'))) for s in line.split()]
                assert a <= len(q) <= b and sum(c for i, c in q) == target
                assert len({i for i, c in q}) == len(q)
                assert all(0 <= i < 36 and 1 <= c <= target for i, c in q)
                profiles.append(tuple(sorted(q)))
            assert len(profiles) == len(set(profiles)) == num
            y = subprocess.run([str(root/'quotient_offsets'), str(fn)], cwd=root,
                               stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, check=True)
            assert 'FOUND' not in y.stdout and 'TIMEOUT' not in y.stdout, y.stdout
            m = re.search(r'DONE passed (\d+) failed (\d+) nodes (\d+)\s*$', y.stdout)
            assert m and int(m[1]) == num and int(m[2]) == 0, y.stdout
            onodes = int(m[3])
            print(f'PASS support {a}..{b}: leaves {leaves}, profiles {num}, '
                  f'profile nodes {pnodes}, offset nodes {onodes}', flush=True)
            return leaves, num, pnodes, onodes
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            results = list(pool.map(run, cuts))
        print('TOTAL leaves profiles profile_nodes offset_nodes:',
              *map(sum, zip(*results)), flush=True)
        print('PASS: no cover of size', target, flush=True)


if __name__ == '__main__':
    main()
