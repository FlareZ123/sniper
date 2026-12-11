"""Literal audit and deterministic decoder for the full even<=2 class.
Run: python even_two108.py --mixed 8 --full 12
Uses exact integer carries and independent reverse history enumeration.
"""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from itertools import product
from odd_unit_deque108 import carries, profile


def literal(c):
    if not any(c):
        yield ()
        return
    q = carries(c)
    q += list(range(q[-1]-1, -1, -1))
    h = max((i for i, a in enumerate(c) if a == 1), default=-1)
    for j, a in enumerate(c):
        if not (a == 2 and j > h or a == 1 and j == h):
            continue
        b = j
        while q[b] > 0:
            b += 1
        d = b-j
        if d % 2 == 0 and d > 2:
            continue
        for tail in literal(c[:j]+(a-1,)+c[j+1:]):
            yield ((j, b),)+tail


def decode(w):
    """Return the unique full reverse label/endpoint history, or None.
    No history search, no enumeration of endpoint masks. O(n^2) arithmetic.
    """
    if len(w) % 2 or any(d < 0 or d % 2 == 0 and d > 2 for d in w):
        return None
    n = len(w)//2
    if not n:
        return ()
    if sum(d % 2 for d in w) != n:
        return None
    b = w.count(2)
    a = n-b
    if a < 1:
        return None
    u = w.count(1)
    internal = []
    if b == 0:
        if u != 1:
            return None
        zero = {n}
        E = set(range(n+1, 2*n))
    elif a == 1:
        if u != 2:
            return None
        zero = {1, 2}
        E = set(range(n+2, 2*n))
    elif u == 2:
        zero = {a, a+1}
        E = set(range(n+2, 2*n))
    elif u == 1:
        zero = {a}
        internal = [(a-1, a+1)]
        E = set(range(n+2, 2*n))
    else:
        return None
    starts = set(range(1, n+1)) - zero - {j for j, k in internal}
    if len(starts) != len(E):
        return None
    odd_map = defaultdict(list)
    for s, e in [(z, z) for z in zero] + internal + list(zip(sorted(starts), sorted(E, reverse=True))):
        if e < s or (e-s) % 2:
            return None
        odd_map[e-s+1].append(s-1)
    # The only duplicate types are 1 (a,a-1) or 3 (n-1,a-2).
    # In both cases the larger label must occur first.
    for js in odd_map.values():
        js.sort()
    two = list(range(a, n))
    c = [2]*n
    out = []
    for d in w:
        h = max((i for i, x in enumerate(c) if x == 1), default=-1)
        if d % 2:
            if not odd_map[d]:
                return None
            j = odd_map[d].pop()
        elif d == 2:
            if not two:
                return None
            j = two.pop()
        else:
            j = h
        if not (0 <= j < n and (c[j] == 2 and j > h or c[j] == 1 and j == h)):
            return None
        q = carries(c)
        q += list(range(q[-1]-1, -1, -1))
        k = j
        while q[k] > 0:
            k += 1
        if k-j != d:
            return None
        out.append((j, k))
        c[j] -= 1
    return tuple(out) if not any(c) else None


def mixed(max_n):
    stats = Counter()
    for n in range(1, max_n+1):
        for c in product(range(3), repeat=n):
            if not any(c):
                continue
            groups = defaultdict(set)
            for path in literal(c):
                w = tuple(b-j for j, b in path)
                B = {j for j, b in path if b-j == 2}
                groups[w].add(tuple(sorted(B)))
                t2 = {j: t for t, (j, b) in enumerate(path) if b-j == 2}
                last = {j: t for t, (j, b) in enumerate(path)}
                for j in B:
                    if j+1 < n and c[j+1] == 2:
                        assert j+1 in B and last[j+1] < t2[j]
                        stats['propagations'] += 1
                oi = [(j+1, b) for j, b in path if (b-j) % 2]
                A = {j for j, b in oi}
                E = {b for j, b in oi}
                Q = profile(A, E)
                for j, b in path:
                    d = b-j
                    if d % 2:
                        if d > 1 and c[j] == 2:
                            assert Q[j+1] == 1, (c, w, path, j, Q)
                            stats['normal_large'] += 1
                        A.remove(j+1)
                        E.remove(b)
                        Q = profile(A, E)
                stats['histories'] += 1
            for Bs in groups.values():
                stats['fibers'] += 1
                stats['vary_B'] += len(Bs) > 1
        print('mixed', n, dict(stats), flush=True)


def full(max_n):
    total = 0
    for n in range(1, max_n+1):
        N = 0
        for path in literal((2,)*n):
            w = tuple(b-j for j, b in path)
            assert decode(w) == path, (n, w, path, decode(w))
            N += 1
        total += N
        print('full', n, N, 'cumulative', total, flush=True)
    print('PASS', total, 'full histories decoded uniquely', flush=True)


if __name__ == '__main__':
    p = ArgumentParser()
    p.add_argument('--mixed', type=int, default=8)
    p.add_argument('--full', type=int, default=12)
    args = p.parse_args()
    mixed(args.mixed)
    full(args.full)
