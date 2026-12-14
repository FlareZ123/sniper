#!/usr/bin/env python3
"""Exact bounded checks of the all-b inclusive translation; not a universal proof."""

def add(a, b):
    out = [0] * max(len(a), len(b))
    for i, value in enumerate(a):
        out[i] += value
    for i, value in enumerate(b):
        out[i] += value
    return out


def trim(a):
    while len(a) > 1 and not a[-1]:
        a.pop()
    return a


def main():
    # These are the exact bounds of the diagnostic used in the manuscript.
    limit = 18 * 2**7
    rows = [[1]]
    for n in range(1, limit + 1):
        rows.append(add(rows[-1], [0] + rows[n // 2]))
    count = 0
    for b in range(18):
        for m in range(8):
            for r in range(2**m + 1):
                rhs = [0]
                for k in range(min(m + 1, len(rows[r]))):
                    kernel = rows[b * 2**(m - k)]
                    rhs = add(rhs, [0] * k + [rows[r][k] * v for v in kernel])
                if len(rows[r]) > m + 1:
                    kernel = rows[(b + 1) // 2]
                    rhs = add(rhs, [0] * (m + 1) +
                              [rows[r][m + 1] * v for v in kernel])
                assert trim(rhs) == rows[b * 2**m + r], (b, m, r)
                count += 1
    assert count == 4734
    print(f"PASS arbitrary aligned inclusive translation: {count} exact cases; "
          "b=0..17, m=0..7, all closed endpoints")
    print("The all-index result is the recurrence proof, not this finite diagnostic.")


if __name__ == "__main__":
    main()
