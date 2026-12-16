from itertools import combinations_with_replacement
from collections import Counter


def bigraphic(left, right):
    """Gale-Ryser test for two finite nonnegative degree sequences."""
    if sum(left) != sum(right):
        return False
    left = sorted(left, reverse=True)
    right = sorted(right, reverse=True)
    if any(d > len(right) for d in left):
        return False
    if any(d > len(left) for d in right):
        return False
    prefix = 0
    for k, d in enumerate(left, 1):
        prefix += d
        if prefix > sum(min(k, e) for e in right):
            return False
    return True


def brute_bdr(degrees):
    """Reference algorithm: enumerate all vertex bipartitions."""
    n = len(degrees)
    if n == 0:
        return True
    for mask in range(1 << n):
        left = [degrees[i] for i in range(n) if (mask >> i) & 1]
        right = [degrees[i] for i in range(n) if not ((mask >> i) & 1)]
        if bigraphic(left, right):
            return True
    return False


def bounded_histograms(capacities, total_cap):
    """Yield all count vectors x with 0<=x_i<=capacity_i and sum(x)<=total_cap."""
    current = [0] * len(capacities)

    def visit(i, remaining):
        if i == len(capacities):
            yield tuple(current)
            return
        for count in range(min(capacities[i], remaining) + 1):
            current[i] = count
            yield from visit(i + 1, remaining - count)
        current[i] = 0

    yield from visit(0, total_cap)


def codgree_fpt_bdr(degrees):
    """FPT algorithm parameterized by r=n-1-max(degrees)."""
    n = len(degrees)
    if n == 0:
        return True
    if any(d < 0 or d > n - 1 for d in degrees):
        return False

    delta = max(degrees)
    r = n - 1 - delta
    remaining = list(degrees)
    remaining.remove(delta)  # distinguish one maximum-degree occurrence

    high = [d for d in remaining if d > r + 1]
    h = len(high)
    if h > r:
        return False

    low_counts = Counter(d for d in remaining if d <= r + 1)
    capacities = [low_counts[d] for d in range(r + 2)]

    for counts in bounded_histograms(capacities, r - h):
        left = [delta] + high
        for d, count in enumerate(counts):
            left.extend([d] * count)

        right = list(remaining)
        for d, count in enumerate(counts):
            for _ in range(count):
                right.remove(d)

        if bigraphic(left, right):
            return True
    return False


def exhaustive_check(max_n=8):
    tested = 0
    for n in range(1, max_n + 1):
        for degrees in combinations_with_replacement(range(n), n):
            expected = brute_bdr(degrees)
            actual = codgree_fpt_bdr(degrees)
            tested += 1
            if actual != expected:
                raise AssertionError(
                    f"mismatch at n={n}, degrees={degrees}: "
                    f"brute={expected}, FPT={actual}"
                )
    return tested


if __name__ == "__main__":
    print(f"PASS: {exhaustive_check()} multisets checked (all n<=8)")
