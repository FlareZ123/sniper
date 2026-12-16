"""Exact diagnostics for the triangular unweighted PSD path family.
No finite computation is used as the all-order proof.
"""
from math import comb


def schedule(t):
    r = t * (t + 1) // 2
    g = [r] + [0] * r
    steps = 0
    for s in range(2, t + 1):
        for j in range(s - 1, 0, -1):
            for i in range(j):
                assert g[i] >= g[i + 1] + 2
                g[i] -= 1
                g[i + 1] += 1
                steps += 1
    assert g == list(range(t, 0, -1)) + [0] * (r + 1 - t)
    assert sum(g) == r
    assert all(abs(a - b) <= 1 for a, b in zip(g, g[1:]))
    assert steps == sum(i * a for i, a in enumerate(g)) == comb(t + 1, 3)
    return steps


def distinct_part_minima(max_r):
    # DP over subsets of positive distinct part lengths, exact cost min.
    infinity = max_r * max_r + 1
    dp = [0] + [infinity] * max_r
    for a in range(1, max_r + 1):
        c = a * (a - 1) // 2
        for s in range(max_r, a - 1, -1):
            dp[s] = min(dp[s], dp[s-a] + c)
    return dp


if __name__ == '__main__':
    total = sum(schedule(t) for t in range(1, 65))
    dp = distinct_part_minima(64 * 65 // 2)
    for t in range(1, 65):
        assert dp[t * (t + 1) // 2] == comb(t + 1, 3)
    print(f'64 triangular schedules, {total} exact improving slides; 64 distinct-part minima PASS')
