"""Independent exact screewidth verifier, unrestricted tree-cut trees.
Run with Python 3.10+: python exact_treecut_agent5.py [--larger]
Uses bit masks and O(3^N) arithmetic operations per feasibility threshold.
"""
from itertools import combinations, product
import sys


def rook(m, n):
    cells = list(product(range(m), range(n)))
    return [sum(1 << j for j, (r, c) in enumerate(cells)
                if i != j and (r == a or c == b))
            for i, (a, b) in enumerate(cells)]


def triangular(n):
    pairs = list(combinations(range(n), 2))
    return [sum(1 << j for j, v in enumerate(pairs)
                if i != j and set(u) & set(v))
            for i, u in enumerate(pairs)]


def submasks(mask):
    s = mask
    while s:
        yield s
        s = (s - 1) & mask


def prepare(adj):
    N = len(adj)
    V = (1 << N) - 1
    cut = [0] * (V + 1)
    size = [0] * (V + 1)
    for U in range(1, V + 1):
        bit = U & -U
        v = bit.bit_length() - 1
        R = U ^ bit
        size[U] = size[R] + 1
        cut[U] = cut[R] + adj[v].bit_count() - 2 * (adj[v] & R).bit_count()
    return V, cut, size


def cross(cut, A, B):
    assert not A & B
    return (cut[A] + cut[B] - cut[A | B]) // 2


def feasible_treecut(adj, w, prepared=None):
    """Decide exact feasibility, including nonstar trees and empty bags."""
    V, cut, size = prepared or prepare(adj)
    inf = V + 1
    good = bytearray(V + 1)
    partition = [inf] * (V + 1)
    partition[0] = 0
    for U in range(1, V + 1):
        bit = U & -U
        rest = U ^ bit
        # Minimum cross-edge cost of a partition into >=2 proper good blocks.
        p = inf
        for T in submasks(rest):
            C = U ^ T
            if good[C] and partition[T] <= w:
                p = min(p, partition[T] + cross(cut, C, T))
        if cut[U] <= w:
            # Empty root bag with >=2 children.
            ok = p + cut[U] <= w
            if not ok:
                for B in submasks(U):
                    R = U ^ B
                    if size[B] + partition[R] + cross(cut, R, V ^ U) <= w:
                        ok = True
                        break
            if ok:
                good[U] = 1
        partition[U] = 0 if good[U] else p
    return bool(good[V])


def components(adj, U):
    while U:
        C = U & -U
        pending = C
        U ^= C
        while pending:
            v = pending & -pending
            pending ^= v
            add = adj[v.bit_length() - 1] & U
            pending |= add
            C |= add
            U ^= add
        yield C


def exact_star_and_safe(adj, cap):
    V, cut, size = prepare(adj)
    n = len(adj)
    # Minimum boundary among ALL containing smaller sides.
    mincut = [cut[U] if size[U] <= n // 2 else 10**9 for U in range(V + 1)]
    for j in range(n):
        b = 1 << j
        for U in range(V + 1):
            if not U & b:
                mincut[U] = min(mincut[U], mincut[U | b])
    star = n
    min_avoid = [n + 1] * (cap + 1)
    for X in range(V + 1):
        C = list(components(adj, X))
        star = min(star, max([n - size[X]] + [max(size[Y], cut[Y]) for Y in C]))
        need = 1 + max([0] + [mincut[Y] for Y in C])
        if need <= cap:
            min_avoid[need] = min(min_avoid[need], n - size[X])
    safe = 0
    h = n + 1
    for r in range(1, cap + 1):
        h = min(h, min_avoid[r])
        if h >= r:
            safe = r
    return star, safe


def exact_treecut(adj):
    P = prepare(adj)
    lo, hi = 0, len(adj)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if feasible_treecut(adj, mid, P):
            hi = mid
        else:
            lo = mid
    return hi


def main():
    rectangles = [(2, 2), (2, 3), (2, 4), (2, 5), (2, 6), (3, 3), (3, 4)]
    for m, n in rectangles:
        adj = rook(m, n)
        a, b = exact_star_and_safe(adj, (m - 1) * n)
        c = exact_treecut(adj)
        assert a == b == c, (m, n, a, b, c)
        print(f'rook {m}x{n}: star={a}, safe={b}, unrestricted={c}', flush=True)
    for n in range(3, 6):
        adj = triangular(n)
        a, b = exact_star_and_safe(adj, len(adj))
        c = exact_treecut(adj)
        assert a == b == c, (n, a, b, c)
        print(f'J({n},2): star={a}, safe={b}, unrestricted={c}', flush=True)
    if '--larger' in sys.argv:
        for name, adj, cap in [('rook 4x4', rook(4, 4), 12),
                               ('J(6,2)', triangular(6), 15)]:
            a, b = exact_star_and_safe(adj, cap)
            P = prepare(adj)
            assert a == b and feasible_treecut(adj, a, P) and not feasible_treecut(adj, a-1, P)
            print(f'{name}: star={a}, safe={b}, unrestricted={a}', flush=True)


if __name__ == '__main__':
    main()
