#!/usr/bin/env python3
"""Exact shared-kernel union oracle and monotone Hunter contractions.

The sample space consists of all t-subsets of an n-element set. Hyperedges
are integer bit masks; all computations use integer counts, not floats.
Run without arguments for exhaustive small-graph checks and separating
families. The analytic proofs, not these tests, cover arbitrary sizes.
"""
from itertools import combinations
from math import comb
import random


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def subsets(mask):
    q = mask
    while True:
        yield q
        if q == 0:
            break
        q = (q - 1) & mask


def minimal(edges, t):
    out = []
    for e in sorted(set(edges), key=lambda x: (x.bit_count(), x)):
        if e.bit_count() <= t and not any(f & e == f for f in out):
            out.append(e)
    return tuple(out)


def shape(n, edges):
    core = (1 << n) - 1
    seen = shared = 0
    for e in edges:
        core &= e
        shared |= seen & e
        seen |= e
    tags = shared & ~core
    return core, tags, tuple((e & tags, e & ~(core | tags)) for e in edges)


def exact_union(n, t, edges):
    if not edges:
        return 0
    core, tags, specs = shape(n, edges)
    c, h = core.bit_count(), tags.bit_count()
    r = n - c - h
    total = 0
    for q in subsets(tags):
        u = t - c - q.bit_count()
        if not 0 <= u <= r:
            continue
        active = [p.bit_count() for a, p in specs if a & q == a]
        if 0 in active:
            total += C(r, u)
            continue
        free = r - sum(active)
        poly = [C(free, j) for j in range(min(free, u) + 1)]
        for p in active:
            # A private petal may have any proper subset omitted.
            fac = [C(p, j) for j in range(min(p - 1, u) + 1)]
            new = [0] * min(u + 1, len(poly) + len(fac) - 1)
            for i, a in enumerate(poly):
                for j, b in enumerate(fac[:len(new)-i]):
                    new[i+j] += a*b
            poly = new
        good = poly[u] if u < len(poly) else 0
        total += C(r, u) - good
    return total


def mst(weights):
    m = len(weights)
    if not m:
        return 0, []
    seen = {0}
    tree = []
    mass = 0
    while len(seen) < m:
        w, i, j = max((weights[i][j], i, j)
                      for i in seen for j in range(m) if j not in seen)
        tree.append((i, j))
        mass += w
        seen.add(j)
    return mass, tree


def grouped(n, t, edges, hmax=None):
    """Return original and final certified upper counts, plus group sizes.

    This baseline starts with singleton groups and exact individual pair
    weights. Initial false-twin grouping can instead supply its exact
    group-pair weights, using the same contraction lemma.
    """
    edges = minimal(edges, t)
    hmax = n.bit_length() if hmax is None else hmax
    if not edges:
        return 0, 0, []
    groups = [(e,) for e in edges]
    ps = [C(n-e.bit_count(), t-e.bit_count()) for e in edges]
    w = [[C(n-(e|f).bit_count(), t-(e|f).bit_count()) for f in edges]
         for e in edges]
    mass, tree = mst(w)
    original = prev = sum(ps)-mass
    # If all events already fit the kernel budget, the one-group bound
    # is exact, regardless of the initial tree's shape.
    if shape(n, edges)[1].bit_count() <= hmax:
        v = exact_union(n, t, edges)
        assert 0 <= v <= original
        return original, v, [len(edges)]
    while True:
        pick = next(((i,j) for i,j in tree
                     if shape(n, groups[i]+groups[j])[1].bit_count() <= hmax), None)
        if pick is None:
            return original, prev, sorted(map(len, groups))
        i,j = pick
        merged = groups[i]+groups[j]
        val = exact_union(n, t, merged)
        assert val <= ps[i]+ps[j]-w[i][j]
        keep = [k for k in range(len(groups)) if k not in pick]
        nw = [[w[a][b] for b in keep] + [max(w[a][i],w[a][j])] for a in keep]
        nw.append([max(w[i][a],w[j][a]) for a in keep]+[val])
        groups = [groups[k] for k in keep]+[merged]
        ps = [ps[k] for k in keep]+[val]
        w = nw
        mass, tree = mst(w)
        new = sum(ps)-mass
        assert 0 <= new <= prev
        prev = new


def brute(n, t, edges):
    return sum(any(e & o == e for e in edges)
               for o in (sum(1 << i for i in a) for a in combinations(range(n),t)))


def graph_edges(n, mask):
    closed = [1 << i for i in range(n)]
    for b,(i,j) in enumerate(combinations(range(n),2)):
        if mask >> b & 1:
            closed[i] |= 1 << j
            closed[j] |= 1 << i
    return closed


def check():
    cases = 0
    for n in range(1,6):
        for mask in range(1 << (n*(n-1)//2)):
            es = graph_edges(n,mask)
            for t in range(n+1):
                v = brute(n,t,es)
                red = minimal(es,t)
                assert exact_union(n,t,red) == v
                for hmax in (0, n.bit_length()):
                    old,new,_ = grouped(n,t,es,hmax)
                    assert v <= new <= old
                cases += 1
    rng = random.Random(551209)
    for _ in range(500):
        n = rng.randrange(1,11)
        es = [rng.randrange(1 << n) for _ in range(rng.randrange(1,2*n+1))]
        t = rng.randrange(n+1)
        v = brute(n,t,es)
        assert exact_union(n,t,minimal(es,t)) == v
        old,new,_ = grouped(n,t,es,rng.randrange(n.bit_length()+1))
        assert v <= new <= old
        cases += 1
    print('Exact graph/hypergraph cases:',cases)

    # Twin-free reduced split hypergraph: leaves indexed by all tag subsets.
    for h in range(4,7):
        s = h+2
        n = (1 << h)+s+h
        t = n//2
        es = [((1 << s)-1) | (a << s) | (1 << (s+h+a)) for a in range(1 << h)]
        old,new,gs = grouped(n,t,es)
        den = C(n,t)
        assert gs == [1 << h]
        assert new*(n-t+1) <= den*(2*(n-t)+1-n)
        print('split',h,n,'old=',float(old/den),'new=',float(new/den))

    # Subdivided stars: only disjoint leaf pairs remain active for t<=m.
    for m in (5,20,100,500):
        n = 2*m+1
        def pass_old(t):
            den = C(n,t)
            p2 = C(n-2,t-2)
            p4 = C(n-4,t-4)
            return (m*p2-(m-1)*p4)*(n-t+1) <= den*(n-2*t+1)
        def pass_new(t):
            good = C(m,t)*2**t + (C(m,t-1)*2**(t-1) if t else 0)
            return good*(n-t+1) >= C(n,t)*t
        old=max(t for t in range(m+1) if pass_old(t))
        new=max(t for t in range(m+1) if pass_new(t))
        assert new >= old
        print('subdivided star',n,'old/new omitted-tail cutoffs',old,new)


if __name__ == '__main__':
    check()
