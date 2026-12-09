#!/usr/bin/env python3
"""Direct exhaustive fort checks for dense-complement results, stdlib only."""
from itertools import combinations
from random import Random
from math import comb


def complement(h):
    n = len(h)
    return [((1 << n) - 1) ^ (1 << i) ^ a for i, a in enumerate(h)]


def from_edges(n, edges):
    h = [0] * n
    for u, v in edges:
        h[u] |= 1 << v
        h[v] |= 1 << u
    return h


def is_fort(g, f):
    return f != 0 and all((a & f).bit_count() != 1 for i, a in enumerate(g) if not f >> i & 1)


def minimal_forts(g):
    # Enumerate by cardinality and test every proper subfort indirectly via the
    # already found minimal forts. This is independent of the new bounds.
    fs = []
    for k in range(1, len(g) + 1):
        for s in combinations(range(len(g)), k):
            f = sum(1 << i for i in s)
            if not any(f & t == t for t in fs) and is_fort(g, f):
                fs.append(f)
    return fs


def components(h):
    unseen = set(range(len(h)))
    cs = []
    while unseen:
        v = unseen.pop()
        c = [v]
        for u in c:
            more = [w for w in unseen if h[u] >> w & 1]
            c.extend(more)
            unseen.difference_update(more)
        cs.append(c)
    return cs


def induce(h, ids):
    return [sum((h[i] >> j & 1) << b for b, j in enumerate(ids)) for i in ids]


def check(h, counts):
    n = len(h)
    g = complement(h)
    fs = minimal_forts(g)
    counts['graphs'] += 1
    counts['forts'] += len(fs)
    d = max(map(int.bit_count, h), default=0)
    lam = max(((h[u] & h[v]).bit_count() for u, v in combinations(range(n), 2)), default=0)
    assert all(f.bit_count() <= min(d + 2, lam + 3) for f in fs)
    inc = [sum(f >> i & 1 for f in fs) for i in range(n)]
    p = [i for i in range(n) if h[i]]
    z = [i for i in range(n) if not h[i]]
    m, u = len(p), len(z)
    # Target-local threshold and actual count of certified triples.
    for v in range(n):
        q = m - (1 + h[v].bit_count() * d) if h[v] else m
        q = max(0, q)
        lower = max(0, q * max(0, q - 1 - d*d) // 2)
        triples = sum(f.bit_count() == 3 and f >> v & 1 and all(i == v or h[i] for i in range(n) if f >> i & 1) for f in fs)
        assert triples >= lower, (h, v, triples, lower)
        if m > 2*d*d + 2:
            assert inc[v] > 0
    if m > 2*d*d + 2:
        counts['large_support'] += 1
        assert 3*len(fs) > n
    # Exact universal compression and incidence reconstruction.
    if u >= 2:
        ids = p + z[:2]
        reduced = minimal_forts(complement(induce(h, ids)))
        a = sum(f >> m == 0 for f in reduced)
        b = sum(f >> m == 1 for f in reduced)
        assert len(fs) == a + u*b + comb(u, 2)
        for j, v in enumerate(p):
            c = sum(f >> m == 0 and f >> j & 1 for f in reduced)
            e = sum(f >> m == 1 and f >> j & 1 for f in reduced)
            assert inc[v] == c + u*e
        assert all(inc[v] == b + u - 1 for v in z)
        counts['compression'] += 1
    triangle = any((h[a] >> b & 1) and (h[b] >> c & 1) and (h[c] >> a & 1) for a,b,c in combinations(range(n),3))
    if lam <= 1 and not triangle:
        counts['girth5'] += 1
        exception = n == 3 and sum(map(int.bit_count, h)) == 2
        for i in range(n):
            has_small = any(f >> i & 1 and f.bit_count() <= 3 for f in fs)
            assert has_small == (not exception or bool(h[i])), (h, i, fs)
            assert bool(inc[i]) == has_small
        assert 3*len(fs) >= n
        assert (3*len(fs) == n) == (exception or n == 0)
    cs = components(h)
    nontriv = [c for c in cs if len(c) >= 2]
    nonclique = [c for c in nontriv if any(h[v].bit_count() != len(c)-1 for v in c)]
    if len(nonclique) >= 2 or len(nontriv) >= 3 or (len(nontriv) >= 2 and u):
        assert all(any(f >> v & 1 and f.bit_count() <= 4 for f in fs) for v in range(n)), (h, fs)
        counts['join'] += 1


def main():
    keys = ('graphs','forts','large_support','compression','girth5','join')
    counts = dict.fromkeys(keys, 0)
    for n in range(7):
        es = list(combinations(range(n), 2))
        for mask in range(1 << len(es)):
            check(from_edges(n, (e for j,e in enumerate(es) if mask >> j & 1)), counts)
    rng = Random(2601387)
    for n in range(7, 11):
        es = list(combinations(range(n),2))
        for j in range(250):
            threshold = rng.randrange(101)
            check(from_edges(n,(e for e in es if rng.randrange(100) < threshold)), counts)
    # Sparse complements with large support, including target-local bounds.
    for n in range(7, 13):
        check(from_edges(n,((j,j+1) for j in range(0,n-1,2))), counts)
        check(from_edges(n,((j,j+1) for j in range(n-1))), counts)
    # Sharpness in every lambda = k-3: F and outside witnesses indexed by
    # the edges of a path. Test ALL proper subsets of the designated F.
    for k in range(3, 17):
        h = from_edges(2*k-1, ((v,k+e) for e in range(k-1) for v in range(k) if v not in (e,e+1)))
        lam = max((h[u]&h[v]).bit_count() for u,v in combinations(range(len(h)),2))
        assert lam == k-3
        g = complement(h); f = (1 << k)-1
        assert is_fort(g,f) and all(not is_fort(g,s) for s in range(1,f))
    print(counts, 'sharpness k=3..16 PASS')

if __name__ == '__main__': main()
