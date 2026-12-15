#!/usr/bin/env python3
"""Exact rank-9/rank-10 augmentation of the Agent42 rank-six witness.

Proves f(M_6 + I_3) = f(M_6 + I_4) = 6 by exact F2 split exclusion
and explicit rational-rank-six balanced partitions. Standard library only.
"""
from fractions import Fraction
from functools import lru_cache

M = (
    '0000001111', '0010001010', '1111001110', '0011010000',
    '0101000111', '0111000010', '1010111000', '1100100000',
    '0000110001', '0100100011',
)
N = 10

def mask(bits):
    return sum(int(x) << j for j, x in enumerate(bits))

R = tuple(map(mask, M))
C = tuple(map(mask, zip(*M)))

def extend(W, x):
    if x in W:
        return W
    return tuple(sorted(W + tuple(w ^ x for w in W)))

def span(xs):
    W = (0,)
    for x in xs:
        W = extend(W, x)
    return W

def submasks(x):
    return tuple(y for y in range(1 << N) if y & x == y)

def excludes_split(vectors, cap_a=5, cap_b=2):
    """Exhaust all joint column spaces of dimension <=7 in F2^10."""
    W = span(vectors)
    assert len(W) == 64
    extensions = {extend(W, x) for x in range(1 << N)}
    assert len(extensions) == 16
    total_states = 0
    for H in sorted(extensions):
        Hset = set(H)
        opts = [tuple(x for x in submasks(v) if x in Hset) for v in vectors]
        order = sorted(range(N), key=lambda i: (len(opts[i]), i))

        @lru_cache(None)
        def possible(i, A, B):
            if i == N:
                return ()
            j = order[i]
            for x in opts[j]:
                AA = extend(A, x)
                BB = extend(B, vectors[j] ^ x)
                if len(AA) <= 1 << cap_a and len(BB) <= 1 << cap_b:
                    tail = possible(i + 1, AA, BB)
                    if tail is not None:
                        return (x,) + tail
            return None

        witness = possible(0, (0,), (0,))
        total_states += possible.cache_info().currsize
        assert witness is None, ("unexpected cap split", witness)
    return len(extensions), total_states

def columns_to_rows(columns, n=10):
    return tuple(''.join(str((columns[j] >> i) & 1) for j in range(len(columns))) for i in range(n))

def exact_rank(rows):
    a = [[Fraction(int(x)) for x in row] for row in rows]
    m, n = len(a), len(a[0])
    pivot = 0
    for j in range(n):
        p = next((i for i in range(pivot, m) if a[i][j]), None)
        if p is None:
            continue
        a[pivot], a[p] = a[p], a[pivot]
        q = a[pivot][j]
        a[pivot] = [x / q for x in a[pivot]]
        for i in range(m):
            if i != pivot and a[i][j]:
                q = a[i][j]
                a[i] = [x - q*y for x, y in zip(a[i], a[pivot])]
        pivot += 1
    return pivot

def verify_split(Acols, Bcols):
    Arows = columns_to_rows(Acols)
    Brows = columns_to_rows(Bcols)
    assert len(Acols) == len(Bcols) == N
    for ar, br, mr in zip(Arows, Brows, M):
        for a, b, m in zip(ar, br, mr):
            assert int(a) + int(b) == int(m)
            assert not (int(a) and int(b))
    return exact_rank(Arows), exact_rank(Brows)

def augment_split(Acols, Bcols, t, a_edges):
    n = N + t
    Arows = [list(map(int, row)) + [0] * t for row in columns_to_rows(Acols)]
    Brows = [list(map(int, row)) + [0] * t for row in columns_to_rows(Bcols)]
    for i in range(t):
        ar = [0] * n
        br = [0] * n
        if i < a_edges:
            ar[N+i] = 1
        else:
            br[N+i] = 1
        Arows.append(ar)
        Brows.append(br)
    Mrows = [list(map(int, row)) + [0] * t for row in M]
    for i in range(t):
        row = [0] * n
        row[N+i] = 1
        Mrows.append(row)
    for ar, br, mr in zip(Arows, Brows, Mrows):
        assert all(a+b == m and not (a and b) for a,b,m in zip(ar,br,mr))
    return exact_rank(Arows), exact_rank(Brows), exact_rank(Mrows)

# Two exact support splits of the rank-six core.
A54 = [0, 0, 110, 0, 0, 0, 71, 21, 567, 785]
B54 = [196, 692, 0, 60, 960, 328, 0, 0, 0, 0]
A53 = [0, 0, 110, 60, 0, 328, 71, 21, 567, 785]
B53 = [196, 692, 0, 0, 960, 0, 0, 0, 0, 0]

if __name__ == '__main__':
    e1, s1 = excludes_split(C)
    e2, s2 = excludes_split(R)
    assert (e1, s1, e2, s2) == (16, 2413, 16, 2218)
    assert verify_split(A54, B54) == (5, 4)
    assert verify_split(A53, B53) == (5, 3)
    assert exact_rank(M) == 6

    # Every isolated edge contributes one to exactly one summand's rank.
    # A balanced cap-five split of diag(M,I_t) for t=3 or 4 would force
    # a core split with both ranks <=5 and sum <=10-t. Since the core has
    # rank six and no cap-four split, this forces a (5,<=2) core split,
    # excluded above over F2 (and therefore over R).
    for t in (3, 4):
        if t == 3:
            split_a, split_b, a_edges = A54, B54, 1
        else:
            split_a, split_b, a_edges = A53, B53, 1
        b_edges = t - a_edges
        assert 5 + a_edges == (4 if t == 3 else 3) + b_edges == 6
        assert augment_split(split_a, split_b, t, a_edges) == (6, 6, 6 + t)
    print(f'PASS: no (5,2) split; core recursive states {s1}+{s2}')
    print('PASS: exact core splits (5,4) and (5,3)')
    print('PASS: f(diag(M,I_3)) = 6 and f(diag(M,I_4)) = 6')
