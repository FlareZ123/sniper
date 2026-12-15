#!/usr/bin/env python3
"""Exact rank-six binary matrix with no support split of rank cap four.

All split exclusions are computed in F_2, hence exclude real splits too.
No external packages. Rows and columns are 10-bit vectors.
"""
from functools import lru_cache

M = (
    '0000001111',
    '0010001010',
    '1111001110',
    '0011010000',
    '0101000111',
    '0111000010',
    '1010111000',
    '1100100000',
    '0000110001',
    '0100100011',
)
N = 10
CAP = 4

def mask(bits):
    return sum(int(x) << j for j, x in enumerate(bits))

R = tuple(map(mask, M))
C = tuple(map(mask, zip(*M)))

# A subspace is represented by its complete sorted list of elements.
# Span addition uses exactly the two cosets W and x+W.
def extend(W, x):
    if x in W:
        return W
    return tuple(sorted(W + tuple(w ^ x for w in W)))

def span(xs):
    W = (0,)
    for x in xs:
        W = extend(W, x)
    return W

assert len(span(R)) == len(span(C)) == 64
# Over the reals the following explicit four dependencies give rank <=6.
B = [tuple(map(int, M[i])) for i in (0, 1, 2, 3, 4, 6)]
for i, coeffs in (
    (5, (-1, 1, 0, 0, 1, 0)),
    (7, (-1, 0, 0, -1, 1, 1)),
    (8, (0, 0, -1, 0, 1, 1)),
    (9, (-1, 1, -1, -1, 2, 1)),
):
    assert tuple(sum(a*b for a, b in zip(coeffs, col)) for col in zip(*B)) == tuple(map(int, M[i]))
# Modulo-two rank six is a lower bound for real rank (an odd 6-minor).

def submasks(x):
    return tuple(y for y in range(1 << N) if y & x == y)

def check_orientation(vectors):
    """Exclude every split whose joint column space has dimension <=7."""
    W = span(vectors)
    assert len(W) == 64
    # Every <=7-dimensional extension of W in F_2^10 is W or W+<x>.
    # Enumerate *all* ambient extensions, including irrelevant ones.
    extensions = {extend(W, x) for x in range(1 << N)}
    assert len(extensions) == 16
    total = 0
    for H in sorted(extensions):
        Hset = set(H)
        opts = [tuple(x for x in submasks(v) if x in Hset) for v in vectors]
        # Deterministic order, independent of the evolving spans.
        order = sorted(range(N), key=lambda i: (len(opts[i]), i))
        @lru_cache(None)
        def possible(i, A, B):
            if i == N:
                return True
            j = order[i]
            for x in opts[j]:
                AA = extend(A, x)
                BB = extend(B, vectors[j] ^ x)
                if len(AA) <= 1 << CAP and len(BB) <= 1 << CAP:
                    if possible(i + 1, AA, BB):
                        return True
            return False
        assert not possible(0, (0,), (0,))
        total += possible.cache_info().currsize
    return len(extensions), total

if __name__ == '__main__':
    # If two rank<=4 summands sum to rank 6, Sylvester gives
    # dim(joint row space)+dim(joint column space) <=6+8=14.
    # At least one of the two dimensions is <=7. Check both orientations.
    for name, vec in [('columns', C), ('rows', R)]:
        extensions, states = check_orientation(vec)
        print(f'{name}: {extensions} extensions, {states} recursive states, no split')
    print('PASS: real rank exactly six, no real support split of cap four')
