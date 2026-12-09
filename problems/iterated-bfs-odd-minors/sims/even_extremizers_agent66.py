#!/usr/bin/env python3
"""Exact small-order census and constructive checks for the even-order theorem.
No external packages. The all-order proof is analytic for n >= 8.
"""
from functools import lru_cache
from itertools import combinations, permutations


@lru_cache(None)
def pairs(n):
    return tuple(combinations(range(n), 2))


def encode(n, edges):
    E = {tuple(sorted(e)) for e in edges}
    return sum(1 << i for i, e in enumerate(pairs(n)) if e in E)


def decode(n, mask):
    return [e for i, e in enumerate(pairs(n)) if (mask >> i) & 1]


def complement(n, mask):
    return ((1 << len(pairs(n))) - 1) ^ mask


def bits(mask):
    while mask:
        v = mask & -mask
        mask ^= v
        yield v.bit_length() - 1


@lru_cache(None)
def rank(n, mask):
    """Literal starred one-layer recursion, including disconnected maximum."""
    if n <= 2 or mask == (1 << len(pairs(n))) - 1:
        return 0
    adj = [0] * n
    for i, j in decode(n, mask):
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    allv = (1 << n) - 1

    def grow(layer, allowed):
        out = 0
        for i in bits(layer):
            out |= adj[i]
        return out & allowed

    def sub(S):
        v = list(bits(S))
        return rank(len(v), sum(1 << i for i, (a, b) in enumerate(pairs(len(v)))
                                if (adj[v[a]] >> v[b]) & 1))

    C = 1
    while True:
        D = C | grow(C, allv)
        if C == D:
            break
        C = D
    if C != allv:
        return max(sub(C), sub(allv ^ C))
    best = n
    for r in range(n):
        best = min(best, 1 + sub(allv ^ (1 << r)))
        if best == 1:
            return 1
        layer = 1 << r
        left = allv ^ layer
        worst = 0
        while left:
            layer = grow(layer, left)
            assert layer  # connected
            left ^= layer
            worst = max(worst, sub(layer))
            if 1 + worst >= best:
                break
        best = min(best, 1 + worst)
        if best == 1:
            return 1
    return best


def matching_with_parts(n, parts):
    """Complement of disjoint path/cycle/singleton components plus edges."""
    missing = []
    start = 0
    for kind, m in parts:
        missing.extend((start+i, start+i+1) for i in range(m-1))
        if kind == 'C':
            missing.append((start, start+m-1))
        start += m
    assert (n-start) >= 0 and (n-start) % 2 == 0
    missing.extend((i, i+1) for i in range(start, n, 2))
    return complement(n, encode(n, missing))


def templates(n):
    """The eleven families valid for even n >= 6."""
    k = n // 2
    assert n >= 6 and n % 2 == 0
    out = {
        'matching': matching_with_parts(n, []),
        'two isolates': matching_with_parts(n, [('P', 1), ('P', 1)]),
        'P3+isolate': matching_with_parts(n, [('P', 3), ('P', 1)]),
        'C3+isolate': matching_with_parts(n, [('C', 3), ('P', 1)]),
        'C5+isolate': matching_with_parts(n, [('C', 5), ('P', 1)]),
        'P4': matching_with_parts(n, [('P', 4)]),
        'disconnected': complement(n, encode(n, [(0, j) for j in range(1, n)] +
                                                     [(i, i+1) for i in range(1, n-1, 2)])),
        'J': complement(n, encode(n, [(0, j) for j in range(2, n)] +
                                           [(i, i+1) for i in range(2, n, 2)])),
        'K': complement(n, encode(n, [(0, j) for j in range(2, n)] +
                                           [(i, i+1) for i in range(2, n-2, 2)] + [(1, n-2)])),
        'M': complement(n, encode(n, [(0, j) for j in range(3, n)] +
                                           [(i, i+1) for i in range(3, n-1, 2)] + [(1, 2)])),
        'N': complement(n, encode(n, [(0, j) for j in range(3, n)] +
                                           [(i, i+1) for i in range(3, n-1, 2)] + [(1, n-1)])),
    }
    if n == 6:
        out['3-sun'] = encode(n, [(0, 1), (0, 2), (1, 2),
                                  (0, 3), (1, 3), (1, 4), (2, 4), (2, 5), (0, 5)])
        out['fan K1 join P5'] = encode(n, [(0, j) for j in range(1, 6)] +
                                             [(i, i+1) for i in range(1, 5)])
    return out


def orbit(n, mask):
    E = decode(n, mask)
    return {encode(n, ((p[i], p[j]) for i, j in E)) for p in permutations(range(n))}


def census6():
    for n in (2, 4, 6):
        r = (n-1)//2
        actual = {m for m in range(1 << len(pairs(n))) if rank(n, m) == r}
        if n == 2:
            assert len(actual) == 2
            print('n=2 all 2 labelled graphs, 2 types')
            continue
        if n == 4:
            # Six types: five connected noncomplete, and P3 + isolated vertex.
            small = {
                'P3+iso': [(0, 1), (1, 2)], 'star': [(0, 1), (0, 2), (0, 3)],
                'path': [(0, 1), (1, 2), (2, 3)], 'paw': [(0, 1), (0, 2), (1, 2), (0, 3)],
                'cycle': [(0, 1), (1, 2), (2, 3), (0, 3)],
                'diamond': [(0, 1), (0, 2), (1, 2), (0, 3), (1, 3)]}
            T = {s: encode(n, E) for s, E in small.items()}
        else:
            T = templates(n)
        expected = set()
        for name, mask in T.items():
            O = orbit(n, mask)
            assert not expected.intersection(O), (n, name, 'overlapping orbits')
            expected.update(O)
            assert rank(n, mask) == r, (n, name)
        assert expected == actual, (n, len(expected), len(actual), expected-actual, actual-expected)
        print(f'n={n}: all {1 << len(pairs(n))} labelled graphs; {len(actual)} extremizers; {len(T)} disjoint types')


def checks():
    census6()
    count = 0
    for n in range(8, 17, 2):
        for name, mask in templates(n).items():
            assert rank(n, mask) == n//2-1, (n, name)
            count += 1
    print(f'{count} analytic template rank checks, n=8,10,12,14,16')


if __name__ == '__main__':
    checks()
