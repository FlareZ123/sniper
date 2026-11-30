"""Exact certificate sn(J(10,3)) = scw(J(10,3)) = 95.
Python 3.10+; no third-party dependencies. All arithmetic is integer.
See the accompanying proof for the anchor reduction and cut bound.
"""
from itertools import combinations as C
from functools import lru_cache
from collections import defaultdict, Counter


def system(n):
    pairs = list(C(range(n), 2))
    ix = {p: i for i, p in enumerate(pairs)}
    triples = list(C(range(n), 3))
    def mask(v):
        return sum(1 << ix[p] for p in C(v, 2))
    return pairs, triples, mask


def components(n, allowed, max_size=5, threshold=None):
    """All connected families, retaining maximum size per exact pair mask.

    Generation uses all connected extensions, even if a smaller prefix is
    ineligible. threshold refers to the ambient J(10,3), degree 21.
    """
    _, T, mask = system(n)
    tri = [t for t in T if mask(t) & allowed == mask(t)]
    b = [mask(t) for t in tri]
    A = [{j for j in range(len(b)) if i != j and b[i] & b[j]}
         for i in range(len(b))]
    S = {(i,) for i in range(len(b))}
    out = {}
    for s in range(1, max_size + 1):
        for U in S:
            e = sum(j in A[i] for i, j in C(U, 2))
            if threshold is not None and 21*s - 2*e >= threshold:
                continue
            M = 0
            for i in U:
                M |= b[i]
            if M not in out or len(out[M]) < s:
                out[M] = tuple(tri[i] for i in U)
        if s < max_size:
            S = {tuple(sorted((*u, v))) for u in S
                 for v in set.union(*(A[i] for i in u)).difference(u)}
    return out


def check_small_support_lemma():
    # Any connected family of at most five triples uses at most seven
    # points: each adjoining triple shares two points with a predecessor.
    # Thus this finite census includes every such family up to relabeling.
    P, _, mask = system(7)
    full = (1 << len(P)) - 1
    k4 = [mask(v) for v in C(range(7), 4)]
    out = components(7, full)
    counts = Counter()
    for M, U in out.items():
        s, c = len(U), M.bit_count()
        assert 2*s-c <= 2
        if c < 2*s:
            assert any(M & b == b for b in k4)
            counts[s, c] += 1
    # The retained masks have maximal weight: these inequalities then hold
    # for every smaller family with the same mask as well.
    print('efficient small-support masks:', sorted(counts.items()))
    assert counts == {(4, 6): 35, (5, 8): 630, (5, 9): 210}


def main():
    check_small_support_lemma()
    P, T, mask = system(10)
    full = (1 << len(P)) - 1
    shared = list(C(range(4), 2))
    anchors = [tuple([j for j, p in enumerate(shared) if i in p] + [6+i])
               for i in range(4)]
    AM = list(map(mask, anchors))
    assert all(not a & b for a, b in C(AM, 2))
    R = full ^ sum(AM)
    assert R.bit_count() == 21
    opts = []
    for a in AM:
        out = components(10, R | a, threshold=95)
        opts.append(sorted((b ^ a, u) for b, u in out.items()
                           if b & a == a and b.bit_count() < 2*len(u)))
    assert list(map(len, opts)) == [16]*4
    rest = components(10, R, threshold=95)
    assert len(rest) == 156
    byedge = defaultdict(list)
    for b, u in sorted(rest.items()):
        for i in range(len(P)):
            if b >> i & 1:
                byedge[i].append((b, u))

    @lru_cache(None)
    def best(r):
        if not r:
            return 0
        i = min((i for i in range(len(P)) if r >> i & 1),
                key=lambda i: sum(b & r == b for b, _ in byedge[i]))
        v = best(r ^ (1 << i))  # pair unused
        for b, u in byedge[i]:
            if b & r == b:
                v = max(v, len(u) + best(r ^ b))
        return v

    @lru_cache(None)
    def search(i, r):
        if i == 4:
            return best(r)
        v = -1000  # infeasible sentinel
        for b, u in opts[i]:
            if b & r == b:
                v = max(v, len(u) + search(i+1, r ^ b))
        return v

    value = search(0, R)
    print('maximum with four efficient anchors:', value,
          'states:', search.cache_info().misses, best.cache_info().misses)
    assert value == 25

    groups = ['012 016 026 126 127', '034 037 047 057 347',
              '135 138 158 356 358', '149 245 249 259 459',
              '468 678 679 689 789']
    used, total, cuts = 0, 0, []
    for g in groups:
        U = [tuple(map(int, t)) for t in g.split()]
        b = list(map(mask, U))
        assert len(set(U)) == len(U)
        e = sum(bool(a & c) for a, c in C(b, 2))
        reached = {0}
        while True:
            nxt = reached | {j for j in range(len(b))
                             if any(b[j] & b[i] for i in reached)}
            if nxt == reached:
                break
            reached = nxt
        assert len(reached) == len(U)
        M = 0
        for a in b:
            M |= a
        assert not M & used
        used |= M
        total += len(U)
        cuts.append(21*len(U)-2*e)
    assert total == 25 and max(cuts) < 95
    print('witness cuts:', cuts)
    print('PASS: exact 25-vertex avoidance maximum; sn=scw=95')


if __name__ == '__main__':
    main()
