"""Exact local certificate for K4-free rooted antichains at epsilon>1/5."""
from collections import Counter
from itertools import combinations, permutations
from maximal_clique_rigidity_agent34 import mst

WEIGHT_PATTERNS = {
    4: [(0,1,1,1,2), (0,1,1,1,3), (0,1,1,2,2), (1,1,1,1,2),
        (0,1,1,2,3), (1,1,1,2,2), (1,1,1,2,3), (1,1,1,2,4), (1,1,2,2,4)],
    5: [(0,0,1,1,1,1), (0,1,1,2,2,3), (0,1,1,2,2,4), (0,1,2,2,2,3),
        (0,1,1,2,3,4), (0,1,2,2,3,3), (1,1,1,3,3,5)],
}


def graphs(d):
    """One representative per triangle-free neighbourhood graph with alpha<=3."""
    E = list(combinations(range(1, d + 1), 2))
    P = list(permutations(range(1, d + 1)))
    seen = set()
    for b in range(1 << len(E)):
        if b in seen:
            continue
        e = {edge for i, edge in enumerate(E) if b >> i & 1}
        for p in P:
            f = {tuple(sorted((p[i-1], p[j-1]))) for i, j in e}
            seen.add(sum(1 << E.index(x) for x in f))
        if any(all(x in e for x in combinations(t, 2)) for t in combinations(range(1,d+1),3)):
            continue
        if any(all(x not in e for x in combinations(t, 2)) for t in combinations(range(1,d+1),4)):
            continue
        yield e


def check(d):
    W = sorted({w for p in WEIGHT_PATTERNS[d] for w in permutations(p)}, key=lambda w: (sum(w),w))
    counts = Counter()
    for G in graphs(d):
        E = G | {(0,i) for i in range(1,d+1)}
        n = d + 1
        deg = [sum(i in t for t in E) for i in range(n)]
        S = [s for s in range(1,1<<n) if (s.bit_count()<=3 and
             all(t in E for t in combinations([i for i in range(n) if s>>i&1],2)) and
             all(not(s>>i&1) or deg[i]-(s.bit_count()-1)<=3 for i in range(n)))]
        Q = [sum(1<<z for z,s in enumerate(S) if ((s>>i)&1)+2*((s>>j)&1)==pat)
             for i,j in E for pat in (1,2,3)]
        tris = [(0,i,j) for i,j in sorted(G)]
        tri_masks = [[sum(1<<z for z,s in enumerate(S) if
                          sum(((s>>i)&1)<<k for k,i in enumerate(t))==p)
                      for p in range(1,8)] for t in tris]
        raw = uniform = retained = 0
        for z in range(1<<len(S)):
            if any(not (z&m) for m in Q):
                continue
            if any(not (4<=sum(bool(z&m) for m in tr)<=5) for tr in tri_masks):
                continue
            sig = (0,) + tuple(s for i,s in enumerate(S) if z>>i&1)
            raw += 1
            if 5*mst(sig,(1,)*n)>=9*n:
                continue
            uniform += 1
            if any(5*mst(sig,w)>=9*sum(w) for w in W):
                continue
            retained += 1
            assert d==4
            gd = [sum(i in e for e in G) for i in range(1,5)]
            pairs = {i for i in range(1,5) if 1+(1<<i) in sig}
            triples = {e for e in G if 1+(1<<e[0])+(1<<e[1]) in sig}
            if sorted(gd)==[1,1,1,1]:
                assert triples==G and all(len(pairs.intersection(e))<=1 for e in G)
                counts['matching'] += 1
            else:
                assert sorted(gd)==[1,1,2,2] and len(G)==3
                interior = {i+1 for i,g in enumerate(gd) if g==2}
                peripheral = {e for e in G if not set(e)<=interior}
                assert peripheral<=triples and pairs<=interior and len(pairs)<=1
                assert not pairs or triples==G
                counts['path'] += 1
        counts['raw'] += raw
        counts['uniform'] += uniform
        counts['retained'] += retained
        counts['graphs'] += 1
        print(d, sorted(G), raw, uniform, retained)
    return counts


if __name__ == '__main__':
    c4=check(4)
    c5=check(5)
    assert c4==Counter(graphs=6, raw=966, uniform=144, retained=20, matching=16, path=4), c4
    assert c5==Counter(graphs=9, raw=236, uniform=26, retained=0), c5
    print('PASS', dict(c4), dict(c5))
