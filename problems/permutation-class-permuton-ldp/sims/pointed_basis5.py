"""Construct small nonmembership certificates for unions of pointed-Catalan sums.
Run with Python 3; no dependencies. The analytic proof establishes the bound.
"""
from collections import deque
from itertools import combinations, product, permutations

def standardize(p):
    rank = {v: i + 1 for i, v in enumerate(sorted(p))}
    return tuple(rank[v] for v in p)

def forbidden_witness(p, a, b, sign):
    """A 231 or 213 triple followed by one later point in [a,b)."""
    if b - a < 4:
        return None
    for i, j, k in combinations(range(a, b - 1), 3):
        if (p[k] < p[i] < p[j] if sign == '+' else p[j] < p[i] < p[k]):
            return (i, j, k, b - 1)
    return None

def cuts(p):
    out = [0]
    peak = 0
    for i, x in enumerate(p, 1):
        peak = max(peak, x)
        if peak == i:
            out.append(i)
    return out

def greedy(p, word):
    """Return membership and witnesses to each failed extension."""
    cs = cuts(p)
    g = 0
    witnesses = []
    for sign in word:
        h = g
        while h + 1 < len(cs):
            w = forbidden_witness(p, cs[g], cs[h + 1], sign)
            if w is not None:
                witnesses.append(w)
                break
            h += 1
        g = h
    return g == len(cs) - 1, witnesses

def literal(p, word):
    """Independent DP over all possible direct-sum cuts, not greedy."""
    cs = cuts(p)
    reachable = {0}
    for s in word:
        reachable = {j for i in reachable for j in range(i, len(cs))
                     if forbidden_witness(p, cs[i], cs[j], s) is None}
    return len(cs) - 1 in reachable

def adjacency(p):
    n = len(p)
    g = [set() for _ in p]
    for i in range(n):
        for j in range(i + 1, n):
            if p[i] > p[j]:
                g[i].add(j)
                g[j].add(i)
    return g

def bfs(g, root):
    prev = {root: None}
    q = deque([root])
    while q:
        v = q.popleft()
        for u in g[v]:
            if u not in prev:
                prev[u] = v
                q.append(u)
    return prev

def path(prev, v):
    out = []
    while v is not None:
        out.append(v)
        v = prev[v]
    return out

def certificate(p, words):
    """Return None for a member; otherwise selected original indices.
    The input p must be a permutation of 1..n; words are nonempty +/- words.
    """
    marked = set()
    for word in words:
        ok, ws = greedy(p, word)
        if ok:
            return None
        for w in ws:
            marked.update(w)
    g = adjacency(p)
    # Any shortest path on at least 5 vertices contains an induced P5.
    for v in range(len(p)):
        prev = bfs(g, v)
        for u in prev:
            q = path(prev, u)
            if len(q) >= 5:
                return sorted(q[:5])
    cs = cuts(p)
    selected = set(marked)
    for a, b in zip(cs, cs[1:]):
        ms = sorted(marked.intersection(range(a, b)))
        if not ms:
            continue
        prev = bfs(g, ms[0])
        for v in ms[1:]:
            q = path(prev, v)
            assert len(q) <= 4
            selected.update(q)
    assert len(selected) <= 12 * sum(map(len, words))
    return sorted(selected)

def selftest(max_n=7):
    words = [''.join(w) for k in range(1, 4) for w in product('+-', repeat=k)]
    families = [(w,) for w in words] + [('-', '+'), ('---', '-+'), ('+++', '--', '+-')]
    path_patterns = []
    for p in permutations(range(1, 6)):
        g = adjacency(p)
        if sorted(map(len, g)) == [1, 1, 2, 2, 2] and len(bfs(g, 0)) == 5:
            path_patterns.append(p)
            assert all(forbidden_witness(p, 0, 5, s) for s in '+-')
    assert path_patterns == [(2, 4, 1, 5, 3), (3, 1, 5, 2, 4)]
    checks = rejections = 0
    for n in range(max_n + 1):
        for p in permutations(range(1, n + 1)):
            exact = {w: literal(p, w) for w in words}
            assert all(greedy(p, w)[0] == exact[w] for w in words)
            for family in families:
                cert = certificate(p, family)
                assert (cert is None) == any(exact[w] for w in family)
                if cert is not None:
                    r = standardize(tuple(p[i] for i in cert))
                    assert len(r) <= max(5, 12 * sum(map(len, family)))
                    assert not any(literal(r, w) for w in family)
                    rejections += 1
                checks += 1
    print(f'PASS: {checks} family membership/certificate checks; {rejections} rejection certificates; two induced-P5 patterns')

if __name__ == '__main__':
    selftest()
