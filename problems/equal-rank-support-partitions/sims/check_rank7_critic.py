#!/usr/bin/env python3
"""Exact rank-seven witness; independent original-coordinate subspace search.
No external libraries. Assertions must be enabled.
"""
from functools import lru_cache

M = (
    '01000101001101',
    '01001101000011',
    '10010010001111',
    '00000001111111',
    '00010110001101',
    '00010101101011',
    '00001010010111',
    '00011110000011',
    '11100010001100',
    '11100001101010',
    '01100101101000',
    '01101110000000',
    '00110110101000',
    '00101010110010',
)
N = 14
CAP = 5

def mask(bits):
    return sum(int(x) << j for j, x in enumerate(bits))

R = tuple(map(mask, M))
C = tuple(map(mask, zip(*M)))

def extend(U, x):
    if x in U:
        return U
    return tuple(sorted(U + tuple(u ^ x for u in U)))

def span(xs):
    U = (0,)
    for x in xs:
        U = extend(U, x)
    return U

def check_rank():
    # Real rank at most seven: all rows are integer combinations of seven rows.
    B = tuple(tuple(map(int, M[i])) for i in (0, 1, 2, 3, 4, 5, 8))
    coeff = (
        (6, (-1, 1, 0, 1, 1, -1, 0)),
        (7, (-1, 1, 0, 0, 1, 0, 0)),
        (9, (0, 0, 0, 0, -1, 1, 1)),
        (10, (0, 0, -1, 0, 0, 1, 1)),
        (11, (-1, 1, -1, 0, 1, 0, 1)),
        (12, (-1, 0, -1, 0, 1, 1, 1)),
        (13, (-2, 1, -1, 1, 1, 0, 1)),
    )
    for i, a in coeff:
        assert tuple(sum(x*y for x,y in zip(a, col)) for col in zip(*B)) == tuple(map(int, M[i]))
    # A nonzero binary minor over F2 is a nonzero integer minor.
    assert len(span(R)) == len(span(C)) == 128
    # Both sides of the explicit balanced split have rank <=6 over R.
    for I, coeffs in BALANCED:
        assert any(coeffs)
        assert all(sum(a*int(M[i][j]) for i,a in zip(I,coeffs)) == 0 for j in range(N))
        assert len(span(R[i] for i in I)) == 64
    assert sorted(BALANCED[0][0]+BALANCED[1][0]) == list(range(N))
    print('rank seven; explicit balanced rank-six split verified')

def check_orientation(vectors):
    W = span(vectors)
    assert len(W) == 128
    # Construct every quotient coset by removing it from the entire ambient space.
    # No reliance on a Gaussian pivot implementation.
    unseen = set(range(1 << N))
    tested = states = 0
    while unseen:
        e = min(unseen)
        coset = {w ^ e for w in W}
        unseen.difference_update(coset)
        H = set(W) | coset
        assert len(H) in (128,256)
        options = [tuple(x for x in sorted(H) if x & c == x) for c in vectors]
        order = sorted(range(N), key=lambda i: (len(options[i]), i))
        @lru_cache(None)
        def possible(i, A, B):
            if i == N:
                return True
            j = order[i]
            for x in options[j]:
                AA = extend(A, x)
                if len(AA) > 1 << CAP:
                    continue
                BB = extend(B, vectors[j] ^ x)
                if len(BB) <= 1 << CAP and possible(i+1, AA, BB):
                    return True
            return False
        assert not possible(0, (0,), (0,))
        states += possible.cache_info().currsize
        possible.cache_clear()
        tested += 1
    assert tested == 128
    return tested, states

BALANCED = (
    ((0, 1, 2, 3, 4, 7, 10), (1, -1, 0, 0, -1, 1, 0)),
    ((5, 6, 8, 9, 11, 12, 13), (1, -1, 1, -1, 0, -1, 1)),
)

if __name__ == '__main__':
    check_rank()
    for name, vec in [('columns', C), ('rows', R)]:
        n, states = check_orientation(vec)
        print(f'{name}: {n} quotient extensions, {states} states, no split of cap five')
    print('PASS: exact minimum common real rank is six; F(7) >= 6')
