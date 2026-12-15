#!/usr/bin/env python3
"""Deterministic regression for the classwise-product odd-star minimax theorem.

This is numerical regression only. The analytic proof is in
im-results/classwise-product-star-minimax-agent110.md.
"""
import math
import random


def a_bound(m, x):
    n = m + 1
    return ((m - 1) * math.sqrt(2) * x + math.sqrt(n * (m * x * x + n))) / (m * x + n)


def b_bound(m, x):
    n = m + 1
    return (m * math.sqrt(2) + math.sqrt(m * (m * x * x + n))) / (m * x + n)


def crossing(m):
    n = m + 1

    def h(x):
        return math.sqrt(2) * ((m - 1) * x - m) + (math.sqrt(n) - math.sqrt(m)) * math.sqrt(m * x * x + n)

    lo, hi = math.sqrt(n / m), n / m
    assert h(lo) < 0 < h(hi)
    for _ in range(100):
        mid = (lo + hi) / 2
        if h(mid) < 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def pivot_values(m, a, b, t_left, t_right):
    n = m + 1
    p = [a] * m + [b] * n
    t = list(t_left) + list(t_right)
    r = m + n
    return [
        sum(p[i] * math.sqrt(1.0 + t[i] / t[j]) for i in range(r) if i != j)
        for j in range(r)
    ]


def main():
    rng = random.Random(11015)
    trials = 1000
    for m in (2, 3, 4, 8):
        n = m + 1
        x_star = crossing(m)
        lam = min(a_bound(m, x_star), b_bound(m, x_star))
        for _ in range(trials):
            x = math.exp(rng.uniform(-2.5, 2.5))
            b = 1.0 / (m * x + n)
            a = x * b
            left = [math.exp(rng.uniform(-5.0, 5.0)) for _ in range(m)]
            right = [math.exp(rng.uniform(-5.0, 5.0)) for _ in range(n)]
            left_sum = sum(left)
            right_sum = sum(right)
            scale = (a * a * left_sum) / (b * b * right_sum)
            right = [scale * v for v in right]
            values = pivot_values(m, a, b, left, right)
            envelope = min(a_bound(m, x), b_bound(m, x))
            assert min(values) <= envelope + 2e-11, (m, x, min(values), envelope)
            assert envelope <= lam + 2e-11, (m, x, envelope, lam)

        # The balanced two-class profile attains the envelope at x_star.
        b = 1.0 / (m * x_star + n)
        a = x_star * b
        t_left = [1.0] * m
        t_right_value = (a * a * m) / (b * b * n)
        values = pivot_values(m, a, b, t_left, [t_right_value] * n)
        assert abs(min(values) - lam) <= 2e-11, (m, min(values), lam)
        print(f"m={m}: {trials} balanced random profiles; sharp value={lam:.12f}")

    # Regression for the two finite concavity inequalities used in the proof.
    for _ in range(5000):
        k = rng.randint(2, 10)
        ts = [math.exp(rng.uniform(-4.0, 4.0)) for _ in range(k)]
        total = sum(ts)
        c = math.exp(rng.uniform(-3.0, 3.0))
        lhs = sum(math.sqrt(t * t + c * t) for t in ts)
        rhs = math.sqrt(total * total + c * k * total)
        assert lhs <= rhs + 1e-10
        C = math.exp(rng.uniform(-3.0, 3.0))
        A = math.exp(rng.uniform(-3.0, 3.0))
        lhs = sum(math.sqrt(C + A * t) for t in ts)
        rhs = k * math.sqrt(C + A * total / k)
        assert lhs <= rhs + 1e-10
    print("finite concavity regression: 5000 cases passed")


if __name__ == "__main__":
    main()
