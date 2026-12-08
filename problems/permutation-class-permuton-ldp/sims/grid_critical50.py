#!/usr/bin/env python3
"""Finite regression for canonical geometric-word duplication and run coding.
All enumerations are exact; finite checks do not prove the asymptotic results.
"""
from collections import Counter
from itertools import product, combinations, groupby
import argparse


def encode(word, cells, cs, rs):
    n = len(word)
    xorder = sorted(range(n), key=lambda i: (cells[word[i]][0], cs[cells[word[i]][0]] * i))
    yorder = sorted(range(n), key=lambda i: (cells[word[i]][1], rs[cells[word[i]][1]] * i))
    yrank = [0] * n
    for r, i in enumerate(yorder):
        yrank[i] = r
    perm = tuple(yrank[i] for i in xorder)
    cols = Counter(cells[a][0] for a in word)
    rows = Counter(cells[a][1] for a in word)
    gridkey = tuple(-cols[i] for i in range(len(cs))) + tuple(-rows[j] for j in range(len(rs)))
    return perm, gridkey


def canonical(n, cells, cs, rs):
    result = {}
    for w in product(range(len(cells)), repeat=n):
        p, g = encode(w, cells, cs, rs)
        key = (g, w)
        if p not in result or key < result[p]:
            result[p] = key
    return {p: w for p, (_, w) in result.items()}


def rank_pattern(p):
    r = {x: i for i, x in enumerate(sorted(p))}
    return tuple(r[x] for x in p)


def avoids(p, basis):
    return all(not any(rank_pattern(q) == b for q in combinations(p, len(b))) for b in basis)


def step(q, a, bad_words):
    return tuple(i + (i < len(b) and b[i] == a) for i, b in zip(q, bad_words))


def scan(w, bad_words):
    q = (0,) * len(bad_words)
    first = None
    for i, a in enumerate(w):
        q1 = step(q, a, bad_words)
        if q1 == q and first is None:
            first = i
        q = q1
    return all(i < len(b) for i, b in zip(q, bad_words)), first, q


def check_grid(cells, cs, rs, depth):
    cans = [canonical(n, cells, cs, rs) for n in range(depth + 1)]
    encodings = sum(len(cells) ** n for n in range(depth + 1))
    ncanonical = sum(len(x) for x in cans)
    ndups = 0
    for n in range(depth):
        for w in cans[n].values():
            for i, a in enumerate(w):
                v = w[:i] + (a, a) + w[i+1:]
                p, _ = encode(v, cells, cs, rs)
                assert cans[n+1][p] == v, (cells, cs, rs, w, v, p, cans[n+1][p])
                ndups += 1
    ninjections = 0
    for basis in [((0,2,1),), ((2,1,0),), ((1,0,3,2), (2,1,0))]:
        bad = tuple(w for b in basis for w in product(range(len(cells)), repeat=len(b))
                    if encode(w, cells, cs, rs)[0] == b)
        for n in range(depth + 1):
            seen = set()
            for p, w in cans[n].items():
                accepted, first, q = scan(w, bad)
                assert accepted == avoids(p, basis)
                if not accepted or first is None or n+1 > depth:
                    continue
                v = w[:first] + (w[first],) + w[first:]
                accept1, first1, q1 = scan(v, bad)
                assert accept1 and first1 == first and q1 == q
                assert v[:first] + v[first+1:] == w
                p1, _ = encode(v, cells, cs, rs)
                assert cans[n+1][p1] == v
                assert p1 not in seen
                seen.add(p1)
                ninjections += 1
    return encodings, ncanonical, ndups, ninjections


def runs(w):
    return [(a, sum(1 for _ in g)) for a, g in groupby(w)]


def inflate_word(rr, B, selected):
    selected = set(selected)
    return tuple(a for j, (a, l) in enumerate(rr) for _ in range(l + B*(j in selected)))


def check_run_amplification(depth):
    count = 0
    for B in (1, 2, 3):
        for n in range(depth + 1):
            for w in product(range(3), repeat=n):
                rr = runs(w)
                if any(l > B for _, l in rr):
                    continue
                t = len(rr) // 2
                seen = set()
                for choices in product(range(2), repeat=t):
                    selected = [2*i + c for i, c in enumerate(choices)]
                    v = inflate_word(rr, B, selected)
                    r2 = runs(v)
                    assert len(v) == n + B*t
                    decoded = tuple(a for a, l in r2 for _ in range(l-B if l>B else l))
                    chosen = [i for i, (_, l) in enumerate(r2) if l>B]
                    assert decoded == w and chosen == selected
                    assert v not in seen
                    seen.add(v)
                    count += 1
                assert len(seen) == 2**t
    return count


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--depth', type=int, default=7)
    ap.add_argument('--run-depth', type=int, default=8)
    ap.add_argument('--mask-start', type=int, default=1)
    ap.add_argument('--mask-end', type=int, default=15)
    args = ap.parse_args()
    total = [0,0,0,0]
    allcells = [(i,j) for i in range(2) for j in range(2)]
    grids = 0
    for mask in range(args.mask_start,args.mask_end+1):
        cells = tuple(a for i, a in enumerate(allcells) if mask & (1 << i))
        for cs in product((-1,1), repeat=2):
            for rs in product((-1,1), repeat=2):
                result = check_grid(cells, cs, rs, args.depth)
                total = [x+y for x,y in zip(total,result)]
                grids += 1
        print('mask', mask, 'cumulative', total, flush=True)
    print('grids, all word encodings, canonical permutations, duplicate tests, class-injection tests:', grids, *total)
    if args.run_depth >= 0:
        print('bounded-run code round trips:', check_run_amplification(args.run_depth))
    print('PASS')


if __name__ == '__main__':
    main()
