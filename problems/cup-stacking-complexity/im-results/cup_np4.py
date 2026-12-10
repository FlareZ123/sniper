"""Independent exact-cover oracle for the eccentricity-three 3DM reduction.
Run `python cup_np4.py` for exhaustive q=2 and fixed random q=3 checks.
No external libraries. Vertices are tuples; distances computed by BFS, not
by assuming the proposed gadget lemmas. Successful cover yields a move list
which is independently simulated using full graph distances.
"""
from collections import deque
from functools import lru_cache
from itertools import combinations, product
import random


def perfect_3dm(q, triples):
    by_x = [[(y, z) for xx, y, z in triples if xx == x] for x in range(q)]
    return any(len({p[0] for p in choice}) == q and
               len({p[1] for p in choice}) == q
               for choice in product(*by_x))


def reduction(q, triples, copies=3):
    assert q >= 1 and all(0 <= v < q for tr in triples for v in tr)
    t, a = ('t',), ('a',)
    adj = {t: set(), a: set()}
    def edge(u, v):
        adj.setdefault(u, set()).add(v)
        adj.setdefault(v, set()).add(u)
    edge(t, a)
    occ = [[i for i, tr in enumerate(triples) if tr[0] == x] for x in range(q)]
    if any(not l for l in occ):
        # A fixed no-instance with target eccentricity exactly 3.
        b = ('no-b',)
        edge(a, b)
        for j in range(5):
            edge(b, ('no-w', j))
        return adj, t, a
    for c in range(copies):
        for e in range(q):
            edge(a, ('y', c, e))
            edge(a, ('z', c, e))
        for i, (x, y, z) in enumerate(triples):
            s = ('s', c, i)
            edge(s, ('y', c, y))
            edge(s, ('z', c, z))
        for x in range(q):
            for i in range(len(occ[x]) - 1):
                b, h = ('b', c, x, i), ('h', c, x, i)
                edge(a, b)
                edge(b, h)
                for j in range(3):
                    edge(b, ('w', c, x, i, j))
                for s in occ[x]:
                    edge(h, ('s', c, s))
    return adj, t, a


def distances(adj):
    out = {}
    for u in adj:
        d = {u: 0}
        queue = deque([u])
        while queue:
            v = queue.popleft()
            for w in adj[v]:
                if w not in d:
                    d[w] = d[v] + 1
                    queue.append(w)
        assert len(d) == len(adj)
        out[u] = d
    return out


def legal_groups(adj, t, d):
    # Each record is (mask, chronological moves). Every group root is at
    # distance equal to the number of its original cups. Paths can pass
    # through vertices outside the group, even when those vertices are empty.
    vs = [v for v in adj if v != t]
    bit = {v: 1 << i for i, v in enumerate(vs)}
    by_mask = {}
    def add(labels, moves):
        by_mask[sum(bit[v] for v in labels)] = moves
    for r in vs:
        k = d[r][t]
        if k == 1:
            add([r], [(r, t)])
        elif k == 2:
            for u in adj[r] - {t}:
                add([u, r], [(u, r), (r, t)])
        elif k == 3:
            for u, v in combinations(adj[r] - {t}, 2):
                add([u, v, r], [(u, r), (v, r), (r, t)])
            for v in vs:
                if d[v][r] == 2:
                    for u in adj[v] - {t, r}:
                        add([u, v, r], [(u, v), (v, r), (r, t)])
        else:
            raise AssertionError('target eccentricity exceeds 3')
    return vs, by_mask


def stackable(adj, t):
    d = distances(adj)
    assert max(d[t].values()) == 3
    vs, moves = legal_groups(adj, t, d)
    by_vertex = [[] for _ in vs]
    for g in moves:
        for i in range(len(vs)):
            if g >> i & 1:
                by_vertex[i].append(g)
    @lru_cache(None)
    def cover(mask):
        if not mask:
            return ()
        opts = None
        remaining = mask
        while remaining:
            b = remaining & -remaining
            i = b.bit_length() - 1
            candidates = [g for g in by_vertex[i] if g & mask == g]
            if not candidates:
                return None
            if opts is None or len(candidates) < len(opts):
                opts = candidates
                if len(opts) == 1:
                    break
            remaining ^= b
        for g in opts:
            rest = cover(mask ^ g)
            if rest is not None:
                return (g,) + rest
        return None
    # Choose the unique group containing the hub, then decompose remaining
    # hyperedges into independent components (generic exact-cover rule).
    full = (1 << len(vs)) - 1
    hub = vs.index(('a',))
    result = None
    for first in by_vertex[hub]:
        mask = full ^ first
        remaining = mask
        parts = []
        while remaining:
            part = frontier = remaining & -remaining
            while frontier:
                b = frontier & -frontier
                frontier ^= b
                for g in by_vertex[b.bit_length()-1]:
                    if g & mask == g:
                        frontier |= g & ~part
                        part |= g
            parts.append(part)
            remaining ^= part
        # Impossible components should be tested before large satisfiable ones.
        candidate = (first,)
        for part in sorted(parts, key=int.bit_count):
            c = cover(part)
            if c is None:
                break
            candidate += c
        else:
            result = candidate
            break
    if result is None:
        return False
    state = {v: 1 for v in adj}
    for g in result:
        for u, v in moves[g]:
            assert state[u] > 0 and state[v] > 0 and state[u] == d[u][v]
            state[v] += state[u]
            state[u] = 0
    assert state[t] == len(adj) and sum(s > 0 for s in state.values()) == 1
    return True


def main():
    count = yes = 0
    for q in (1, 2):
        tr = list(product(range(q), repeat=3))
        for mask in range(1 << len(tr)):
            triples = [v for i, v in enumerate(tr) if mask >> i & 1]
            expect = perfect_3dm(q, triples)
            adj, t, _ = reduction(q, triples)
            got = stackable(adj, t)
            assert got == expect, (q, triples, got, expect)
            count += 1
            yes += got
    print(f'exhaustive q=1,2: {count} instances, {yes} yes', flush=True)
    rng = random.Random(20261210)
    for q in (3, 4):
        all_tr = list(product(range(q), repeat=3))
        n_yes = 0
        for _ in range(20):
            triples = rng.sample(all_tr, rng.randrange(q, min(len(all_tr), 2*q)+1))
            expect = perfect_3dm(q, triples)
            adj, t, _ = reduction(q, triples)
            got = stackable(adj, t)
            assert got == expect, (q, triples, got, expect)
            n_yes += got
        print(f'random q={q}: 20 instances, {n_yes} yes', flush=True)

if __name__ == '__main__':
    main()
