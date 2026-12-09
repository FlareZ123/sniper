#!/usr/bin/env python3
"""Replay literal certificates; no search, randomness, or third-party packages."""
from pathlib import Path
from collections import Counter

def check(n, filename):
    moves = list(map(int, Path(__file__).with_name(filename).read_text().split()))
    piles = [[n-i, n-i] for i in range(n)]
    opened, closed = Counter(), Counter()
    for step, i in enumerate(moves, 1):
        assert 1 <= i < n, (step, i)
        j = i-1
        l,h = piles[j]
        m,k = piles[j+1]
        assert l >= m and h >= k and h > m, (step, i, piles[j:j+2])
        for b in (j,j+1):
            opened[b] += int(piles[b][0] == piles[b][1])
        piles[j][1], piles[j+1][0] = piles[j+1][0], piles[j][1]
        for b in (j,j+1):
            piles[b].sort()
            closed[b] += int(piles[b][0] == piles[b][1])
    assert piles == [[i,i] for i in range(1,n+1)], piles
    assert len(moves) == (n*(2*n-1)+2)//3
    assert all(opened[j] == closed[j] == 1 for j in range(n))
    print(f"PASS: a({n})={len(moves)}, every pile opened and closed once")

if __name__ == "__main__":
    check(24, "n24.moves")
