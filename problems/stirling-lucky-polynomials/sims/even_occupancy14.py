"""Exact parity-adaptive obstruction for the common-word occupancy bound."""
from functools import lru_cache
from collections import defaultdict
from math import factorial


def moves(c):
    n = len(c)
    q = [0]
    for x in c:
        q.append(max(0, q[-1] + x - 1))
    q.extend(range(q[-1] - 1, -1, -1))
    h = max((i for i in range(1, n + 1) if c[i - 1] == 1), default=0)
    for j in range(1, n + 1):
        if (j == h and c[j - 1] == 1) or (j > h and c[j - 1] == 2):
            b = next(i for i in range(j, len(q)) if q[i] == 0)
            yield b - j, j, c[:j - 1] + (c[j - 1] - 1,) + c[j:]


def parity(d):
    return 0 if d == 0 else 1 if d % 2 else 2


@lru_cache(None)
def relaxed(c, w):
    if not w:
        return int(not any(c))
    v = defaultdict(int)
    for d, _, t in moves(c):
        if parity(d) == w[0]:
            v[d] += relaxed(t, w[1:])
    return max(v.values(), default=0)


@lru_cache(None)
def exact(c):
    if not any(c):
        return {(): 1}
    v = defaultdict(int)
    for d, _, t in moves(c):
        for w, m in exact(t).items():
            v[(d,) + w] += m
    return dict(v)


def main():
    c = (2, 1, 2, 0, 0, 2, 2, 2)
    w = (1, 2, 1, 1, 0, 1, 0, 1, 0, 1, 0)
    e = 0
    for x in c:
        e = max(0, e + x - 1)
    p = sum(c) - e
    assert (e, p) == (3, 8)
    assert relaxed(c, w) == 30
    true = exact(c)
    cap = factorial((p + 1) // 2)
    assert max(true.values()) == cap == 24
    assert max(m for d, m in true.items() if tuple(map(parity, d)) == w) == cap
    children = {}
    for d, j, t in moves(c):
        if parity(d) == w[0]:
            children[d, j] = relaxed(t, w[1:])
        if d == 3:
            a = {s: m for s, m in exact(t).items() if tuple(map(parity, s)) == w[1:]}
            print(j, sorted(a.items()))
            if j == 2:
                assert a == {(4, 3, 1, 0, 1, 0, 1, 0, 1, 0): 24}
            elif j == 8:
                assert a == {
                    (2, 3, 3, 0, 1, 0, 1, 0, 1, 0): 6,
                    (2, 3, 1, 0, 3, 0, 1, 0, 1, 0): 4,
                    (2, 3, 1, 0, 1, 0, 3, 0, 1, 0): 2,
                }
            else:
                raise AssertionError("unexpected first child")
    assert children == {(3, 2): 24, (5, 6): 0, (3, 8): 6}
    print("PASS: relaxed=30, exact=24, cap=24", children)


if __name__ == "__main__":
    main()
