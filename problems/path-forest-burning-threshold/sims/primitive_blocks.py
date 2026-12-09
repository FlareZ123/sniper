#!/usr/bin/env python3
"""Exact finite core of the six-layer path-forest theorem; standard library only."""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement

PAIRS = list(combinations(range(4), 2))
# In lexicographic order, complementary pair indices sum to five.
CHOICES = {
    1: (0, 1, 2, 5), 2: (0, 1, 2, 5),
    3: (0, 1, 2, 4), 4: (0, 1, 3, 4),
    5: (0, 1, 2, 4), 6: (0, 1, 3, 4),
    7: (0, 2, 3, 4), 8: (0, 3, 4, 5),
    9: (0, 3, 4, 5),
}
A = (-5,) * 4 + (4,) * 5
B = (-4,) * 5 + (5,) * 4
COUNTS = [9, 34, 69, 87, 99, 87, 69, 34, 9]
ODD_COUNTS = [4, 18, 34, 46, 50, 46, 34, 18, 4]

def primitive(w):
    if not w or any(x == 0 for x in w) or sum(w):
        return False
    sums = {0}
    for x in w[:-1]:
        if -x in sums:
            return False
        sums |= {s + x for s in sums}
    # A proper zero-sum subset using the last entry has a proper nonempty
    # zero-sum complement not using it, so testing earlier entries suffices.
    return True

def blocks(a):
    alphabet = [x for x in range(-a, 11-a) if x]
    return [
        w for k in range(2, 11)
        for w in combinations_with_replacement(alphabet, k)
        if primitive(w)
    ]

def allocation_test(S, w):
    options = {}
    for c in combinations_with_replacement(range(4), 4):
        t = tuple(c.count(i) for i in range(4))
        d = sum(S[i] for i in c) - sum(S)
        mask = sum(1 << j for j, (a, b) in enumerate(PAIRS)
                   if t[a] and t[b])
        options.setdefault(d, []).append((t, mask))
    k = len(w)
    odd = k % 2

    @lru_cache(None)
    def search(i, capacity, mask):
        if i == k:
            return not any(capacity) and (
                not odd or any((mask >> j & 1) and
                               (mask >> (5-j) & 1) for j in range(3)))
        for t, m in options.get(w[i], []):
            if all(x <= y for x, y in zip(t, capacity)):
                rem = tuple(y-x for x, y in zip(t, capacity))
                if search(i+1, rem, (mask | m) if odd else 0):
                    return True
        return False

    return search(0, (k,)*4, 0)

def main():
    total = passed = odd_total = odd_passed = 0
    for a in range(1, 10):
        W = blocks(a)
        assert len(W) == COUNTS[a-1]
        assert sum(len(w)%2 for w in W) == ODD_COUNTS[a-1]
        choices = [(CHOICES[a], [A] if a == 5 else [])]
        if a == 5:
            choices.append(((0, 2, 3, 4), [B]))
        for S, expected in choices:
            failed = [w for w in W if not allocation_test(S, w)]
            assert failed == expected, (a, S, failed)
            total += len(W)
            passed += len(W) - len(failed)
            odd_total += sum(len(w)%2 for w in W)
            odd_passed += sum(len(w)%2 for w in W if w not in failed)
            print(a, 10-a, len(W), sum(len(w)%2 for w in W), S, failed)
    assert sorted(A+B) == sorted((-5,5)*4 + (-4,4)*5)
    assert (total, passed, odd_total, odd_passed) == (596, 594, 304, 302)
    print("PASS:", total, "range/label cases;", passed, "successful;",
          odd_passed, "successful odd central matchings; two exact exceptions.")

if __name__ == "__main__":
    main()
