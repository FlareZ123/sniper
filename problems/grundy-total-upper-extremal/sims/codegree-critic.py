"""Exact bounded complement-codegree saturation certificate; Python 3.10+."""
from itertools import combinations
from functools import lru_cache

def test(lam):
    q = lam + 2
    full = (1 << q) - 1
    pairs = tuple(combinations(range(q), 2))
    jpairs = tuple(combinations(range(2, q), 2))
    success = states = 0
    for mask in range(1 << len(jpairs)):
        g = [0] * q
        for i, (u, v) in enumerate(jpairs):
            if mask >> i & 1:
                g[u] |= 1 << v
                g[v] |= 1 << u
        h = [full ^ ((1 << u) | g[u]) for u in range(q)]
        cap = tuple(lam - (h[u] & h[v]).bit_count() for u, v in pairs)
        assert min(cap) >= 0

        @lru_cache(None)
        def dfs(R, c):
            if R == 0:
                return True
            for gu in g:
                hit = gu & R
                if hit.bit_count() == 1 and dfs(R ^ hit, c):
                    return True
            for x in range(q):
                if not R >> x & 1:
                    continue
                P = R ^ (1 << x)
                if P & 3 == 3 or P.bit_count() > lam:
                    continue
                cc = tuple(ci - int(bool(P >> u & 1 and P >> v & 1))
                           for ci, (u, v) in zip(c, pairs))
                if min(cc) >= 0 and dfs(P, cc):
                    return True
            return False

        success += dfs(full, cap)
        states += dfs.cache_info().currsize
    return 1 << len(jpairs), success, states

def construction(lam):
    """Return H and explicit legal total domination sequence in its complement."""
    if lam == 0:
        return [0, 0], [0, 1]
    if lam == 1:
        return [6, 1, 1, 0], [0, 1, 2, 3]
    if lam in (3, 5):
        return construction(lam - 1)
    q = lam + 2
    odd = lam % 2
    n = q + 2 + odd
    x, y = q, q + 1
    S = (1 << q) - 1
    h = [S ^ (1 << u) for u in range(q)] + [0] * (n - q)
    def toggle(u, v):
        h[u] ^= 1 << v
        h[v] ^= 1 << u
    start = 7 if odd else 2
    for u in range(start, q, 2):
        toggle(u, u + 1)
    rows = [1, 0] + list(range(start, q))
    if odd:
        for i in range(5):
            toggle(2 + i, 2 + (i + 1) % 5)
        for u in [1, 2, 3, 4, 5, 6]:
            toggle(x, u)
        for u in [1, 3, 4, 5, 6]:
            toggle(y, u)
        rows += [x, y, 3, 5, 2, 4, q + 2]
    else:
        toggle(x, 1)
        rows += [x, y]
    return h, rows

def verify_construction(lam):
    h, rows = construction(lam)
    n = len(h)
    assert all((h[u] >> v & 1) == (h[v] >> u & 1)
               for u in range(n) for v in range(n))
    assert all(not (h[u] >> u & 1) for u in range(n))
    assert max((h[u] & h[v]).bit_count()
               for u, v in combinations(range(n), 2)) <= lam
    g = [((1 << n) - 1) ^ ((1 << u) | h[u]) for u in range(n)]
    assert all(g)
    assert len(set(rows)) == len(rows)
    R = (1 << n) - 1
    for u in rows:
        hit = g[u] & R
        assert hit
        R ^= hit
    assert R == 0
    target = 2 if lam == 0 else lam + 3 if lam in (1, 3, 5) else lam + 4
    assert len(rows) == target

if __name__ == '__main__':
    for lam in (1, 3, 5):
        graphs, success, states = test(lam)
        print(f'lambda={lam}: {graphs} labeled J, {success} successes, {states} states')
        assert success == 0
    for lam in range(32):
        verify_construction(lam)
    print('explicit lower witnesses for lambda=0..31: PASS')
