#!/usr/bin/env python3
"""Literal Eulerian quotient repair for mixed defect paths/cycles.

No third-party packages.  The proof is in mixed-path-switch-agent36.md.
A prescribed matching F of anti-aligned internal edges is checked; the
sufficient perfect matching / arborescent criteria are explained there.
This code also builds a simple graph with both zero- and one-middle
mixed defect paths and demonstrates failure of both monochrome sectors.
"""
from collections import defaultdict, deque
from random import Random


def incidence(n, edges):
    a = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        assert 0 <= u < n and 0 <= v < n and u != v
        a[u].append((v, i)); a[v].append((u, i))
    return a


def components(n, edges):
    a = incidence(n, edges)
    cid = [-1] * n; cs = []
    for v in range(n):
        if cid[v] >= 0:
            continue
        j = len(cs); q = [v]; cid[v] = j
        for u in q:
            for w, _ in a[u]:
                if cid[w] < 0:
                    cid[w] = j; q.append(w)
        cs.append(q)
    return cid, cs


def red_parity(n, edges, spins):
    p = [0] * n
    for (u, v), s in zip(edges, spins):
        assert s in (-1, 1)
        if s == 1:
            p[u] ^= 1; p[v] ^= 1
    return p


def vertex_spins(n, edges, spins):
    z = [0] * n
    for (u, v), s in zip(edges, spins):
        z[u] += s; z[v] += s
    return z


def euler_near_half(n, edges, p, nominated=None):
    """One Euler circuit per connected component. Each p has even sum there.
    At a vertex with b=p+d/2 odd, a nominated incident edge belongs to
    its unique same-spin visit. Return literal edge spins and vertex sums.
    """
    nominated = nominated or {}
    a = incidence(n, edges)
    cid, cs = components(n, edges)
    d = list(map(len, a))
    assert all(x % 2 == 0 for x in d)
    b = [(p[v] + d[v] // 2) % 2 for v in range(n)]
    assert all(sum(p[v] for v in C) % 2 == 0 for C in cs)
    for v, e in nominated.items():
        assert b[v] and any(i == e for _, i in a[v])
    used = [False] * len(edges); ix = [0] * n
    spins = [0] * len(edges)
    for C in cs:
        start = C[0]
        if d[start] == 0:
            assert p[start] == 0
            continue
        # Hierholzer: the stack records (current vertex, incoming edge).
        stack = [(start, -1)]; rev = []
        while stack:
            u, _ = stack[-1]
            while ix[u] < len(a[u]) and used[a[u][ix[u]][1]]:
                ix[u] += 1
            if ix[u] == len(a[u]):
                rev.append(stack.pop())
            else:
                v, e = a[u][ix[u]]; ix[u] += 1
                assert not used[e]; used[e] = True
                stack.append((v, e))
        trail = rev[::-1]
        assert trail[0][0] == trail[-1][0] == start
        ev = [e for _, e in trail[1:]]
        vs = [v for v, _ in trail[1:]] # arrival vertex after ev[i]
        m = len(ev); assert m > 0
        marked = {}
        for i, v in enumerate(vs):
            if not b[v]:
                continue
            if v in nominated:
                if nominated[v] in (ev[i], ev[(i + 1) % m]):
                    assert v not in marked
                    marked[v] = i
            elif v not in marked:
                marked[v] = i
        assert set(marked) == {v for v in C if b[v]}
        plus = set(marked.values())
        s = 1
        for i, e in enumerate(ev):
            assert spins[e] == 0; spins[e] = s
            if i not in plus:
                s = -s
        assert s == 1, (C, p, ev, vs, plus)
    assert all(used) and all(s in (-1, 1) for s in spins)
    z = vertex_spins(n, edges, spins)
    assert red_parity(n, edges, spins) == p
    assert all(abs(z[v]) == 2 * b[v] for v in range(n))
    for v, e in nominated.items():
        assert z[v] == 2 * spins[e]
    return spins, z


def path_components(n, edges, D1):
    a = [[] for _ in range(n)]
    for e in D1:
        u, v = edges[e]
        a[u].append((v, e)); a[v].append((u, e))
    assert all(len(x) <= 2 for x in a)
    seen = set(); out = []
    # Start paths at endpoints; then traverse remaining cycles.
    for v in [u for u in range(n) if len(a[u]) == 1] + list(range(n)):
        if v in seen or not a[v]:
            continue
        q = [v]; ee = []; seen.add(v); prev = -1; cur = v
        while True:
            options = [(w, e) for w, e in a[cur] if e != prev]
            if not options:
                break
            w, e = options[0]; ee.append(e)
            if w == v:
                break
            assert w not in seen; seen.add(w); q.append(w)
            prev, cur = e, w
        cyc = len(ee) == len(q)
        assert cyc or len(ee) + 1 == len(q)
        out.append((q, ee, cyc))
    assert sorted(e for _, ee, _ in out for e in ee) == sorted(D1)
    return out


def prepare(n, edges, p, D1):
    D1 = set(D1)
    paths = path_components(n, edges, D1)
    keep = [i for i in range(len(edges)) if i not in D1]
    R = [edges[i] for i in keep]
    virtual = []; nominated = {}; internal = {}; owner = []
    for j, (q, ee, cyc) in enumerate(paths):
        if cyc:
            virtual.append(None)
            ii = q
        else:
            e = len(R); R.append((q[0], q[-1])); virtual.append(e)
            nominated[q[0]] = e; nominated[q[-1]] = e
            ii = q[1:-1]
        for v in ii:
            assert v not in internal; internal[v] = j
    cid, cs = components(n, R)
    for j, (q, _, cyc) in enumerate(paths):
        owner.append(len(cs) + j if cyc else cid[q[0]])
    bad = {i for i, C in enumerate(cs) if sum(p[v] for v in C) % 2}
    rd = list(map(len, incidence(n, R)))
    assert all(x % 2 == 0 for x in rd)
    for v in internal:
        assert (p[v] + rd[v] // 2) % 2 == 0
    for v in nominated:
        assert (p[v] + rd[v] // 2) % 2 == 1
    return paths, keep, R, virtual, nominated, internal, cid, cs, owner, bad


def good_owner_matching(n, edges, p, D1):
    """Small exact search only for diagnostics; general graph matching is polynomial."""
    paths, keep, R, virtual, nom, internal, cid, cs, owner, bad = prepare(n, edges, p, D1)
    by = defaultdict(list)
    for j, (q, ee, cyc) in enumerate(paths):
        if owner[j] in bad:
            continue
        for e in ee:
            u, v = edges[e]
            if u in internal and v in internal and cid[u] != cid[v] and cid[u] in bad and cid[v] in bad:
                by[cid[u]].append((cid[v], e)); by[cid[v]].append((cid[u], e))
    def go(S):
        if not S:
            return []
        u = min(S)
        for v, e in by[u]:
            if v in S:
                tail = go(S - {u, v})
                if tail is not None:
                    return [e] + tail
        return None
    return go(bad)


def solve_switch(n, edges, p, D1, F):
    """Given an internal-edge matching F, run the signed compatibility test.
    None means failure of this nominated matching / fixed Euler-tour choices,
    never failure of the underlying labeling problem.
    """
    paths, keep, R, virtual, nom, internal, cid, cs, owner, bad = prepare(n, edges, p, D1)
    F = set(F); turn = set()
    for e in F:
        u, v = edges[e]
        assert e in D1 and u in internal and v in internal
        assert internal[u] == internal[v] and u not in turn and v not in turn
        turn |= {u, v}
    q = [x ^ (v in turn) for v, x in enumerate(p)]
    if any(sum(q[v] for v in C) % 2 for C in cs):
        return None
    rs, rz = euler_near_half(n, R, q, nom)
    # The variables are complements of whole R components and independent
    # signs of D1 cycles. Every turn vertex yields one signed equality.
    N = len(cs) + len(paths); adj = [[] for _ in range(N)]
    for v in turn:
        j = internal[v]; a, b = cid[v], owner[j]
        tau = rz[v] // 2
        sigma = 1 if virtual[j] is None else rs[virtual[j]]
        assert tau in (-1, 1)
        k = tau * sigma
        adj[a].append((b, k)); adj[b].append((a, k))
    y = [0] * N
    for a in range(N):
        if y[a]:
            continue
        y[a] = 1; stack = [a]
        for b in stack:
            for c, k in adj[b]:
                val = y[b] * k
                if y[c] == 0:
                    y[c] = val; stack.append(c)
                elif y[c] != val:
                    return None
    rs = [s * y[cid[u]] for (u, _), s in zip(R, rs)]
    spin = [0] * len(edges)
    for i, e in enumerate(keep):
        spin[e] = rs[i]
    for j, (verts, ee, cyc) in enumerate(paths):
        sig = y[owner[j]] if cyc else rs[virtual[j]]
        for e in ee:
            spin[e] = -sig if e in F else sig
    assert red_parity(n, edges, spin) == p
    z = vertex_spins(n, edges, spin)
    d = list(map(len, incidence(n, edges)))
    assert all(abs(z[v]) == 2 * ((p[v] + d[v] // 2) % 2) for v in range(n))
    assert all(z[u] == z[v] for e in D1 for u, v in [edges[e]])
    return spin


class SimpleExample:
    def __init__(self):
        # The two mixed paths have respectively 4 and 3 edges.
        self.edges = [(0, 1), (1, 2), (2, 3), (3, 4), (1, 5), (6, 7), (7, 8), (8, 9)]
        self.c = [0, 1, 0, 1, 0, 0, 0, 1, 0, 1]
        self.U = {0, 2, 4, 7, 9}
        self.K = set(range(10))
        self.clusters = []
        self.normal_parities = []
        # Four internally disjoint length-two H paths join the two gadgets.
        for _ in range(4):
            i = len(self.c); self.c.append(1); self.K.add(i)
            self.edges += [(5, i), (i, 6)]
        # Each exterior cluster has even order in each of its H components.
        self.gadget(0, 4, 0, odd_pair=True)
        self.gadget(1, 5, 1)
        self.gadget(2, 2, 1); self.gadget(2, 2, 0)
        self.gadget(3, 3, 1)
        self.gadget(6, 9, 0); self.gadget(9, 9, 1)
        self.gadget(7, 7, 0)
        self.gadget(8, 8, 1); self.gadget(8, 8, 0)

    def gadget(self, u, v, parity, odd_pair=False, extra=0):
        start = len(self.c)
        if odd_pair:
            assert u != v and parity == 0 and extra == 0
            self.c += [0, 1]
            self.edges += [(start, start + 1), (u, start), (v, start)]
        else:
            m = (6 if parity else 4) + 4 * extra
            # Two adjacent odd vertices, then an even path of even order.
            self.c += [0, 1] + [j % 2 for j in range(m - 2)]
            self.edges += [(start + j, start + (j + 1) % m) for j in range(m)]
            self.edges += [(u, start), (v, start + 1)]
        self.clusters.append(list(range(start, len(self.c))))
        self.normal_parities.append(parity)

    def add_private_pair_of_blocks(self, root, size):
        # Two complete bipartite K_(4s,4s), sharing only root, give unbounded
        # noncactus H without changing any degree residue or parity obstruction.
        assert root in self.K and size >= 1
        m = 4 * size
        for _ in range(2):
            A = [root]; B = []
            for j in range(m - 1):
                i = len(self.c); self.c.append(self.c[root]); self.K.add(i); A.append(i)
                if root in self.U: self.U.add(i)
            for j in range(m):
                i = len(self.c); self.c.append(1 - self.c[root]); self.K.add(i); B.append(i)
                if root in self.U: self.U.add(i)
            self.edges.extend((u, v) for u in A for v in B)

    def quotient(self, complement=False):
        n = len(self.c); es = self.edges; d = list(map(len, incidence(n, es)))
        assert len({tuple(sorted(e)) for e in es}) == len(es)
        assert sum(self.c) % 2 == 0 and sum(x // 2 for x in d) % 2 == 1
        H = [(u, v) for u, v in es if (d[u] - d[v]) % 2 == 0]
        assert all(self.c[u] != self.c[v] for u, v in H)
        assert all(len(C) % 2 == 0 for C in components(n, H)[1])
        assert len(self.U) % 2 == 1 and self.U <= self.K
        cp = [c ^ (v in self.U) ^ (complement and v in self.K) for v, c in enumerate(self.c)]
        p = [(cp[v] - d[v] // 2) % 2 for v in range(n)]
        K = sorted(self.K); mp = {v: i for i, v in enumerate(K)}
        for j, C in enumerate(self.clusters):
            assert sum(p[v] for v in C) % 2 == self.normal_parities[j]
            for v in C: mp[v] = len(K) + j
        assert len(mp) == n
        qe = []; idx = []
        for i, (u, v) in enumerate(es):
            if mp[u] != mp[v]:
                qe.append((mp[u], mp[v])); idx.append(i)
        qp = [p[v] for v in K] + self.normal_parities
        assert sum(qp) % 2 == 0
        D0 = []; D1 = []
        for j, i in enumerate(idx):
            u, v = es[i]
            if (d[u] - d[v]) % 2 == 0 and cp[u] == cp[v]:
                assert u in self.K and v in self.K and (d[u] - d[v]) % 4 == 2
                (D1 if cp[u] else D0).append(j)
        assert D0 and D1
        return qe, qp, D0, D1, idx, p

    def lift(self, idx, spin, p):
        n = len(self.c); es = self.edges
        a = incidence(n, es); out = [None] * len(es); rem = p[:]
        for i, s in zip(idx, spin):
            out[i] = s
            if s == 1:
                u, v = es[i]; rem[u] ^= 1; rem[v] ^= 1
        for C in self.clusters:
            root = C[0]; parent = {root: None}; queue = [root]
            for u in queue:
                for v, e in a[u]:
                    if out[e] is not None or v in parent:
                        continue
                    parent[v] = (u, e); queue.append(v)
            assert set(queue) == set(C)
            tree = {e for item in parent.values() if item is not None for _, e in [item]}
            for u in C:
                for _, e in a[u]:
                    if out[e] is None and e not in tree:
                        out[e] = -1
            for u in queue[:0:-1]:
                v, e = parent[u]; out[e] = 1 if rem[u] else -1
                rem[v] ^= rem[u]; rem[u] = 0
            assert rem[root] == 0
        assert all(s in (-1, 1) for s in out)
        assert red_parity(n, es, out) == p
        W = [0] * n
        for (u, v), s in zip(es, out):
            w = 2 + s; W[u] += w; W[v] += w
        assert all((W[u] - W[v]) % 8 != 0 for u, v in es)
        return out


def randomized_euler_trials():
    rng = Random(361207); total = 0
    for _ in range(1500):
        n = rng.randrange(2, 16); edges = []
        for j in range(rng.randrange(1, 14)):
            q = rng.sample(range(n), rng.randrange(2, n + 1))
            edges += list(zip(q, q[1:] + q[:1]))
        cid, cs = components(n, edges); a = incidence(n, edges)
        p = [rng.randrange(2) for v in range(n)]
        for C in cs:
            if sum(p[v] for v in C) % 2:
                p[C[0]] ^= 1
        nom = {}
        for v in range(n):
            if (p[v] + len(a[v]) // 2) % 2 and rng.randrange(2):
                nom[v] = rng.choice(a[v])[1]
        euler_near_half(n, edges, p, nom); total += len(edges)
    return total


def main():
    ecount = randomized_euler_trials()
    print('PASS 1500 Euler-tour trials;', ecount, 'literal edges')
    graph_count = 0; literal_edges = 0
    for size in range(0, 9):
        ex = SimpleExample()
        if size:
            ex.add_private_pair_of_blocks(0, size)
            ex.add_private_pair_of_blocks(8, size)
        for complement in (False, True):
            qe, qp, D0, D1, idx, p = ex.quotient(complement)
            n = len(qp)
            pre = prepare(n, qe, qp, D1)
            assert len(pre[-1]) == 2
            assert solve_switch(n, qe, qp, D1, []) is None
            F = good_owner_matching(n, qe, qp, D1)
            assert F is not None and len(F) == 1
            spin = solve_switch(n, qe, qp, D1, F)
            assert spin is not None
            labels = ex.lift(idx, spin, p)
            graph_count += 1; literal_edges += len(labels)
            if size == 0:
                print('base example:', len(ex.c), 'vertices,', len(ex.edges), 'edges;', 'orientation', int(complement), 'D0/D1', len(D0), len(D1), 'bad R comps', sorted(pre[-1]), 'switch', [qe[e] for e in F])
    print('PASS', graph_count, 'literal graph/orientation constructions;', literal_edges, 'edge comparisons')


if __name__ == '__main__':
    main()
