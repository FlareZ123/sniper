#!/usr/bin/env python3
"""Exact constructive check: an even-order tournament has <= n/2 BC-errors.

The proof is in im-results/random-directed-mpf-agent20.md.
No external packages; tests all m=1..100 by default.
"""
import argparse


def verify(m: int) -> None:
    n = 2 * m
    B = [[0] * n for _ in range(n)]
    C = [[0] * n for _ in range(n)]
    for a in range(m):
        B[2*a][2*a+1] = B[2*a+1][2*a] = 1
    for a in range(m):
        for b in range(a+1, m):
            for i in range(2):
                for j in range(2):
                    C[2*a+i][2*b+j] = i
                    C[2*b+j][2*a+i] = i
    assert all(B[i][i] == C[i][i] == 0 for i in range(n))
    assert all(B[i][j] == B[j][i] and C[i][j] == C[j][i]
               for i in range(n) for j in range(n))
    P = [[sum(B[i][k] * C[k][j] for k in range(n))
          for j in range(n)] for i in range(n)]
    assert all(P[i][i] == 0 for i in range(n))
    assert all(P[i][j] + P[j][i] == 1
               for i in range(n) for j in range(i+1, n)
               if i // 2 != j // 2)
    assert all(P[2*a][2*a+1] == P[2*a+1][2*a] == 0
               for a in range(m))
    T = [row[:] for row in P]
    for a in range(m):
        T[2*a][2*a+1] = 1
    assert all(T[i][i] == 0 for i in range(n))
    assert all(T[i][j] + T[j][i] == 1
               for i in range(n) for j in range(i+1, n))
    assert sum(P[i][j] != T[i][j] for i in range(n)
               for j in range(n)) == m


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-m", type=int, default=100)
    args = parser.parse_args()
    assert args.max_m >= 1
    for m in range(1, args.max_m + 1):
        verify(m)
    print(f"PASS m=1..{args.max_m}; n=2..{2*args.max_m};"
          " exact integer matrix and tournament tests")
