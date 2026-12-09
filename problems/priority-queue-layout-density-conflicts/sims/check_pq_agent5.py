#!/usr/bin/env python3
"""Deterministic diagnostics, not premises of the asymptotic proof."""
from bisect import insort
from collections import defaultdict
from itertools import combinations, product
from random import Random


def arc(e, f):
    l, r, w = e
    L, R, W = f
    return L < r < R and W < w


def split_cross(e, f):
    l, r = e
    L, R = f
    s, t = (l, 1, -r), (r, 0, -l)
    S, T = (L, 1, -R), (R, 0, -L)
    return s < S < t < T or S < s < T < t


def literal_cross(e, f):
    l, r = e
    L, R = f
    return l < L < r < R or L < l < R < r


def normalize(jobs):
    ends = []
    for i, (l, r, w) in enumerate(jobs):
        ends += [(r, 0, w, i), (l, 1, 0, i)]
    pos = {e: k for k, e in enumerate(sorted(ends))}
    ws = {t: k + 1 for k, t in enumerate(sorted((w, r, i) for i, (_, r, w) in enumerate(jobs)))}
    return [(pos[l, 1, 0, i], pos[r, 0, w, i], ws[w, r, i]) for i, (l, r, w) in enumerate(jobs)]


def sweep(jobs, a, b):
    """Returns a genuine oriented a-by-b biclique, or the sparse certificate.

    This is a deliberately simple O(n^2) list implementation. The full graph
    need not be explicitly constructed in the geometric algorithm.
    """
    assert a >= 1 and b >= 1
    pts = defaultdict(list)
    qs = defaultdict(list)
    for i, (l, r, w) in enumerate(jobs):
        pts[w].append((r, i))
        qs[w].append((l, r, i))
    blocks = []
    all_blocks = []

    def new_block(keys):
        d = {'keys': keys, 'witness': tuple(i for _, i in keys) if len(keys) >= a else None,
             'rows': [], 'charge': 0}
        if d['witness'] is not None:
            assert len(d['witness']) == a
            all_blocks.append(d)
        return d

    def insert(key):
        if not blocks:
            blocks.append(new_block([]))
        k = next((i for i, d in enumerate(blocks) if d['keys'] and key < d['keys'][-1]), len(blocks) - 1)
        d = blocks[k]
        insort(d['keys'], key)
        if d['witness'] is None and len(d['keys']) == a:
            d['witness'] = tuple(i for _, i in d['keys'])
            all_blocks.append(d)
        if len(d['keys']) == 2*a:
            blocks[k:k+1] = [new_block(d['keys'][:a]), new_block(d['keys'][a:])]

    edges = 0
    fringe = 0
    for w in sorted(qs, reverse=True):
        for l, r, j in qs[w]:
            partial = 0
            row_fringe = 0
            for d in blocks:
                inside = [i for x, i in d['keys'] if l < x < r]
                edges += len(inside)
                if not inside:
                    continue
                if len(inside) == len(d['keys']) and d['witness'] is not None:
                    d['rows'].append(j)
                    d['charge'] += len(inside)
                    if len(d['rows']) >= b:
                        A, B = d['witness'], tuple(d['rows'])
                        assert len(set(A)) == a and len(set(B)) == b and not set(A).intersection(B)
                        assert all(arc(jobs[i], jobs[j]) for i in A for j in B)
                        return A, B
                else:
                    partial += 1
                    row_fringe += len(inside)
            assert partial <= 2 and row_fringe <= 4*a
            fringe += row_fringe
        for key in pts[w]:
            insert(key)
    n = len(jobs)
    assert all(len(d['keys']) < 2*a for d in blocks)
    assert all(d['charge'] <= (2*a-1)*(b-1) for d in all_blocks)
    assert a*len(all_blocks) <= 2*n
    assert edges == fringe + sum(d['charge'] for d in all_blocks)
    assert edges == sum(arc(e, f) for e in jobs for f in jobs)
    assert edges <= 4*a*n + 4*b*n
    return None


def ordered_detector(jobs, t):
    """Simple O(n^3 log n) exact threshold detector for comparison."""
    rs = sorted({r for _, r, _ in jobs})
    for x in rs:
        for q in rs:
            if x > q:
                continue
            A = sorted((i for i, (_, r, _) in enumerate(jobs) if x <= r <= q),
                       key=lambda i: jobs[i][2], reverse=True)[:t]
            if len(A) < t:
                continue
            y = min(jobs[i][2] for i in A)
            B = [i for i, (l, r, w) in enumerate(jobs) if l < x and r > q and w < y][:t]
            if len(B) == t:
                assert all(arc(jobs[i], jobs[j]) for i in A for j in B)
                return tuple(A), tuple(B)
    return None


def brute_ordered(jobs, t):
    for A in combinations(range(len(jobs)), t):
        if sum(all(arc(jobs[i], f) for i in A) for f in jobs) >= t:
            return True
    return False


def main():
    es = list(combinations(range(12), 2))
    count = 0
    for e, f in product(es, repeat=2):
        assert split_cross(e, f) == literal_cross(e, f)
        count += 1
    rng = Random(20261205)
    cases = 0
    sparse = 0
    witnesses = 0
    detectors = 0
    normalization_pairs = 0
    for n in range(1, 45):
        for rep in range(30):
            # Include equal endpoints, touching, equal weights and repeated triples.
            jobs = [(*sorted(rng.sample(range(1, max(3, n//2+2)), 2)), rng.randrange(1, max(2, n//3+1))) for _ in range(n)]
            shifted = normalize(jobs)
            for i, j in product(range(n), repeat=2):
                assert arc(jobs[i], jobs[j]) == arc(shifted[i], shifted[j])
                normalization_pairs += 1
            for a, b in [(1, 1), (2, 2), (3, 5), (5, 3), (2, 6), (7, 7), (n+1, 2)]:
                ans = sweep(jobs, a, b)
                sparse += ans is None
                witnesses += ans is not None
                cases += 1
            if n <= 14:
                for t in range(1, min(n, 4)+1):
                    assert (ordered_detector(jobs, t) is not None) == brute_ordered(jobs, t)
                    detectors += 1
    print(f'PASS split pairs={count}; tie-safe directed pairs={normalization_pairs}; '
          f'sweep cases={cases} sparse={sparse} witnessed={witnesses}; exact detector cases={detectors}')

if __name__ == '__main__':
    main()
