#!/usr/bin/env python3
"""Recognition of thick matroid-polarity graphs and literal forcing diagnostics."""
import argparse
import itertools
import random


def bit_indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def connected(rows):
    if not rows:
        return False
    seen = 1
    todo = 1
    while todo:
        v = (todo & -todo).bit_length() - 1
        todo ^= 1 << v
        new = rows[v] & ~seen
        seen |= new
        todo |= new
    return seen == (1 << len(rows)) - 1


def twin_quotient(rows):
    n = len(rows)
    classes = []
    unused = (1 << n) - 1
    while unused:
        u = (unused & -unused).bit_length() - 1
        cls = [v for v in bit_indices(unused)
               if not ((rows[u] ^ rows[v]) & ~((1 << u) | (1 << v)))]
        classes.append(cls)
        for v in cls:
            unused ^= 1 << v
    if any(len(cls) < 2 for cls in classes):
        return None
    mat = []
    for i, cls in enumerate(classes):
        u = cls[0]
        mat.append(sum((1 << j) for j, cj in enumerate(classes)
                       if rows[u] & (1 << (cj[1] if i == j else cj[0]))))
    return classes, mat


def recognize(rows):
    """Return (classes, row-supports, rank, independent basis labels), or None."""
    if len(rows) < 2 or not connected(rows):
        return None
    quotient = twin_quotient(rows)
    if quotient is None:
        return None
    classes, mat = quotient
    k = len(mat)
    all_points = (1 << k) - 1
    if any(not a for a in mat):
        return None
    for i, a in enumerate(mat):
        for b in mat[i + 1:]:
            if a & b in (a, b):
                return None
            overlap = a & b
            if not overlap:
                continue
            union = a | b
            intersection = overlap
            for c in mat:
                if c & ~union == 0:
                    intersection &= c
                    if not intersection:
                        break
            if intersection:
                return None
    # Greedy basis in the matroid with the displayed hyperplanes:
    # closure is intersection of all hyperplanes containing the current set.
    basis = 0
    for i in range(k):
        bit = 1 << i
        if any(c & bit and not (c & basis) for c in mat):
            basis |= bit
    return classes, mat, basis.bit_count(), basis


def literal_round(rows, white, psd=False):
    if not white:
        return 0
    if not psd:
        components = [white]
    else:
        components = []
        unseen = white
        while unseen:
            comp = unseen & -unseen
            todo = comp
            while todo:
                b = todo & -todo
                todo ^= b
                v = b.bit_length() - 1
                new = rows[v] & white & ~comp
                comp |= new
                todo |= new
            components.append(comp)
            unseen ^= comp
    blue = ((1 << len(rows)) - 1) ^ white
    result = 0
    for v in bit_indices(blue):
        for comp in components:
            hit = rows[v] & comp
            if hit and hit & (hit - 1) == 0:
                result |= hit
    return result


def literal_time(rows, psd=False):
    """True iff no nonempty successful white set takes multiple rounds."""
    for white in range(1, 1 << len(rows)):
        hit = literal_round(rows, white, psd)
        if hit == white or not hit:
            continue
        rem = white ^ hit
        while rem:
            hit = literal_round(rows, rem, psd)
            if not hit:
                break
            rem ^= hit
        if not rem:
            return False
    return True


def simultaneous_fast(rows, rec):
    """On a recognized standard-fast graph, both rules iff this returns True."""
    if rec is None:
        return False
    classes, mat, rank, basis = rec
    return rank <= 2 and all(len(c) == 2 or (mat[i] >> i) & 1
                             for i, c in enumerate(classes))


def slow_psd_triple(rows):
    for ids in itertools.combinations(range(len(rows)), 3):
        w = sum(1 << x for x in ids)
        hit = literal_round(rows, w, True)
        if not hit or hit == w:
            continue
        rem = w ^ hit
        while rem:
            hit = literal_round(rows, rem, True)
            if not hit:
                break
            rem ^= hit
        if not rem:
            return ids
    return None


def blowup(mat, sizes):
    lab = [i for i, count in enumerate(sizes) for _ in range(count)]
    return [sum(1 << j for j, y in enumerate(lab)
                if i != j and (mat[x] >> y) & 1) for i, x in enumerate(lab)]


def symmetric_matrices(k):
    pairs = [(i, j) for i in range(k) for j in range(i, k)]
    for mask in range(1 << len(pairs)):
        mat = [0] * k
        for i, (a, b) in enumerate(pairs):
            if mask >> i & 1:
                mat[a] |= 1 << b
                mat[b] |= 1 << a
        yield mat


def projective(q, d):
    pts = [p for p in itertools.product(range(q), repeat=d)
           if any(p) and next(x for x in p if x) == 1]
    return [sum(1 << j for j, y in enumerate(pts)
                if sum(a*b for a, b in zip(x, y)) % q) for x in pts]


def check(rows):
    rec = recognize(rows)
    got = rec is not None
    assert got == literal_time(rows), (rows, rec)
    if got:
        both = simultaneous_fast(rows, rec)
        assert both == literal_time(rows, True), (rows, rec, both)
        if not both:
            assert slow_psd_triple(rows) is not None, rows
    return got


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--atlas', action='store_true')
    args = parser.parse_args()
    counts = [0, 0]
    for k in range(1, 5):
        for mat in symmetric_matrices(k):
            rows = blowup(mat, [2] * k)
            if connected(rows):
                counts[0] += 1
                counts[1] += check(rows)
    print('symmetric thick blowups', counts)
    rng = random.Random(20261202)
    counts = [0, 0]
    for _ in range(400):
        k = rng.randint(1, 5)
        mat = [0]*k
        for i in range(k):
            for j in range(i, k):
                if rng.randrange(2):
                    mat[i] |= 1 << j
                    mat[j] |= 1 << i
        sizes = [rng.randint(1, 3) for _ in range(k)]
        rows = blowup(mat, sizes)
        if len(rows) >= 2 and connected(rows):
            counts[0] += 1
            counts[1] += check(rows)
    print('mixed multiplicities', counts)
    if args.atlas:
        import networkx as nx
        counts = [0, 0]
        for g in nx.graph_atlas_g():
            if len(g) < 2 or not nx.is_connected(g):
                continue
            rows = [sum(1 << w for w in g[v]) for v in range(len(g))]
            counts[0] += 1
            counts[1] += check(rows)
        print('connected atlas', counts)
    for q, d in [(2, 3), (3, 3), (2, 4), (5, 3), (3, 4)]:
        mat = projective(q, d)
        rows = blowup(mat, [2] * len(mat))
        rec = recognize(rows)
        assert rec and rec[2] == d and not simultaneous_fast(rows, rec)
        assert slow_psd_triple(rows) is not None
        print('projective', q, d, len(rows), 'PASS')
    # Point-hyperplane nonincidence of two exchanged rank-two components.
    for m in range(3, 11):
        mat = [(sum(1 << (m+j) for j in range(m) if i != j)) for i in range(m)]
        mat += [(sum(1 << j for j in range(m) if i != j)) for i in range(m)]
        rows = blowup(mat, [2] * (2*m))
        rec = recognize(rows)
        assert rec and rec[2] == 4 and slow_psd_triple(rows) is not None
    print('exchanged rank-two examples 3..10 PASS')


if __name__ == '__main__':
    main()
