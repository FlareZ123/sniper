#!/usr/bin/env python3
"""Exact finite obstruction to the two dense twin-only resolution shapes.
Run: python3 twin_only25.py (standard library only).
Masks encode columns of V or A=V-I; bit j is row j.
"""
from itertools import combinations

N, T = 25, 10
FULL = (1 << N) - 1


def shape(kind):
    edges = list(combinations(range(5), 2))
    if kind:
        edges.remove((0, 1))
        edges.remove((2, 3))
        edges.extend([(0, 2), (1, 3)])
    return edges


def census(edges):
    # Column types: two disjoint twin edges and the singleton at the
    # unique uncovered block. Twin edge e has labels 2e,2e+1.
    types, masks = [], []
    for e, f in combinations(range(T), 2):
        used = set(edges[e] + edges[f])
        if len(used) != 4:
            continue
        s = 10 - sum(used)
        types.append((e, f, T + s))
        masks.append((3 << (2*e)) | (3 << (2*f)) | (1 << (20+s)))
    P = len(types)
    allowed = [[p for p, pat in enumerate(types) if t in pat]
               for t in range(15)]
    # For a twin hole h, the partner column K_h consists of h plus a
    # full column-type mask excluding the pair of h.
    candidates = [[m | (1 << h) for m in masks
                   if not (m & (3 << (2*(h//2))))] for h in range(2)]
    mult = [0]*P
    counts = [0]*15
    assign = [-1]*N
    totals = [0, 0, 0, 0]  # multiplicity vectors, assignments, first/second passes

    def cover(a, h):
        target = FULL ^ (1 << h)
        for sel in candidates[h]:
            seen = 0
            while sel:
                bit = sel & -sel
                sel ^= bit
                col = a[bit.bit_length()-1]
                if col & (seen | (1 << h)):
                    break
                seen |= col
            else:
                if seen == target:
                    return True
        return False

    def columns(todo):
        if not todo:
            assert not any(mult)
            totals[1] += 1
            v = [masks[p] for p in assign]
            assert all(v[j] & (1 << j) for j in range(N))
            a = [v[j] ^ (1 << j) for j in range(N)]
            if cover(a, 0):
                totals[2] += 1
                if cover(a, 1):
                    totals[3] += 1
            return
        opts = {}
        for t in todo:
            avail = [p for p in allowed[t] if mult[p]]
            opts[t] = list(combinations(avail, 2)) if t < T else [(p,) for p in avail]
        t = min(todo, key=lambda x: (len(opts[x]), x))
        for ps in opts[t]:
            for p in ps:
                mult[p] -= 1
            if t < T:
                assign[2*t], assign[2*t+1] = ps
            else:
                assign[20+t-T] = ps[0]
            columns([u for u in todo if u != t])
            for p in ps:
                mult[p] += 1

    def multiplicities(p, left):
        if p == P:
            if left == 0 and all(x == 5 for x in counts):
                totals[0] += 1
                columns(list(range(15)))
            return
        pat = types[p]
        for d in range(3):
            if d > left or any(counts[t]+d > 5 for t in pat):
                continue
            mult[p] = d
            for t in pat:
                counts[t] += d
            if (left-d <= 2*(P-p-1) and
                    all(counts[t]+2*sum(q > p for q in allowed[t]) >= 5
                        for t in range(15))):
                multiplicities(p+1, left-d)
            for t in pat:
                counts[t] -= d

    multiplicities(0, N)
    return P, totals


if __name__ == '__main__':
    expected = [(15, [6, 720, 0, 0]), (17, [48, 14428, 219, 0])]
    for kind in range(2):
        out = census(shape(kind))
        print(kind, out, flush=True)
        assert out == expected[kind]
    print('Both shapes excluded: no assignment passes both twin holes.')
