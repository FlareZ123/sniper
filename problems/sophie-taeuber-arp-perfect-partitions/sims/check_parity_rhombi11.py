"""Exact small lozenge-hexagon diagnostics for parity contraction.

Enumerates every perfect matching of the elementary triangles in each test
hexagon, then checks the two allowed interior vertex patterns. This is a
finite diagnostic of the geometric theorem, not an exhaustive integer-side
partition search and not a substitute for the general proof.
"""
from collections import defaultdict
from itertools import combinations


def inside(p, a, b, c):
    x, y = p
    return -c <= x <= a and 0 <= y <= b+c and 0 <= x+y <= a+b


def boundary(p, a, b, c):
    x, y = p
    return x in (-c, a) or y in (0, b+c) or x+y in (0, a+b)


def length2(p, q):
    x, y = p[0]-q[0], p[1]-q[1]
    return x*x + x*y + y*y


def rhombus_type(t):
    # The endpoints of the long diagonal are the acute corners. The short
    # diagonal is the missing undirected side direction.
    diag = next((p, q) for p, q in combinations(sorted(t), 2)
                if length2(p, q) == 3)
    p, q = sorted(t-set(diag))
    return q[0]-p[0], q[1]-p[1]


def acute(p, t):
    return any(length2(p, q) == 3 for q in t)


def tilings(a, b, c):
    triangles = []
    for x in range(-c, a):
        for y in range(b+c):
            for t in (((x, y), (x+1, y), (x, y+1)),
                      ((x+1, y), (x, y+1), (x+1, y+1))):
                if all(inside(p, a, b, c) for p in t):
                    triangles.append(frozenset(t))
    assert len(triangles) == 2*(a*b+b*c+c*a)
    incidence = defaultdict(list)
    for i, t in enumerate(triangles):
        for p, q in combinations(sorted(t), 2):
            incidence[p, q].append(i)
    neighbors = defaultdict(list)
    for ids in incidence.values():
        if len(ids) == 2:
            i, j = ids
            neighbors[i].append(j)
            neighbors[j].append(i)
    def visit(remaining, chosen):
        if not remaining:
            yield chosen
            return
        i = min(remaining, key=lambda x: (sum(j in remaining for j in neighbors[x]), x))
        for j in neighbors[i]:
            if j in remaining:
                yield from visit(remaining-{i, j}, chosen+[triangles[i] | triangles[j]])
    yield from visit(set(range(len(triangles))), [])


def admissible(ls, a, b, c):
    at = defaultdict(list)
    types = [rhombus_type(t) for t in ls]
    counts = {d: types.count(d) for d in ((1, 0), (0, 1), (1, -1))}
    # The missing e1 direction has bc cells; missing e2 has ca; missing e3 has ab.
    assert counts == {(1, 0): b*c, (0, 1): c*a, (1, -1): a*b}
    for i, t in enumerate(ls):
        for p in t:
            at[p].append(i)
    for p, ids in at.items():
        if boundary(p, a, b, c):
            continue
        if len(ids) == 3:
            if any(acute(p, ls[i]) for i in ids):
                return False
        elif len(ids) == 4:
            if len({types[i] for i in ids}) != 1:
                return False
            assert sum(acute(p, ls[i]) for i in ids) == 2
        else:
            return False
    # Every mixed-orientation shared unit edge must end on the boundary.
    edges = defaultdict(list)
    for i, t in enumerate(ls):
        # Exclude short diagonal: both endpoints are obtuse in the rhombus.
        for p, q in combinations(sorted(t), 2):
            if length2(p, q) == 1 and (acute(p,t) or acute(q,t)):
                edges[p,q].append(i)
    for (p,q), ids in edges.items():
        if len(ids) == 2 and types[ids[0]] != types[ids[1]]:
            assert boundary(p,a,b,c) or boundary(q,a,b,c)
    return True


def main():
    shapes = {(a,b,0) for a in range(2,9,2) for b in range(2,a+1,2)}
    shapes |= {(a,1,1) for a in range(1,17)}
    shapes |= {(3,3,1),(3,3,3),(5,3,1),(2,2,2),(4,2,2),(4,4,2),(6,2,2)}
    total = allowed = 0
    for a,b,c in sorted(shapes):
        n = g = 0
        for ls in tilings(a,b,c):
            n += 1
            g += admissible(ls,a,b,c)
        assert n > 0
        if c == 0:
            assert n == g == 1
        elif b == c == 1:
            assert n == a+1
            assert g == (2 if a == 1 else 1 if a == 2 else 0)
        else:
            assert g == 0
        total += n
        allowed += g
        print(f"{a},{b},{c}: {n} tilings, {g} locally admissible")
    print(f"PASS {len(shapes)} boxes, {total} exhaustive tilings, {allowed} locally admissible")


if __name__ == '__main__':
    main()
