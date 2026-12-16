"""Critic: exact rook rank-four certificate, Python 3 standard library only.
Run from any directory: python rook_rank_four_critic.py
The certificate is embedded below. Positive verification never calls a search.
"""
from collections import Counter
from functools import cache
from itertools import product
import json

# Type graph: each triple is (number of independent twins, bipartition side,
# adjacency bit mask on types). Adjacent types form a complete bipartite graph.
def restrict(g, ids):
    ids = tuple(ids)
    return tuple((g[i][0], g[i][1], sum(1 << j for j, v in enumerate(ids)
                                      if g[i][2] >> v & 1)) for i in ids)


def normalize(g):
    g = restrict(g, [i for i, t in enumerate(g) if t[2]])
    i = 0
    while i < len(g):
        j = i + 1
        while j < len(g):
            if g[i][1:] == g[j][1:]:
                h = list(g)
                h[i] = (g[i][0] + g[j][0], *g[i][1:])
                g = restrict(h, [x for x in range(len(h)) if x != j])
            else:
                j += 1
        i += 1
    return g


def components(g):
    unused = set(range(len(g)))
    while unused:
        start = min(unused)
        seen, stack = {start}, [start]
        while stack:
            i = stack.pop()
            for j in unused - seen:
                if g[i][2] >> j & 1:
                    seen.add(j)
                    stack.append(j)
        unused -= seen
        yield restrict(g, sorted(seen))


def forest(g):
    # Test the fully expanded labeled graph, not the searcher's type-edge formula.
    typ = [i for i, (n, _, _) in enumerate(g) for _ in range(n)]
    parent = list(range(len(typ)))
    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i
    for i, a in enumerate(typ):
        for j in range(i):
            if g[a][2] >> typ[j] & 1:
                u, v = root(i), root(j)
                if u == v:
                    return False
                parent[u] = v
    return True


def crossing(g, a, b):
    # Counts of children a,b; all vertices outside their union form third part.
    cells = [(i, p, n) for i, (w, _, _) in enumerate(g)
             for p, n in enumerate((a[i], b[i], w-a[i]-b[i])) if n]
    assert all(n > 0 for _, _, n in cells)
    return tuple((n, g[i][1], sum(1 << j for j, (v, q, _) in enumerate(cells)
                                  if p != q and g[i][2] >> v & 1))
                 for i, p, n in cells)


def rook(r, c):
    return ((r, 0, 2), (c, 1, 1))


# The positive certificate consists only of finite explicit binary routing trees.
# Each leaf is its type index. Copies of a type are interchangeable.
# Compressed immutable JSONL (zlib/base64); --dump exposes the plain trees.
# Compression is only a storage format and has no mathematical role.
import base64
import zlib
import sys
CERTS = {
    (9, 13): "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",
    (10, 11): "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",
}
records = {}
used = set()
counts = Counter()


@cache
def verify(g, k):
    g = normalize(g)
    counts['rank calls'] += 1
    if k >= 1 and forest(g):
        counts['expanded forest checks'] += 1
        return
    cc = tuple(components(g))
    if len(cc) > 1:
        for h in cc:
            verify(h, k)
        return
    assert k >= 2, ('nonforest bottom', g)
    key = (g, k)
    tree = records[key]
    used.add(key)
    def collect(t):
        if isinstance(t, int):
            assert 0 <= t < len(g)
            return tuple(int(i == t) for i in range(len(g)))
        assert isinstance(t, list) and len(t) == 2
        a, b = map(collect, t)
        s = tuple(x+y for x, y in zip(a, b))
        assert all(x <= w for x, (w, _, _) in zip(s, g))
        verify(crossing(g, a, b), k-1)
        counts['routing bags'] += 1
        return s
    assert collect(tree) == tuple(w for w, _, _ in g)


@cache
def possible(g, k):
    """Independent exact negative/positive decision for the small rank-three boundary.
    State is a subtree's count vector; all complementary binary splits are tried.
    Forest is checked on individual vertices. No search oracle or K3,3 shortcut.
    """
    g = normalize(g)
    if k == 1:
        return forest(g)
    if forest(g):
        return True
    cc = tuple(components(g))
    if len(cc) > 1:
        return all(possible(h, k) for h in cc)
    weights = tuple(w for w, _, _ in g)
    zero = (0,) * len(g)
    @cache
    def cut(s):
        return possible(crossing(g, s, zero), k-1)
    @cache
    def subtree(s):
        if sum(s) <= 1:
            return True
        if not cut(s):
            return False
        for a in product(*(range(v+1) for v in s)):
            b = tuple(v-u for v, u in zip(s, a))
            if a == zero or b == zero or a < b:
                continue
            if not cut(a) or not cut(b):
                continue
            if possible(crossing(g, a, b), k-1) and subtree(a) and subtree(b):
                return True
        return False
    return subtree(weights)


def replay(r, c):
    records.clear()
    used.clear()
    counts.clear()
    verify.cache_clear()
    raw = zlib.decompress(base64.b64decode(CERTS[r, c])).decode()
    for line in raw.splitlines():
        row = json.loads(line)
        key = (tuple(map(tuple, row['types'])), row['rank'])
        assert key not in records
        records[key] = row['tree']
    verify(rook(r, c), 4)
    assert used == records.keys(), (len(used), len(records))
    print(f'Q({r},{c}) rank <= 4: {len(used)} routing trees; {dict(counts)}')

if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == '--dump':
        for (r, c), payload in CERTS.items():
            print(f'Q({r},{c}) certificate:')
            print(zlib.decompress(base64.b64decode(payload)).decode())
    else:
        assert possible(rook(5, 5), 3)
        assert not possible(rook(5, 6), 3)
        print('Independent exhaustive typed DP: Q(5,5) rank <= 3; Q(5,6) rank > 3')
        for r, c in CERTS:
            replay(r, c)
        print('PASS: both maximal rank-four witnesses and prior rank-three boundary.')
