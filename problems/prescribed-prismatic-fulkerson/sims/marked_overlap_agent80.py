#!/usr/bin/env python3
"""Exact diagnostics for the interval-amplified random-prism lemma.
No sampling, and no finite computation is an assumption of the theorem.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations
from math import factorial, prod


def edge(a, b):
    return (a, b) if a < b else (b, a)


def fall(m, k):
    return prod(range(m-k+1, m+1)) if 0 <= k <= m else 0


def matchings(edges, k):
    for es in combinations(sorted(edges), k):
        if len(set(sum(es, ()))) == 2*k:
            yield es


def components(vertices, edges):
    adj = {v: set() for v in vertices}
    for a, b in edges:
        adj[a].add(b)
        adj[b].add(a)
    out = []
    unseen = set(vertices)
    while unseen:
        todo = [min(unseen)]
        seen = set()
        while todo:
            v = todo.pop()
            if v in seen:
                continue
            seen.add(v)
            todo.extend(adj[v] - seen)
        unseen -= seen
        out.append(seen)
    return out, adj


def gap(es, order):
    pos = {v: i for i, v in enumerate(order)}
    es = [tuple(sorted(e, key=pos.__getitem__)) for e in es]
    es.sort(key=lambda e: pos[e[0]])
    return tuple(sorted(edge(e[1], es[(i+1) % len(es)][0])
                        for i, e in enumerate(es)))


def literal(m, k, bslots):
    red = [(i, i+1) for i in range(m-1)]
    reds = [(p, frozenset(sum(p, ())), gap(p, range(m)))
            for p in matchings(red, k)]
    occurrence, marked, joint_occ, joint_mark = (Counter() for _ in range(4))
    y = 0
    for order in permutations(range(m)):
        b = [edge(order[i], order[j]) for i, j in bslots]
        bm = {frozenset(sum(q, ())): q for q in matchings(b, k)}
        realized = []
        for p, support, d in reds:
            q = bm.get(support)
            if q is None or len(components(support, set(p) | set(q))[0]) != 1:
                continue
            q = tuple(sorted(q))
            c = (p, q)
            good = len(components(support, set(d) | set(gap(q, order)))[0]) == 1
            occurrence[c] += 1
            if good:
                marked[c] += 1
            realized.append((c, support, good))
        for (c, u, g), (d, v, h) in combinations(realized, 2):
            if u & v:
                y += 2
            else:
                cd = tuple(sorted((c, d)))
                joint_occ[cd] += 1
                if g and h:
                    joint_mark[cd] += 1
    a = len(list(matchings(bslots, k))) * factorial(k) * 2**k
    aa = len(list(matchings(bslots, 2*k))) * factorial(2*k) * 2**(2*k)
    assert all(v == a*factorial(m-2*k) for v in occurrence.values())
    pairs = 0
    for c, d in combinations(occurrence, 2):
        u, v = set(sum(c[0], ())), set(sum(d[0], ()))
        if u & v:
            continue
        cd = tuple(sorted((c, d)))
        assert joint_occ[cd] == aa*factorial(m-4*k)
        assert joint_mark[cd]*occurrence[c]*occurrence[d] == (
            joint_occ[cd]*marked[c]*marked[d])
        pairs += 1
    # Uniqueness of each induced forest matching used above is exact.
    return len(occurrence), pairs, F(y, factorial(m))


def patterns(k, m, r, b):
    """All partial identifications of two red-first cycles; exact factor checks."""
    L = 2*k
    first = set(range(L))
    red = {edge(i, (i+1) % L) for i in range(0, L, 2)}
    blue = {edge(i, (i+1) % L) for i in range(1, L, 2)}
    alpha, beta = F(r, m), F(b, m)
    codes = set()
    count = 0
    bound = F(0)
    for q in range(1, L+1):
        for s in combinations(range(L), q):
            for t in combinations(range(L), q):
                for ts in permutations(t):
                    # map first-cycle indices to matching second-cycle indices
                    ident = dict(zip(s, ts))
                    inv = {j: i for i, j in ident.items()}
                    second = [inv.get(j, L+j) for j in range(L)]
                    r2 = {edge(second[i], second[j]) for i, j in red}
                    b2 = {edge(second[i], second[j]) for i, j in blue}
                    rs, bs = red & r2, blue & b2
                    if rs == red and bs == blue:
                        continue  # identical actual circuit
                    er, eb = len(rs), len(bs)
                    groups, adj = components(set(s), rs | bs)
                    d = len(groups)
                    assert q == er+eb+d
                    assert all(len(adj[v]) <= 2 for v in s)
                    v = 2*L-q
                    code = []
                    fac = F(1)
                    for group in groups:
                        ell = len(group)
                        rr = sum(i in group for i, j in rs)
                        bb = sum(i in group for i, j in bs)
                        assert rr+bb == ell-1 and abs(rr-bb) <= 1
                        # First-cycle forward start (or singleton), then second direction.
                        starts = [i for i in group if (i-1) % L not in adj[i]]
                        assert len(starts) == 1
                        i = starts[0]
                        j = ident[i]
                        step = 1 if ell == 1 or ident[(i+1) % L] == (j+1) % L else -1
                        assert all(ident[(i+h) % L] == (j+step*h) % L
                                   for h in range(ell))
                        code.append((i, j, step, ell))
                        ff = F(1, 2**(ell+1))*alpha**(-bb-1)*beta**(-rr-1)
                        assert ff <= F(5, 3)*F(11, 12)**ell
                        fac *= ff
                    code = tuple(sorted(code))
                    assert code not in codes
                    codes.add(code)
                    ratio = F(2*r)**(-q+er)*F(2*b)**(-q+eb)*m**q
                    assert ratio == fac/m**d
                    count += 1
                    # Impossible monochromatic cycle patterns contribute zero.
                    vert = first | set(second)
                    cr, _ = components(vert, red | r2)
                    cb, _ = components(vert, blue | b2)
                    if len(cr) != v-(L-er) or len(cb) != v-(L-eb) or v > m:
                        continue
                    bound += F((2*r)**len(cr)*(2*b)**len(cb), fall(m, v))
    return count, bound/L**2


def main():
    total_candidates = total_pairs = total_patterns = 0
    for bslots in [tuple((i, i+1) for i in range(7)),
                   ((0,1),(1,2),(2,3),(4,5),(5,6),(6,7)),
                   ((0,1),(2,3),(4,5),(6,7))]:
        c, p, y = literal(8, 2, bslots)
        s, bound = patterns(2, 8, 7, len(bslots))
        assert y <= bound
        print('literal', len(bslots), c, p, 'overlap', y, '<=', bound)
        total_candidates += c
        total_pairs += p
        total_patterns += s
    s, _ = patterns(3, 12, 11, 4)
    total_patterns += s
    print('PASS', total_candidates, 'candidate occurrence counts;', total_pairs,
          'disjoint marked factorization counts;', total_patterns, 'overlap patterns')


if __name__ == '__main__':
    main()
