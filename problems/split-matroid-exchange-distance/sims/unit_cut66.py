#!/usr/bin/env python3
"""Finite regression for the analytic unit-defect cut preparation theorem.
Enumerate all rank-three sparse-paving forbidden-triple packings on six
labels and all unordered tuples of 1--3 bases. The tests are finite evidence,
not the proof of the unbounded theorem. Also check two explicit cut fixtures.
"""
from collections import Counter, deque
from itertools import combinations, combinations_with_replacement


def mask(xs):
    return sum(1 << x for x in xs)


def bits(x):
    while x:
        y = x & -x
        yield y
        x -= y


def sparse_packings(triples, start=0, bad=()):
    yield frozenset(bad)
    for i in range(start, len(triples)):
        t = triples[i]
        if all((t & f).bit_count() <= 1 for f in bad):
            yield from sparse_packings(triples, i + 1, bad + (t,))


def counts(rows, m):
    return tuple(sum(bool(row & (1 << x)) for row in rows) for x in range(m))


def neighbors(rows, bad):
    for i, j in combinations(range(len(rows)), 2):
        for a in bits(rows[i] & ~rows[j]):
            for b in bits(rows[j] & ~rows[i]):
                u = rows[i] ^ a ^ b
                v = rows[j] ^ a ^ b
                if u not in bad and v not in bad:
                    rr = list(rows)
                    rr[i], rr[j] = u, v
                    yield tuple(rr)


def ready(rows, bad, a, b):
    aa, bb = 1 << a, 1 << b
    return any(r & aa and not r & bb and (r ^ aa ^ bb) not in bad for r in rows)


def exhaustive():
    m = 6
    triples = tuple(mask(x) for x in combinations(range(m), 3))
    packs = instances = exclusive = cooccur = prepared = 0
    for bad in sparse_packings(triples):
        packs += 1
        bases = tuple(t for t in triples if t not in bad)
        for n in range(1, 4):
            rows_to_counts = [(r, counts(r, m)) for r in combinations_with_replacement(bases, n)]
            possible = {c for _, c in rows_to_counts}
            for rows, c in rows_to_counts:
                for a in range(m):
                    if not c[a]:
                        continue
                    for b in range(m):
                        if a == b or c[b] == n:
                            continue
                        has_exclusive = any((r >> a & 1) and not (r >> b & 1) for r in rows)
                        # Exclusive-row lemma has no multiplicity restriction.
                        # General lemma assumes max two and incoming count <=1.
                        if not has_exclusive and not (max(c) <= 2 and c[b] <= 1):
                            continue
                        target = list(c)
                        target[a] -= 1
                        target[b] += 1
                        if tuple(target) not in possible:
                            continue
                        instances += 1
                        exclusive += has_exclusive
                        cooccur += not has_exclusive
                        if ready(rows, bad, a, b):
                            continue
                        prepared += 1
                        assert any(ready(rr, bad, a, b) for rr in neighbors(rows, bad)), (rows, bad, a, b)
    print(f"PASS packings={packs} feasible_one_sided={instances} exclusive={exclusive} cooccur={cooccur} need_preparation={prepared}")


def fixture():
    # Sharp unit-cut cost: all 12 labels distinct, both direct replacements bad.
    a, b, p, q, r, s, t, u, v, w, x, y = range(12)
    X = tuple(map(mask, ((a,p,q),(r,s,t),(b,u,v),(w,x,y))))
    Y = tuple(map(mask, ((b,p,r),(q,s,t),(a,u,w),(v,x,y))))
    bad = frozenset(map(mask, ((b,p,q),(a,u,v))))
    assert all(row not in bad for row in X + Y)
    target = counts(Y[:2], 12)
    seen = {X}
    frontier = {X}
    sizes, hits = [], []
    for depth in range(1, 4):
        nxt = {rr for rr0 in frontier for rr in neighbors(rr0, bad)} - seen
        seen |= nxt
        frontier = nxt
        sizes.append(len(nxt))
        hits.append(sum(counts(rr[:2], 12) == target for rr in nxt))
    assert hits[0] == hits[1] == 0 and hits[2] > 0
    print(f"PASS sharp_cut_layers={sizes} hits={hits}")

    # Three double labels: every occurrence matching is connected by unique arcs.
    e, f, g = 0, 1, 2
    u = lambda i: i + 2
    X = tuple(map(mask, ((e,u(1),u(2)),(e,u(3),u(4)),(f,u(5),u(6)),
                         (f,u(7),u(8)),(g,u(9),u(10)),(g,u(11),u(12)))))
    Y = tuple(map(mask, ((f,u(3),u(8)),(e,u(5),u(6)),(e,u(1),u(4)),
                         (g,u(9),u(2)),(f,u(11),u(12)),(g,u(7),u(10)))))
    bad = frozenset(map(mask, ((e,u(1),u(8)),(f,u(7),u(2)))))
    assert counts(X, 15) == counts(Y, 15)
    assert all(row not in bad for row in X+Y)
    d = sum((x & ~y).bit_count() for x, y in zip(X, Y))
    assert d == 16
    # Find unique-label connected components, independent of repeat matching.
    edges = [set() for _ in X]
    for z in range(3, 15):
        i = next(i for i, r in enumerate(X) if r >> z & 1)
        j = next(j for j, r in enumerate(Y) if r >> z & 1)
        edges[i].add(j); edges[j].add(i)
    reach, q = {0}, deque([0])
    while q:
        i = q.popleft()
        for j in edges[i] - reach:
            reach.add(j); q.append(j)
    assert len(reach) == 6
    cs, ct = counts(X[:3], 15), counts(Y[:3], 15)
    assert sum(max(x-y,0) for x,y in zip(cs,ct)) == 1
    assert sum(v >= 2 for v in ct) == sum(v >= 2 for v in counts(Y[3:],15)) == 1
    rows = list(X)
    for i,j,x,y in [(0,1,u(1),u(3)),(3,4,u(7),u(9)),(0,3,u(2),u(8))]:
        aa,bb=1<<x,1<<y
        assert rows[i]&aa and not rows[j]&aa and rows[j]&bb and not rows[i]&bb
        rows[i] ^= aa ^ bb; rows[j] ^= aa ^ bb
        assert rows[i] not in bad and rows[j] not in bad
    assert counts(rows[:3],15)==ct
    print(f"PASS connected_three_double_example W={d} cut_cost=3")


if __name__ == '__main__':
    fixture()
    exhaustive()
