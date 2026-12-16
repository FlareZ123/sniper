"""Exact finite pair-mask certificate for sn(J(9,3)) >= 66.

No external dependencies. All arithmetic is integer. The proof manuscript
explains the four anchor orbits, component generation, and recurrence.
"""
from itertools import combinations as C
from functools import lru_cache
from collections import defaultdict, Counter

n = 9
T = list(C(range(n), 3))
P = {p: i for i, p in enumerate(C(range(n), 2))}
B = [sum(1 << P[p] for p in C(t, 2)) for t in T]
N, D = len(T), 3 * (n - 3)
A = [set(j for j in range(N) if i != j and B[i] & B[j])
     for i in range(N)]

groups = ["012 013 023 123", "278", "047", "245 246",
          "148 348", "056 058 068 568", "157 167 357 367"]
witness = [tuple(T.index(tuple(map(int, x))) for x in g.split())
           for g in groups]
seen = 0
for U in witness:
    mask = 0
    for i in U:
        mask |= B[i]
    assert not mask & seen
    seen |= mask
    assert D * len(U) - 2 * sum(j in A[i] for i, j in C(U, 2)) <= 66
assert sum(map(len, witness)) == 18

S = {(i,) for i in range(N)}
masks = {}
for s in range(1, 5):
    for U in S:
        e = sum(j in A[i] for i, j in C(U, 2))
        if D * s - 2 * e >= 66:
            continue
        b = 0
        for i in U:
            b |= B[i]
        if s == 4 and b.bit_count() == 6:
            assert len(set().union(*(set(T[i]) for i in U))) == 4
            continue
        assert b.bit_count() >= 2 * s
        if b not in masks or len(masks[b]) < s:
            masks[b] = U
    if s < 4:
        S = {tuple(sorted((*u, v))) for u in S
             for v in set.union(*(A[i] for i in u)).difference(u)}
counts = Counter((len(u), b.bit_count()) for b, u in masks.items())
assert counts == {(1, 3): 84, (2, 5): 756, (3, 6): 126,
                  (3, 7): 8820, (4, 8): 5670, (4, 9): 31500}
print("component counts:", sorted(counts.items()))
full = (1 << len(P)) - 1

def k4mask(v):
    return sum(1 << P[p] for p in C(v, 2))

anchors_list = [[(0, 1, 2, 3)],
                [(0, 1, 2, 3), (4, 5, 6, 7)],
                [(0, 1, 2, 3), (0, 4, 5, 6)],
                [(0, 1, 2, 3), (0, 4, 5, 6), (1, 4, 7, 8)]]
for anchors in anchors_list:
    R = full
    for v in anchors:
        b = k4mask(v)
        assert R & b == b
        R ^= b
    target = 19 - 4 * len(anchors)
    slack = R.bit_count() - 2 * target
    byedge = defaultdict(list)
    for b, u in masks.items():
        if b & R != b:
            continue
        w = len(u)
        cost = b.bit_count() - 2 * w
        if cost > slack:
            continue
        for i in range(len(P)):
            if (b >> i) & 1:
                byedge[i].append((b, w, cost))
    for i in byedge:
        byedge[i].sort(key=lambda x: (x[2], -x[1], x[0]))

    @lru_cache(None)
    def search(R, target):
        if target <= 0:
            return True
        slack = R.bit_count() - 2 * target
        if slack < 0:
            return False
        opts, edge = None, None
        for i in range(len(P)):
            if not (R >> i) & 1:
                continue
            here = [(b, w, cost) for b, w, cost in byedge[i]
                    if cost <= slack and b & R == b]
            if opts is None or len(here) < len(opts):
                opts, edge = here, i
                if not opts:
                    break
        for b, w, _ in opts:
            if search(R ^ b, target - w):
                return True
        return slack >= 1 and search(R ^ (1 << edge), target)

    result = search(R, target)
    print("anchors:", anchors, "feasible:", result,
          "states:", search.cache_info().misses)
    assert not result
print("PASS: exact 18-vertex avoidance maximum; sn=scw=66")
