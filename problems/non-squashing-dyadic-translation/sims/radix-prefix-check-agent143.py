#!/usr/bin/env python3
"""Independent exact diagnostic of the radix/prefix translation theorem.

This program constructs the defining recurrence directly and compares the
proposed all-index formulas; finite success is not a proof.
"""

def add(p, q):
    out = list(p) + [0] * max(0, len(q) - len(p))
    for i, c in enumerate(q):
        out[i] += c
    while len(out) > 1 and not out[-1]:
        out.pop()
    return out


def shifted(p, c, k):
    return [0] * k + [c * a for a in p]


def floor_log(n, b):
    if n == 0:
        return -1
    e, p = 0, 1
    while p * b <= n:
        p *= b
        e += 1
    return e


def check():
    inclusive = reversed_count = support = 0
    for b in range(2, 7):
        max_m, max_a = 4, 5
        limit = (max_a + 1) * b ** max_m
        rows = [[1]]
        for n in range(1, limit + 1):
            rows.append(add(rows[n - 1], [0] + rows[n // b]))
            assert len(rows[n]) == floor_log(n, b) + 2
            support += 1
        for m in range(max_m + 1):
            base = b ** m
            assert rows[base][-1] == 1
            for a in range(max_a + 1):
                for r in range(base + 1):
                    rhs = [0]
                    for k in range(min(m + 1, len(rows[r]))):
                        rhs = add(rhs, shifted(rows[a * b ** (m - k)],
                                               rows[r][k], k))
                    if len(rows[r]) > m + 1:
                        rhs = add(rhs, shifted(rows[(a + 1) // b],
                                               rows[r][m + 1], m + 1))
                    assert rhs == rows[a * base + r], (b, a, m, r, "inclusive")
                    inclusive += 1
                    if a > 0 and r < base:
                        rhs_q = [0]
                        for k, c in enumerate(rows[r]):
                            rhs_q = add(rhs_q, shifted(rows[a * b ** (m-k)][::-1],
                                                       c, 0))
                        assert rhs_q == rows[a * base + r][::-1], (b, a, m, r, "reverse")
                        reversed_count += 1
    print({"radices": [2,3,4,5,6], "prefixes": list(range(6)),
           "max_level": 4, "inclusive_pairs": inclusive,
           "reversed_pairs": reversed_count, "degree_checks": support,
           "result": "PASS"})


if __name__ == "__main__":
    check()
