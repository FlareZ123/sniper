#!/usr/bin/env python3
"""Literal exact verifier for the finite two-star repair certificate.
Reads only the certificate table from the sibling Lean file; all rotation,
orientation, strategy, support and aggregation logic is independent.
"""
from ast import literal_eval
from itertools import permutations, product
from pathlib import Path
from collections import Counter


def cert_rows():
    p = Path(__file__).with_name('ArchdeaconFourCoreCritic.lean')
    s = p.read_text().split('def cert :', 1)[1].split('def validWeights', 1)[0]
    rows = [literal_eval(line.split('--')[0].strip().rstrip(',')[1:])
            for line in s.splitlines() if line.strip().startswith('#[')]
    assert len(rows) == 36
    for row in rows:
        assert len(row) == 3
        for weights in row:
            assert all(0 <= i < 36 and isinstance(w, int) and w >= 0
                       for i, w in weights)
            assert sum(w for _, w in weights) == 40
    return rows


def signs(rows, Q):
    result = []
    for i, v in enumerate(Q):
        a, b, c = Q[:i] + Q[i+1:]
        row = rows[v]
        pa, pb, pc = map(row.index, (a, b, c))
        sig = 1 if (pb-pa) % 4 < (pc-pa) % 4 else -1
        result.append((-1)**i * sig)
    return result


def L(q):
    a,b,c,d = q
    return ((a+b-c-d)//2, (a-b+c-d)//2, (a-b-c+d)//2)


def main():
    cert = cert_rows()
    choices = []
    for v in range(5):
        ns = [x for x in range(5) if x != v]
        choices.append([(ns[0],)+p for p in permutations(ns[1:])])
    strat = list(product((-2,0,2), (-2,0,2), (-1,1), (-1,1)))
    Q = [tuple(i for i in range(4) if i != j)+(4,) for j in range(4)]
    counts = Counter()
    patterns = set()
    planar = 0
    max_star_delta = -1000
    max_core_cost = -1000
    tested = 0
    for rows in product(*choices):
        tested += 1
        stars = [L(signs(rows, q)) for q in Q]
        sups = [sum(x != 0 for x in v) for v in stars]
        if sups[0] > 1 or sups[1] > 1 or sups[2:] != [3,3]:
            continue
        core = L(signs(rows, (0,1,2,3)))
        if not any(core):
            planar += 1
            continue
        assert sum(x != 0 for x in core) == 1
        i = next(i for i,z in enumerate(core) if z)
        code = 2*i + int(core[i] > 0)
        group = 6*code + choices[4].index(rows[4])
        # Signed permutations from the four-core edit map.
        a,b,c,d = stars
        M = ((-a[2],b[2],-c[0],d[0]),
             (a[1],b[0],-c[2],d[1]),
             (a[0],b[1],-c[1],d[2]))
        patterns.add((group,M))
        counts[group] += 1
        local = 0
        corecost = 0
        for r in range(3):
            for j,w in cert[group][r]:
                y = strat[j]
                local += w*sum(x+z != 0 for x,z in zip(M[r],y))
                corecost += w*(core[r]+sum(y) != 0)
        delta = local - 40*(sups[0]+sups[1]+2)
        assert delta <= 0, (rows, delta)
        assert corecost <= 40, (rows, corecost)
        max_star_delta = max(max_star_delta,delta)
        max_core_cost = max(max_core_cost,corecost)
    assert tested == 6**5
    assert len(counts) == 36 and sum(counts.values()) == 364
    assert planar == 122 and len(patterns) == 364
    print('literal rows:', tested, 'eligible:', sum(counts.values()),
          'planar excluded:', planar, 'distinct patterns:', len(patterns),
          'groups:', len(counts), 'max scaled star delta:', max_star_delta,
          'max scaled core cost:', max_core_cost)

if __name__ == '__main__':
    main()
