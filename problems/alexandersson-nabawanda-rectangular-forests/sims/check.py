"""Direct rooted-surjection enumeration versus weighted forest cut + rank DP.
No external libraries. Every edge is a tuple (lower, upper, strict).
On an undirected forest every assignment of these types is realizable by labels:
orient each edge in increasing-label direction and topologically sort.
"""
from itertools import combinations, product
from functools import lru_cache
from math import comb
from random import Random


def rooted(block, edges):
    """Return (root, sign) or None from the original LW tags."""
    W, D = set(), set()
    for u, v, strict in edges:
        if u in block and v in block:
            (D if strict else W).add(u if strict else v)
    R = block - W - D
    if W & D or len(R) != 1:
        return None
    return next(iter(R)), (-1 if len(D) % 2 else 1)


def direct(weights, edges, k):
    """Independent recursion over all weight-k order ideals of the remainder.
    Returns total positive magnitude, total negative magnitude, number of terms.
    """
    n = len(weights)
    W = [0] * (1 << n)
    for b in range(1, 1 << n):
        low = b & -b
        W[b] = W[b ^ low] + weights[low.bit_length() - 1]
    @lru_cache(None)
    def rec(rem):
        if rem == 0:
            return 1, 0, 1
        pos = neg = terms = 0
        b = rem
        while b:
            if W[b] == k and not any((rem >> u & 1) and not (b >> u & 1) and (b >> v & 1) for u, v, _ in edges):
                R = rooted({i for i in range(n) if b >> i & 1}, edges)
                if R is not None:
                    r, sign = R
                    p, q, t = rec(rem ^ b)
                    if sign < 0:
                        p, q = q, p
                    pos += weights[r] * p
                    neg += weights[r] * q
                    terms += t
            b = (b - 1) & rem
        return pos, neg, terms
    return rec((1 << n) - 1)


def extensions_forest(n, directed_edges):
    """DP over root ranks in each undirected tree of the quotient."""
    adj = [[] for _ in range(n)]
    for u, v in directed_edges:
        adj[u].append((v, True))
        adj[v].append((u, False))
    seen = set()
    def dfs(v, parent):
        seen.add(v)
        dp = [0, 1]
        a = 1
        for ch, parent_before_child in adj[v]:
            if ch == parent:
                continue
            assert ch not in seen
            child = dfs(ch, v)
            b = len(child) - 1
            new = [0] * (a + b + 1)
            for i in range(1, a + 1):
                for x in range(b + 1):
                    # x child-subtree elements before v; the child root
                    # has rank j and must satisfy j>x or j<=x.
                    c = sum(child[x+1:]) if parent_before_child else sum(child[:x+1])
                    new[i+x] += dp[i] * c * comb(i-1+x, x) * comb(a-i+b-x, b-x)
            dp = new
            a += b
        return dp
    count, size = 1, 0
    for v in range(n):
        if v not in seen:
            a = dfs(v, -1)
            b = len(a) - 1
            count *= sum(a) * comb(size + b, b)
            size += b
    return count


def fast(weights, edges, k):
    n = len(weights)
    if sum(weights) % k:
        return 0, 0, 0
    adj = [[] for _ in weights]
    for u, v, _ in edges:
        adj[u].append(v)
        adj[v].append(u)
    seen, cut = set(), set()
    def dfs(v, par):
        seen.add(v)
        mass = weights[v]
        for c in adj[v]:
            if c != par:
                assert c not in seen
                x = dfs(c, v)
                if x % k == 0:
                    cut.add(frozenset((v, c)))
                mass += x
        return mass
    for v in range(n):
        if v not in seen and dfs(v, -1) % k:
            return 0, 0, 0
    ids = [-1] * n
    blocks = []
    for v in range(n):
        if ids[v] >= 0:
            continue
        j = len(blocks)
        block, stack = set(), [v]
        ids[v] = j
        while stack:
            u = stack.pop()
            block.add(u)
            for c in adj[u]:
                if ids[c] < 0 and frozenset((u, c)) not in cut:
                    ids[c] = j
                    stack.append(c)
        blocks.append(block)
    pref = 1
    for b in blocks:
        if sum(weights[v] for v in b) != k:
            return 0, 0, 0
        R = rooted(b, edges)
        if R is None:
            return 0, 0, 0
        r, sg = R
        pref *= sg * weights[r]
    quotient = [(ids[u], ids[v]) for u, v, _ in edges if ids[u] != ids[v]]
    e = extensions_forest(len(blocks), quotient)
    return max(0, pref*e), max(0, -pref*e), e


def all_forests(n):
    E = list(combinations(range(n), 2))
    for m in range(n):
        for es in combinations(E, m):
            p = list(range(n))
            def find(x):
                while p[x] != x:
                    x = p[x]
                return x
            for u, v in es:
                a,b = find(u),find(v)
                if a == b:
                    break
                p[a] = b
            else:
                yield es


def all_edge_types(es):
    for flags in product(range(4), repeat=len(es)):
        yield [(u,v,bool(f & 1)) if f < 2 else (v,u,bool(f & 1)) for (u,v),f in zip(es,flags)]


def verify(weights, edges):
    N = sum(weights)
    tests = nonzero = negative = 0
    for k in range(1, N+1):
        if N % k:
            continue
        d = direct(weights, edges, k)
        f = fast(weights, edges, k)
        assert d == f, (weights, edges, k, d, f)
        assert not (d[0] and d[1]), (weights, edges, k, d)
        tests += 1
        nonzero += bool(d[0] or d[1])
        negative += bool(d[1])
    return tests, nonzero, negative


def main():
    totals = [0,0,0]
    instances = 0
    for n in range(1, 6):
        for es in all_forests(n):
            for edges in all_edge_types(es):
                ws = product((1,2), repeat=n) if n <= 4 else [tuple([1]*n)]
                for weights in ws:
                    instances += 1
                    for i,t in enumerate(verify(weights, edges)):
                        totals[i] += t
        print('n', n, 'cumulative instances', instances, 'rectangles/nonzero/negative', totals, flush=True)
    rng = Random(321770)
    for z in range(3000):
        n = rng.randrange(6, 11)
        es = [(v, rng.randrange(v)) for v in range(1,n) if rng.random() < .9]
        edges = [(u,v,bool(rng.randrange(2))) if rng.randrange(2) else (v,u,bool(rng.randrange(2))) for u,v in es]
        weights = [rng.randrange(1,4) for _ in range(n)] if z % 2 else [1]*n
        instances += 1
        for i,t in enumerate(verify(weights, edges)):
            totals[i] += t
    print('PASS instances', instances, 'rectangles/nonzero/negative', totals)
    # Connected non-vacuous negative example: star quotient with two leaves.
    e = [(0,1,True),(0,2,False),(2,3,False),(0,4,False),(4,5,False)]
    assert fast([1]*6,e,2) == (0,2,2) == direct([1]*6,e,2)

if __name__ == '__main__':
    main()
