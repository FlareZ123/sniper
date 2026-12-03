#!/usr/bin/env python3
"""Exact integer diagnostics for the chordal #184/#185 support theorem.
No external dependencies. This checks only the arithmetic relaxations;
the graph-theoretic and all-order bounds are proved in the manuscript.
"""
from fractions import Fraction
from math import comb
import argparse


def envelope(N):
    """N=n-1; maximum far edge count of one-deep-arm block graphs."""
    return max((s*(4*N-3-7*s)//2 for s in range(2, (N-2)//2+1)), default=0)


def limit(N):
    return Fraction(N, 4) if N < 14 else Fraction(envelope(N), N)


def verify(K):
    counts = dict(C=0, D=0, F=0, D_spare=0)
    for N in range(2, K+1):
        L = limit(N)
        # C: support with no active anchors from the large component, or T clique.
        for M in range(1, N+1):
            for w in range(min(M, N-M)+1):
                # R*(M-R) maximized over w<=R<=M at R=max(w, floor(M/2)).
                R = max(w, M//2)
                e = R*(M-R)+comb(w, 2)
                assert Fraction(e, M) <= L, ('C', N, M, w, R, e, L)
                if N >= 14:
                    assert Fraction(e, M) < L, ('C equality', N, M, w, R, e, L)
                counts['C'] += 1
        # D: I=1, with S<=M-2, or I=0 and active bridge Y (spare unit; S<=M).
        for M in range(1, N+1):
            for S in range(M+1):
                # Convexity in w reduces the exact integer maximum to endpoints.
                for w in sorted({0, S//2}):
                    e = (M-S)*S+w*(w-3)//2
                    if S <= M-2:
                        assert Fraction(e, M) <= L, ('D', N, M, S, w, e, L)
                        if N >= 14 and Fraction(e, M) == L:
                            assert M == N and S == 2*w and w >= 4
                            assert e == envelope(N)
                        counts['D'] += 1
                    if M < N:
                        assert Fraction(e, M) <= L, ('D spare', N, M, S, w, e, L)
                        if N >= 14:
                            assert Fraction(e, M) < L
                        counts['D_spare'] += 1
                    if M <= N-2:
                        f = (M-S)*S+comb(w, 2)
                        assert Fraction(f, M) <= L, ('F', N, M, S, w, f, L)
                        if N >= 14:
                            assert Fraction(f, M) < L
                        counts['F'] += 1
    assert envelope(14) == 50 and envelope(21) == 117
    for N in range(14, K+1):
        assert 4*envelope(N) > N*N
        assert (4*envelope(N) > N*(N+1)) == (N >= 21)
        assert 7*envelope(N) < 2*N*N
    print('PASS N=2..%d; exact endpoint checks %s; total %d' % (K, counts, sum(counts.values())))
    print('first chordal #184 gap =', Fraction(4*envelope(14), 14*14)-1)
    print('first chordal #185 gap =', Fraction(4*envelope(21), 22*21)-1)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-N', type=int, default=100)
    args = p.parse_args()
    assert args.max_N >= 21
    verify(args.max_N)
