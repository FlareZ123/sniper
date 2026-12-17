#!/usr/bin/env python3
"""Independent exact checks for the weak-composition cap-transfer proof."""
from itertools import product


def interval_coeff(widths, degree):
    row = [1]
    for width in widths:
        nxt = [0] * (len(row) + width)
        for i, value in enumerate(row):
            for j in range(width + 1):
                nxt[i + j] += value
        row = nxt
    return row[degree] if 0 <= degree < len(row) else 0


def fiber_count(e, lower_caps, upper_caps, target):
    lower = [max(0, x - q) for x, q in zip(e, upper_caps)]
    upper = [min(x, p) for x, p in zip(e, lower_caps)]
    if any(u < l for l, u in zip(lower, upper)):
        return 0
    widths = [u - l for l, u in zip(lower, upper)]
    return interval_coeff(widths, target - sum(lower))


def bounded_count(caps, total):
    row = [1]
    for cap in caps:
        nxt = [0] * (len(row) + cap)
        for i, value in enumerate(row):
            for j in range(cap + 1):
                nxt[i + j] += value
        row = nxt
    return row[total] if 0 <= total < len(row) else 0


def weak_compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in weak_compositions(total - first, parts - 1):
            yield (first,) + rest


def log_concave(a):
    return all(a[k] * a[k] >= a[k - 1] * a[k + 1]
               for k in range(1, len(a) - 1))


def main():
    fiber_checks = 0
    for m in range(1, 4):
        for p in product(range(3), repeat=m):
            for gaps in product(range(1, 4), repeat=m):
                q = tuple(x + gap for x, gap in zip(p, gaps))
                for h in range(1, min(gaps) + 1):
                    for A in range(sum(p) + 1):
                        for B in range(sum(q) + 1):
                            if A - B < h:
                                continue
                            for e in product(*(range(x + y + 1)
                                               for x, y in zip(p, q))):
                                if sum(e) != A + B:
                                    continue
                                left = fiber_count(e, p, q, A)
                                right = fiber_count(
                                    e, tuple(x + h for x in p),
                                    tuple(y - h for y in q), A - h)
                                assert right >= left, (p, q, h, A, B, e, left, right)
                                fiber_checks += 1

    aggregate_checks = 0
    for m in range(1, 5):
        for p in product(range(4), repeat=m):
            for h in range(3):
                for q in product(range(4), repeat=m):
                    if any(qi - pi < h for pi, qi in zip(p, q)):
                        continue
                    for B in range(9):
                        for A in range(B + h, 9):
                            left = bounded_count(p, A) * bounded_count(q, B)
                            right = bounded_count(tuple(x + h for x in p), A - h) * bounded_count(
                                tuple(x - h for x in q), B + h)
                            assert right >= left, (p, q, h, A, B, left, right)
                            aggregate_checks += 1

    composition_cases = 0
    for n in range(1, 6):
        for total in range(14):
            counts = [0] * (total + 1)
            for parts in weak_compositions(total, n):
                counts[max(parts)] += 1
            assert log_concave(counts), (n, total, counts)
            if n >= 3:
                for k, value in enumerate(counts):
                    if value:
                        left = counts[k - 1] if k else 0
                        right = counts[k + 1] if k + 1 < len(counts) else 0
                        assert value * value > left * right, (n, total, k, counts)
            composition_cases += 1

    print("fixed-e fiber inequalities:", fiber_checks)
    print("aggregate cap-transfer cases:", aggregate_checks)
    print("direct weak-composition cases:", composition_cases)
    print("all exact checks passed")


if __name__ == "__main__":
    main()
