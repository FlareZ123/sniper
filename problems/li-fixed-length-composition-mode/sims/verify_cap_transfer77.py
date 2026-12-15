#!/usr/bin/env python3
"""Independent exact checks for the fixed-length maximum log-concavity proof."""
from functools import lru_cache
from itertools import product

REVIEWED_REVISION = "6827e118fe2a6fe4f9dd0c5fb0ad6345c71821fb"


@lru_cache(maxsize=None)
def coefficients(widths):
    row = [1]
    for width in widths:
        if width < 0:
            raise ValueError("negative interval width")
        nxt = [0] * (len(row) + width)
        for degree, value in enumerate(row):
            for shift in range(width + 1):
                nxt[degree + shift] += value
        row = nxt
    return tuple(row)


def bounded_count(caps, total):
    caps = tuple(caps)
    if any(cap < 0 for cap in caps):
        return 0
    row = coefficients(caps)
    return row[total] if 0 <= total < len(row) else 0


def fiber_count(pair_sum, p, q, first_total):
    lower = tuple(max(0, e - cap) for e, cap in zip(pair_sum, q))
    upper = tuple(min(e, cap) for e, cap in zip(pair_sum, p))
    if any(lo > hi for lo, hi in zip(lower, upper)):
        return 0
    widths = tuple(hi - lo for lo, hi in zip(lower, upper))
    return bounded_count(widths, first_total - sum(lower))


def first_maximum_count(n, total, maximum, first_index):
    if n < 2 or maximum < 0:
        return 0
    caps = tuple(maximum - int(i < first_index) for i in range(n - 1))
    return bounded_count(caps, total - maximum)


def exact_maximum_counts(n, total):
    return tuple(
        bounded_count((k,) * n, total)
        - bounded_count((k - 1,) * n, total)
        for k in range(total + 1)
    )


def weak_compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for tail in weak_compositions(total - first, parts - 1):
            yield (first,) + tail


def check_interval_product_lemma():
    cases = 0
    for m in range(5):
        for widths in product(range(4), repeat=m):
            row = coefficients(widths)
            degree = sum(widths)
            assert all(row[j] == row[degree - j] for j in range(degree + 1))
            assert all(row[j] <= row[j + 1]
                       for j in range((degree + 1) // 2))
            for j in range(degree + 1):
                for i in range(j, degree - j + 1):
                    assert row[i] >= row[j]
            cases += 1
    return cases


def check_cap_transfer():
    aggregate = fibers = 0
    for m in range(1, 4):
        for p in product(range(3), repeat=m):
            for gaps in product((1, 2), repeat=m):
                q = tuple(x + g for x, g in zip(p, gaps))
                for h in range(1, min(gaps) + 1):
                    p_right = tuple(x + h for x in p)
                    q_right = tuple(x - h for x in q)
                    for a in range(sum(p) + 1):
                        for b in range(sum(q) + 1):
                            if a < b + h:
                                continue
                            left = bounded_count(p, a) * bounded_count(q, b)
                            right = bounded_count(p_right, a - h) * bounded_count(q_right, b + h)
                            assert left <= right, (p, q, h, a, b, left, right)
                            aggregate += 1
                            for e in product(*(range(x + y + 1) for x, y in zip(p, q))):
                                if sum(e) != a + b:
                                    continue
                                left_fiber = fiber_count(e, p, q, a)
                                right_fiber = fiber_count(e, p_right, q_right, a - h)
                                assert left_fiber <= right_fiber, (p, q, h, a, b, e, left_fiber, right_fiber)
                                fibers += 1
    return aggregate, fibers


def check_first_maximum_decomposition():
    pairs = decompositions = distributions = 0
    for n in range(2, 9):
        for total in range(26):
            counts = exact_maximum_counts(n, total)
            for k, count in enumerate(counts):
                pieces = tuple(first_maximum_count(n, total, k, t) for t in range(n))
                assert sum(pieces) == count, (n, total, k, pieces, count)
                decompositions += 1
            for k in range(1, total):
                left = tuple(first_maximum_count(n, total, k - 1, t) for t in range(n))
                middle = tuple(first_maximum_count(n, total, k, t) for t in range(n))
                right = tuple(first_maximum_count(n, total, k + 1, t) for t in range(n))
                for t in range(n):
                    for u in range(n):
                        assert left[t] * right[u] <= middle[t] * middle[u], (n, total, k, t, u)
                        pairs += 1
            for k in range(total + 1):
                previous = counts[k - 1] if k else 0
                following = counts[k + 1] if k < total else 0
                assert counts[k] * counts[k] >= previous * following
                if n >= 3 and counts[k]:
                    assert counts[k] * counts[k] > previous * following
            distributions += 1
    return pairs, decompositions, distributions


def check_literal_enumeration():
    cases = 0
    for n in range(1, 6):
        for total in range(11):
            literal = [0] * (total + 1)
            for composition in weak_compositions(total, n):
                literal[max(composition)] += 1
            assert tuple(literal) == exact_maximum_counts(n, total), (n, total, literal)
            cases += 1
    return cases


def check_strict_witness():
    witnesses = 0
    for m in range(2, 13):
        for k in range(1, 31):
            for residual in range(1, m * k):
                quotient, remainder = divmod(residual, k)
                if remainder == 0:
                    s, v = k, quotient - 1
                elif quotient <= m - 2:
                    s, v = remainder, quotient
                else:
                    s, v = k + remainder, quotient - 1
                e = (s, s) + (2 * k,) * v + (0,) * (m - 2 - v)
                assert len(e) == m and sum(e) == 2 * residual
                assert 1 <= s < 2 * k and 0 <= v <= m - 2
                left = fiber_count(e, (k - 1,) * m, (k + 1,) * m, residual + 1)
                right = fiber_count(e, (k,) * m, (k,) * m, residual)
                assert right > left, (m, k, residual, s, v, e, left, right)
                witnesses += 1
    return witnesses


def main():
    interval_cases = check_interval_product_lemma()
    aggregate, fibers = check_cap_transfer()
    pairs, decompositions, distributions = check_first_maximum_decomposition()
    literal = check_literal_enumeration()
    witnesses = check_strict_witness()
    print(f"reviewed proof revision: {REVIEWED_REVISION}")
    print(f"interval-product vectors: {interval_cases}")
    print(f"aggregate cap transfers: {aggregate}")
    print(f"fixed-pair-sum fiber comparisons: {fibers}")
    print(f"first-maximum cross-term inequalities: {pairs}")
    print(f"first-maximum decompositions: {decompositions}")
    print(f"exact maximum distributions: {distributions}")
    print(f"literal composition enumerations: {literal}")
    print(f"strict-fiber witnesses: {witnesses}")
    print("ALL INDEPENDENT EXACT CHECKS PASSED")


if __name__ == "__main__":
    main()
