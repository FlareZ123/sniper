from itertools import combinations
from functools import lru_cache
from random import Random

rng = Random(3202087)
counts = [0, 0, 0, 0, 0]


def check(n, raw):
    # Strict upward relation, natural vertex order.
    up = [0] * n
    for i, j in raw:
        up[i] |= 1 << j
    for i in range(n - 1, -1, -1):
        for j in range(i + 1, n):
            if up[i] >> j & 1:
                up[i] |= up[j]
    full = (1 << n) - 1
    below = [sum(1 << i for i in range(j) if up[i] >> j & 1) for j in range(n)]
    comp = [up[i] | below[i] for i in range(n)]
    verts = lambda m: [i for i in range(n) if m >> i & 1]
    masks = range(1 << n)
    chain = [all((comp[i] & (m ^ (1 << i))) == (m ^ (1 << i)) for i in verts(m)) for m in masks]
    antis = [m for m in masks if all(not (comp[i] & m) for i in verts(m))]
    ideals = [m for m in masks if all(not (below[i] & ~m) for i in verts(m))]
    w = max(m.bit_count() for m in antis)
    @lru_cache(None)
    def partition(m):
        if not m:
            return ()
        bit = m & -m
        best = tuple(1 << i for i in verts(m))
        sub = m
        while sub:
            if sub & bit and chain[sub]:
                candidate = (sub,) + partition(m ^ sub)
                if len(candidate) < len(best):
                    best = candidate
            sub = (sub - 1) & m
        return best
    chains = [verts(m) for m in partition(full)]
    assert len(chains) == w
    M = max(map(len, chains))
    counts[0] += 1
    for N in (2, 3, 4):
        packs = [m for m in masks if m.bit_count() == N and chain[m]]
        @lru_cache(None)
        def packing(m):
            best = 0
            for a in packs:
                if a & m == a:
                    forbidden = a
                    for x in verts(a):
                        forbidden |= comp[x]
                    best = max(best, 1 + packing(m & ~forbidden))
            return best
        k = packing(full)
        seen = set()
        for A in antis:
            pos = {i: p for i, C in enumerate(chains) for p, x in enumerate(C) if A >> x & 1}
            active = {i for i, p in pos.items() if p + N - 1 < len(chains[i])}
            edges = {i: {j for j in active - {i} if up[chains[j][pos[j]]] >> chains[i][pos[i] + N - 1] & 1} for i in active}
            reach = {i: {i} | edges[i] for i in active}
            for i in active:
                while True:
                    nxt = reach[i] | set().union(*(edges[j] for j in reach[i]))
                    if nxt == reach[i]:
                        break
                    reach[i] = nxt
            roots = {i for i in active if i == min(j for j in reach[i] if i in reach[j]) and all(i in reach[j] for j in reach[i])}
            assert len(roots) <= k
            dist = {i: 0 for i in roots}
            while len(dist) < len(active):
                nxt = {i: 1 + min(dist[j] for j in edges[i] & dist.keys()) for i in active - dist.keys() if edges[i] & dist.keys()}
                assert nxt
                dist.update(nxt)
            code = []
            for i, C in enumerate(chains):
                if i not in pos:
                    code.append(('a',))
                elif i not in active:
                    code.append(('t', len(C) - 1 - pos[i]))
                elif i in roots:
                    code.append(('r', pos[i]))
                else:
                    j = min(j for j in edges[i] if dist[j] < dist[i])
                    h = next(p for p, x in enumerate(C) if up[chains[j][pos[j]]] >> x & 1)
                    delta = h - pos[i]
                    assert 1 <= delta <= N - 1
                    code.append(('p', j, delta))
            code = tuple(code)
            assert code not in seen
            seen.add(code)
            decoded = {i: c[1] if c[0] == 'r' else len(chains[i]) - 1 - c[1] for i, c in enumerate(code) if c[0] in ('r', 't')}
            todo = {i for i, c in enumerate(code) if c[0] == 'p'}
            while todo:
                ready = {i for i in todo if code[i][1] in decoded}
                assert ready
                for i in ready:
                    _, j, delta = code[i]
                    h = next(p for p, x in enumerate(chains[i]) if up[chains[j][decoded[j]]] >> x & 1)
                    decoded[i] = h - delta
                todo -= ready
            assert decoded == pos
            counts[1] += 1
        assert len(antis) <= (2 + w * (N - 1)) ** w * (M + 1) ** k
        if k <= 1:
            for I in ideals:
                for J in ideals:
                    assert min((I & ~J).bit_count(), (J & ~I).bit_count()) <= w * (N - 1)
                    counts[2] += 1
    for s in (1, 2, 3):
        rep = sum(1 << x for C in chains for x in C[s-1::s])
        groups = {}
        for I in ideals:
            groups.setdefault(I & rep, []).append(I)
        for group in groups.values():
            for I in group:
                for J in group:
                    assert (I ^ J).bit_count() <= w * (s - 1)
                    counts[3] += 1
    # Cross-incomparable endpoints give an interval product, without choosing a reference ideal.
    pairs = [m for m in masks if m.bit_count() == 2 and chain[m]]
    for a, b in combinations(pairs, 2):
        if a & b or any(comp[x] & b for x in verts(a)):
            continue
        x, y = verts(a); z, t = verts(b)
        A = (1 << x) | (1 << z)
        B = (1 << y) | (1 << t)
        K = B | below[y] | below[t]
        H = K & ~(A | up[x] | up[z])
        interval_a = (up[x] | (1 << x)) & (below[y] | (1 << y))
        interval_b = (up[z] | (1 << z)) & (below[t] | (1 << t))
        assert K ^ H == interval_a | interval_b
        assert H in ideals and K in ideals
        counts[4] += 1
    return tuple(up)


for n in range(1, 6):
    edges = list(combinations(range(n), 2))
    seen = set()
    for rawmask in range(1 << len(edges)):
        raw = [e for i, e in enumerate(edges) if rawmask >> i & 1]
        up = [0] * n
        for i, j in raw:
            up[i] |= 1 << j
        for i in range(n-1, -1, -1):
            for j in range(i+1, n):
                if up[i] >> j & 1:
                    up[i] |= up[j]
        key = tuple(up)
        if key not in seen:
            seen.add(key)
            assert check(n, raw) == key
for _ in range(350):
    n = rng.randint(6, 10)
    p = rng.random()
    check(n, [(i, j) for i, j in combinations(range(n), 2) if rng.random() < p])
print('PASS posets, exact forest codes, rank-one ordered pairs, coarse-cell ordered pairs, interval products:', *counts)
