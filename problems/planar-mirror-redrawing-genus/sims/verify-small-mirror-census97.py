#!/usr/bin/env python3
"""Independent stdlib verifier for small-mirror-census97.cpp JSON-lines output.
Checks exhaustive triangulation generation up to n=9 by abstract-graph
isomorphism, and every positive path / negative relaxed-closure certificate.
"""
import collections
import functools
import itertools
import json
import math
import sys

def normalized(seq):
    seq = tuple(seq)
    i = seq.index(min(seq))
    return seq[i:] + seq[:i]

def face_walks(rot):
    succ = {(u, v): (v, rot[v][rot[v].index(u)-1])
            for u, ns in enumerate(rot) for v in ns}
    seen = set()
    fs = []
    for start in succ:
        if start in seen:
            continue
        p = start
        walk = []
        while p not in seen:
            seen.add(p)
            walk.append(p)
            p = succ[p]
        assert p == start
        fs.append(walk)
    return fs

def validate_tri(rot):
    n = len(rot)
    for u, ns in enumerate(rot):
        assert len(ns) == len(set(ns)) >= 3
        assert all(0 <= v < n and v != u and u in rot[v] for v in ns)
    seen = {0}
    for _ in range(n):
        seen |= {v for u in seen for v in rot[u]}
    assert len(seen) == n
    fs = face_walks(rot)
    assert len(fs) == 2*n-4 and all(len(f) == 3 for f in fs)
    assert sum(map(len, rot)) == 6*n-12

def dual(rot):
    fs = face_walks(rot)
    f_id = {p: i for i, f in enumerate(fs) for p in f}
    return [[f_id[v, u] for u, v in f] for f in fs]

def abstract(rot):
    return tuple(frozenset(ns) for ns in rot)

def vsig(g, u):
    return len(g[u]), tuple(sorted(len(g[v]) for v in g[u]))

def signature(g):
    return tuple(sorted(vsig(g, u) for u in range(len(g))))

def isomorphic(g, h):
    if len(g) != len(h) or signature(g) != signature(h):
        return False
    n = len(g)
    candidates = [[v for v in range(n) if vsig(g, u) == vsig(h, v)]
                  for u in range(n)]
    order = sorted(range(n), key=lambda u: (len(candidates[u]), -len(g[u])))
    partial = {}
    used = set()
    def rec(k):
        if k == n:
            return True
        u = order[k]
        for v in candidates[u]:
            if v in used or any((w in g[u]) != (z in h[v])
                                for w, z in partial.items()):
                continue
            partial[u] = v
            used.add(v)
            if rec(k+1):
                return True
            used.remove(v)
            del partial[u]
        return False
    return rec(0)

def split_abstract(rot, u, i, j):
    n = len(rot)
    a, b = rot[u][i], rot[u][j]
    g = [set(ns) for ns in rot] + [set()]
    moved = rot[u][j+1:] + rot[u][:i]
    for v in moved:
        g[u].remove(v)
        g[v].remove(u)
        g[n].add(v)
        g[v].add(n)
    for v in (u, a, b):
        g[n].add(v)
        g[v].add(n)
    return tuple(frozenset(ns) for ns in g)

def verify_coverage(levels):
    assert sorted(levels) == list(range(4, max(levels)+1))
    assert len(levels[4]) == 1
    for n, rows in sorted(levels.items()):
        groups = collections.defaultdict(list)
        for j, r in enumerate(rows):
            rot = r['primal']
            assert len(rot) == n and r['index'] == j
            validate_tri(rot)
            g = abstract(rot)
            k = signature(g)
            assert not any(isomorphic(g, h) for _, h in groups[k])
            groups[k].append((j, g))
        if n == 4:
            continue
        covered = set()
        for r in levels[n-1]:
            rot = r['primal']
            for u, ns in enumerate(rot):
                for i, j in itertools.combinations(range(len(ns)), 2):
                    g = split_abstract(rot, u, i, j)
                    hit = [k for k, h in groups[signature(g)] if isomorphic(g, h)]
                    assert len(hit) == 1
                    covered.add(hit[0])
        assert covered == set(range(len(rows)))

class Check:
    def __init__(self, rot):
        self.rot = [tuple(ns) for ns in rot]
        self.n = len(rot)
        self.D = sum(map(len, rot))
        self.F = 2-self.n+self.D//2
        self.darts = [(u, v) for u, ns in enumerate(rot) for v in ns]
        self.ids = {p: i for i, p in enumerate(self.darts)}
        self.edges = [(u, v) for u, v in self.darts if u < v]
        self.perms = [[(ns[0],)+p for p in itertools.permutations(ns[1:])]
                      for ns in self.rot]
        self.ranks = [{p: i for i, p in enumerate(ps)} for ps in self.perms]
        self.rad = list(map(len, self.perms))
        self.w = list(itertools.accumulate([1]+self.rad[:-1], lambda a, b: a*b))
        self.size = math.prod(self.rad)
        self.mirror = sum((r-1)*w for r, w in zip(self.rad, self.w))
        self.turns = [[{u: self.ids[v, p[i-1]] for i, u in enumerate(p)}
                       for p in ps] for v, ps in enumerate(self.perms)]
        self.face_count = functools.lru_cache(maxsize=None)(self._face_count)
        self.variants = []
        for v, ps in enumerate(self.perms):
            table = {}
            for i, p in enumerate(ps):
                for u in p:
                    rest = tuple(x for x in p if x != u)
                    q = []
                    for j in range(len(rest)):
                        new = rest[:j]+(u,)+rest[j:]
                        k = new.index(self.rot[v][0])
                        new = new[k:]+new[:k]
                        q.append(self.ranks[v][new]-i)
                    assert len(set(q)) == len(rest)
                    table[i, u] = q
            self.variants.append(table)

    def decode(self, m):
        assert 0 <= m < self.size
        return [(m//w) % r for w, r in zip(self.w, self.rad)]

    def rotation(self, m):
        return [self.perms[v][i] for v, i in enumerate(self.decode(m))]

    def _face_count(self, m):
        local = [self.turns[v][i] for v, i in enumerate(self.decode(m))]
        nxt = [local[v][u] for u, v in self.darts]
        seen = [False]*self.D
        f = 0
        for d in range(self.D):
            if seen[d]:
                continue
            f += 1
            p = d
            while not seen[p]:
                seen[p] = True
                p = nxt[p]
            assert p == d
        return f

    def boundary(self, rot):
        return {min(self.ids[p] for p in walk):
                frozenset(self.ids[p] for p in walk) for walk in face_walks(rot)}

    def decoration(self, m, ex):
        fs = self.boundary(self.rotation(m))
        b = frozenset(i for i in range(self.D) if ex >> i & 1)
        assert ex >= 0 and ex < 1 << self.D and b <= fs.keys()
        h2 = self.F-len(fs)
        assert h2 in (0, 2)
        if h2 == 2:
            assert not b
        else:
            assert len(b) in (1, 2)
        qs = {(0, frozenset([x])) for x in fs if x not in b}
        if b:
            qs.add((2-len(b), b))
        return fs, qs

    def deletion(self, m, ex, u, v):
        rot = self.rotation(m)
        fs, qs = self.decoration(m, ex)
        a, b = self.ids[u, v], self.ids[v, u]
        x = next(i for i, walk in fs.items() if a in walk)
        y = next(i for i, walk in fs.items() if b in walk)
        qx = next(q for q in qs if x in q[1])
        qy = next(q for q in qs if y in q[1])
        rot[u] = tuple(z for z in rot[u] if z != v)
        rot[v] = tuple(z for z in rot[v] if z != u)
        reduced = self.boundary(rot)
        def image(ids):
            old = set().union(*(fs[i] for i in ids))
            return frozenset(i for i, walk in reduced.items() if old & walk)
        new = {(g, image(ids)) for g, ids in qs if (g, ids) not in (qx, qy)}
        if qx == qy:
            new.add((qx[0]+(x != y), image(qx[1])))
        else:
            new.add((qx[0]+qy[0], image(qx[1] | qy[1])))
        assert sorted(i for _, ids in new for i in ids) == sorted(reduced)
        assert self.F-1-len(reduced)+2*sum(g+len(ids)-1 for g, ids in new) == 2
        return tuple(normalized(ns) for ns in rot), new

    def verify_path(self, path):
        assert path[0][0] == 0 and path[0][1].bit_count() == 1
        assert path[0][2:] == [-1, -1] and path[-1][0] == self.mirror
        for m, ex, _, _ in path:
            self.decoration(m, ex)
        for a, b in zip(path, path[1:]):
            u, v = b[2:]
            assert (u, v) in self.edges
            assert self.deletion(a[0], a[1], u, v) == self.deletion(b[0], b[1], u, v)

    def verify_closed(self, values):
        S = set(values)
        assert len(S) == len(values) and 0 in S and self.mirror not in S
        for m in S:
            assert self.face_count(m) >= self.F-2
            p = self.decode(m)
            for u, v in self.edges:
                for x in self.variants[u][p[u], v]:
                    for y in self.variants[v][p[v], u]:
                        k = m+x*self.w[u]+y*self.w[v]
                        assert 0 <= k < self.size
                        assert k in S or self.face_count(k) < self.F-2
        self.face_count.cache_clear()

def main():
    mode, path = sys.argv[1:]
    assert mode in ('tri', 'cubic')
    levels = collections.defaultdict(list)
    with open(path) as f:
        for line in f:
            r = json.loads(line)
            levels[r['level']].append(r)
    verify_coverage(levels)
    for n, rows in sorted(levels.items()):
        yes = no = 0
        for r in rows:
            rot = r['rotation']
            assert rot == (dual(r['primal']) if mode == 'cubic' else r['primal'])
            c = Check(rot)
            assert c.face_count(0) == c.F == c.face_count(c.mirror)
            if r['outcome'] == 1:
                c.verify_path(r['path'])
                yes += 1
            else:
                assert r['outcome'] == 0
                c.verify_closed(r['closed'])
                no += 1
        print(f'{mode}: level {n}, graphs {len(rows)}, verified paths {yes}, '
              f'verified closed barriers {no}', flush=True)

if __name__ == '__main__':
    main()
