#!/usr/bin/env python3
"""Deterministic numerical sanity check; not part of the analytic proof."""
import math
import random
import statistics

L = 1.0
M = 0.5
SAMPLES = 128
GRID = 8192
SEED = 20261215


def mean_ratio(frequency: float) -> float:
    rng = random.Random(SEED)
    ratios = []
    for _ in range(SAMPLES):
        a, b = rng.gauss(0.0, 1.0), rng.gauss(0.0, 1.0)
        values, weights = [], []
        for i in range(GRID):
            x = L * i / GRID
            s, c = math.sin(frequency * x), math.cos(frequency * x)
            h = (a * c + b * s) / frequency
            hp = -a * s + b * c
            values.append(h - M * x)
            weights.append(math.sqrt(1.0 + hp * hp))

        # A sampled point is certainly blocked if future sampled values
        # straddle its level. This discrete test is only a sanity check.
        future_min = [math.inf] * GRID
        future_max = [-math.inf] * GRID
        lo, hi = math.inf, -math.inf
        for i in range(GRID - 1, -1, -1):
            future_min[i], future_max[i] = lo, hi
            lo, hi = min(lo, values[i]), max(hi, values[i])

        numerator = denominator = 0.0
        for i, value in enumerate(values):
            w = weights[i]
            denominator += w
            if value < future_min[i] - 1e-12 or value > future_max[i] + 1e-12:
                numerator += w
        ratios.append(numerator / denominator)
    return statistics.mean(ratios)


def main() -> None:
    low = mean_ratio(0.01)
    high_frequency = 32.0 * math.pi / L
    high = mean_ratio(high_frequency)
    period = 2.0 * math.pi / high_frequency
    event_probability = math.exp(-math.pi**2 * M**2 / 2.0) - math.exp(-2.0 * math.pi**2 * M**2)
    analytic_gap = event_probability / (4.0 * math.sqrt(1.0 + 4.0 * math.pi**2 * M**2))
    assert period <= L / 16.0
    assert 0.0 < analytic_gap < 1.0
    print(f"low-frequency sampled mean ratio:  {low:.6f}")
    print(f"high-frequency sampled mean ratio: {high:.6f}")
    print("These grid estimates are illustrative, not proof certificates.")
    assert low > 0.95
    assert high < 0.75
    assert low - high > 0.20


if __name__ == "__main__":
    main()
