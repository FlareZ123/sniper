#!/usr/bin/env python3
"""Exact rank certificates for B_k = Pascal_k-I-Q_k (odd k)."""
from argparse import ArgumentParser
from math import comb, isqrt

P = 1_000_000_007


def rank_mod(matrix, p):
    a = [list(row) for row in matrix]
    nr, nc = len(a), len(a[0])
    r = 0
    for col in range(nc):
        pivot = next((i for i in range(r, nr) if a[i][col]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        v = pow(a[r][col], p - 2, p)
        a[r][col:] = [(x * v) % p for x in a[r][col:]]
        for i in range(r + 1, nr):
            c = a[i][col]
            if c:
                for j in range(col + 1, nc):
                    a[i][j] = (a[i][j] - c * a[r][j]) % p
                a[i][col] = 0
        r += 1
        if r == nr:
            break
    return r


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--max-odd', type=int, default=249)
    args = parser.parse_args()
    assert args.max_odd >= 3 and args.max_odd % 2 == 1
    assert P > 2 and all(P % d for d in range(2, isqrt(P) + 1))
    for k in range(1, args.max_odd + 1, 2):
        B = [[((comb(i, j) if j < i else 0) - ((-1) ** j if i + j == k else 0)) % P
              for j in range(k + 1)] for i in range(k + 1)]
        r = rank_mod(B, P)
        assert r == (1 if k == 1 else k + 1), (k, r)
        print(f'k={k} rank={r}', flush=True)
    print(f'PASS: all odd k <= {args.max_odd}, prime {P}')


if __name__ == '__main__':
    main()
