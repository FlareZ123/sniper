#!/usr/bin/env python3
"""Finite diagnostics for the ordered defect lemmas; standard library only."""
from itertools import product, combinations


def forbidden(a, b, c, d):
    return b == c == d and a != b


def check_exact_grid(M):
    n, m = len(M), len(M[0])
    if any(forbidden(M[i][j], M[i][k], M[l][j], M[l][k])
           for i,l in combinations(range(n), 2)
           for j,k in combinations(range(m), 2)):
        return False
    b = M[-1][-1]
    for c, r in product(range(2), repeat=2):
        rows = [i for i in range(n-1) if M[i][-1] == c]
        cols = [j for j in range(m-1) if M[-1][j] == r]
        A = [[M[i][j] ^ r for j in cols] for i in rows]
        assert all(all(x <= y for x,y in zip(row,row[1:])) for row in A)
        for k in range(len(cols)):
            col = [row[k] for row in A]
            if c != r:
                col.reverse()
            assert all(x <= y for x,y in zip(col,col[1:]))
        if c == r == b:
            assert not any(any(row) for row in A)
        if c == r != b:
            rows1 = {i for i,row in enumerate(A) if any(row)}
            cols1 = {j for j in range(len(cols)) if any(row[j] for row in A)}
            assert all(A[i][j] == int(i in rows1 and j in cols1)
                       for i in range(len(rows)) for j in range(len(cols)))
    return True


def check_repair_bound(M):
    # Finite equally weighted ranks; a root is placed below all candidate rows
    # and columns. Unnormalized integer sums use ordered pairs with replacement.
    n, m = len(M), len(M[0])
    row = list(map(sum,M)); col = list(map(sum,zip(*M))); d = sum(row)
    Q = sum(M[i][j] and not(M[i][k] or M[l][j] or M[l][k])
            for i,l in combinations(range(n),2)
            for j,k in combinations(range(m),2))
    # Multiply the probability inequality by n^2*m^2.
    weighted = sum(M[i][j]*(n-1-i)*(m-1-j) for i in range(n) for j in range(m))
    assert Q >= weighted - n*sum(x*x for x in row) - m*sum(x*x for x in col) - d*d
    for eta in range(m+1):
        # Light columns are those of raw degree <= eta. The source subset is
        # all rows; inequality also holds for arbitrary heavy-row subsets.
        light = [j for j in range(m) if col[j] <= eta]
        inv_weighted = sum((n-1-i)*M[i][j]*(1-M[i][k])
                           for i in range(n) for j,k in combinations(light,2))
        assert Q >= inv_weighted-2*eta*m*d


def main():
    # Complete 4x4 binary matrix enumeration, all 2x2 corner constraints.
    exact = 0
    for bits in product(range(2),repeat=16):
        M = [bits[4*i:4*i+4] for i in range(4)]
        exact += check_exact_grid(M)
        check_repair_bound(M)
    print('PASS 65536 matrices;',exact,'corner-free exact grid classifications')


if __name__ == '__main__':
    main()
