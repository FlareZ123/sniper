#!/usr/bin/env python3
"""Verify the explicit 128-point unit four-circuit domino figure, exactly."""
from collections import Counter

ROWS = (
    (12, 30, 27, 15, 6, 0, 0, 0),
    (12, 30, 63, 63, 30, 12, 0, 0),
    (0, 24, 60, 54, 30, 12, 0, 0),
    (0, 24, 24, 102, 102, 24, 24, 0),
    (0, 0, 48, 120, 108, 60, 24, 0),
    (0, 0, 48, 120, 252, 252, 120, 48),
    (0, 0, 0, 96, 240, 216, 120, 48),
)
DIRECTIONS = ((1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1))

def verify():
    assert all(0 <= v < 256 for row in ROWS for v in row)
    B = {(i, j, k) for i, row in enumerate(ROWS)
         for j, mask in enumerate(row) for k in range(8) if mask & (1 << k)}
    assert len(B) == 128
    for d in DIRECTIONS:
        used = set()
        runs = Counter()
        for p in sorted(B):
            if tuple(a-b for a, b in zip(p, d)) in B:
                continue
            q, run = p, []
            while q in B:
                run.append(q)
                q = tuple(a+b for a, b in zip(q, d))
            assert len(run) % 2 == 0
            runs[len(run)] += 1
            for i in range(0, len(run), 2):
                u, v = run[i:i+2]
                assert tuple(a+b for a, b in zip(u, d)) == v
                assert u not in used and v not in used
                used.update((u, v))
        assert used == B
        assert runs == {2: 28, 4: 12, 6: 4}
        print(d, dict(sorted(runs.items())), "64 disjoint dominoes")
    print("PASS: 128 points and all four exact tilings.")

if __name__ == "__main__":
    verify()
