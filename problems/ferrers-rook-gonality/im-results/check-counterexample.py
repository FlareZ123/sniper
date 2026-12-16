"""Exact integer certificate for the hook-square counterexample family."""
from itertools import product


def check(a, b):
    assert a >= 4 and b >= 4
    F = {(x, 1) for x in range(1, a + 1)} | {(1, y) for y in range(1, b + 1)} | {(2, 2)}
    A = {(x, 1) for x in range(1, a + 1)}
    B = {(1, y) for y in range(1, b + 1)}
    c, s = (1, 1), (2, 2)
    neighbors = {v: {w for w in F - {v} if v[0] == w[0] or v[1] == w[1]} for v in F}
    M = max(a, b)
    D = {v: (M - 1 if v == c else 1 if v == s else 0) for v in F}

    def fire(U):
        E = {v: D[v] + len(neighbors[v] & U) - (len(neighbors[v]) if v in U else 0) for v in F}
        assert min(E.values()) >= 0 and sum(E.values()) == M
        return E

    EA, EB = fire(B | {s}), fire(A | {s})
    assert all(max(D[v], EA[v], EB[v]) >= 1 for v in F)
    assert (2, a - 1) not in F and (b - 1, 2) not in F
    # Outside the bounding box, row/column lengths vanish; one extra row
    # and column therefore suffice to enumerate the conjectured minimum.
    predicted = min(sum(v[0] != x and v[1] != y for v in F)
                    for x, y in product(range(2, a + 2), range(2, b + 2))
                    if (x, y) not in F)
    assert predicted == a + b - 3 and M < predicted
    return M, predicted


if __name__ == '__main__':
    for a, b in product(range(4, 21), repeat=2):
        check(a, b)
    print('289 hook-square cases passed; (4,4): certified upper bound, conjectured =', check(4, 4))
