#!/usr/bin/env python3
"""Explicit unbalanced two-deletion cut; exact integer quartet-mask checker."""
from itertools import combinations


def rotations(q, u=2):
    assert q >= 10 and q % 2 == 0 and 1 <= u < q
    W = list(range(2, q + 2))
    def eps(x):
        return 1 if x - 1 <= q // 2 else -1
    rows = [[*W[:u], 1, *W[u:]], [0, *reversed(W)]]
    for i, x in enumerate(W):
        lo, hi = [], []
        for y in W[:i]:
            if eps(y) == 1:
                lo.append(y)
            else:
                lo.insert(0, y)
        for y in reversed(W[i+1:]):
            if eps(y) == 1:
                hi.insert(0, y)
            else:
                hi.append(y)
        rows.append([0, *lo, 1, *hi])
    return rows


def orientation(row, triple):
    i, j, k = (row.index(x) for x in triple)
    return -1 if ((i > j) + (i > k) + (j > k)) % 2 else 1


def masks(rows):
    for Q in combinations(range(len(rows)), 4):
        signs = tuple((-1)**i * orientation(rows[x], Q[:i]+Q[i+1:]) for i,x in enumerate(Q))
        yield Q, signs


def check(q, u=2):
    rows = rotations(q,u)
    U = set(range(2,2+u)); V = set(range(2+u,q+2))
    p = e = o = pab = pa = pb = 0
    l1 = []
    for Q, (A,B,C,D) in masks(rows):
        is_odd = A*B*C*D == -1
        expected_odd = 0 in Q and 1 in Q and len(U.intersection(Q)) == 1 and len(V.intersection(Q)) == 1
        assert is_odd == expected_odd
        if is_odd:
            o += 1
            # Q sorted, so x in U, y in V.
            l1.append(A+B-C-D)
        elif A==B==C==D:
            p += 1
            pa += 0 in Q; pb += 1 in Q
            pab += 0 in Q and 1 in Q
        else:
            e += 1
    assert o == u*(q-u)
    assert pab == u*(u-1)//2+(q-u)*(q-u-1)//2
    assert pa == pb
    assert len(set(l1)) == 1
    assert pab > q*q//4
    assert (q-2*u)**2 > 2*q
    print(f'q={q}, u={u}: p={p}, e={e}, o={o}, p_ab={pab}, p_a=p_b={pa}, K={q*q//4}, L1={l1[0]}')


if __name__ == '__main__':
    for q in range(10, 25, 2):
        check(q)
