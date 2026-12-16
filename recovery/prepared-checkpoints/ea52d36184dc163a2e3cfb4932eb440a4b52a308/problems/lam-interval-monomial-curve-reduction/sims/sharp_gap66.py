#!/usr/bin/env python3
"""Independent exact sanity checks; proof is in normalized-sharp-gap-agent66.md."""
from collections import deque


def radius(d, a):
    dist = [-1] * d
    dist[0] = 0
    queue = deque([0])
    while queue:
        x = queue.popleft()
        for g in (a, a + 1):
            y = (x + g) % d
            if dist[y] < 0:
                dist[y] = dist[x] + 1
                queue.append(y)
    assert min(dist) >= 0
    return max(dist)


def prediction(d, a):
    return ((a - 1) * a + d - 1 + a) // (a + 1)


def literal(d, a, b):
    generators = {0, d, *range(a, b + 1)}
    S = {0}
    for n in range(d):
        next_S = {x + y for x in S for y in generators}
        if next_S == S | {x + d for x in S}:
            return n
        S = next_S
    raise AssertionError('no reduction degree')


def main():
    assert literal(11, 4, 5) == 4
    assert prediction(11, 4) == 5
    checked = 0
    for d in range(5, 401):
        for a in range(2, (d - 1) // 2 + 1):
            R, P = radius(d, a), prediction(d, a)
            W = d - 2*P + 2*R + 10
            assert R <= P and W >= 0 and W*W >= 24*d, (d, a, R, P)
            assert (R+2)**2 >= 3*d
            if d <= 35:
                assert literal(d, a, a+1) == R
            checked += 1
    for t in range(1, 101):
        d, a = 24*t*t+20*t+3, 12*t*t+7*t
        R, P = radius(d, a), prediction(d, a)
        assert R == 9*t+2 and P == a+1
        assert P-R == 12*t*t-2*t-1
    print(f'{checked} normalized pairs d<=400; literal crosscheck d<=35; 100 family members; all PASS')


if __name__ == '__main__':
    main()
