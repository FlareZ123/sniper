#!/usr/bin/env python3
"""Exact O(n^3) coefficient DP from the first-high deficit projection.

At order m, let h be the one-based position of the first high letter in the
binary overflow word and d=m+1-h the number of zeros after that first high.
The state d is in {0,...,m-1}.  If the next chosen gap is B, there are m+d
choices and d is unchanged.  If it is A, each target d' in {d,...,m} is
obtained by exactly one gap and the lucky count increases by one.

b[m+1,d,k] = (m+d)b[m,d,k] + sum_{r=0}^d b[m,r,k-1].
The row coefficient a_n(k) is sum_d b[n,d,k].
"""
from math import prod


def coefficient_rows(n_max: int) -> list[list[int]]:
    if n_max < 0:
        raise ValueError("n_max must be nonnegative")
    # state[d][k], initially m=0, d=0, k=0
    state = [[1]]
    rows: list[list[int]] = []
    for m in range(n_max):
        prefix = [[0] * (m + 1) for _ in range(m + 1)]
        for d in range(m + 1):
            for k in range(m + 1):
                value = state[d][k] if d < len(state) and k < len(state[d]) else 0
                prefix[d][k] = value + (prefix[d - 1][k] if d else 0)
        nxt = [[0] * (m + 2) for _ in range(m + 1)]
        for d in range(m + 1):
            for k in range(m + 2):
                b_part = (m + d) * state[d][k] if d < len(state) and k < len(state[d]) else 0
                a_part = prefix[d][k - 1] if k else 0
                nxt[d][k] = b_part + a_part
        state = nxt
        row = [sum(state[d][k] for d in range(m + 1)) for k in range(m + 2)]
        assert sum(row) == prod(range(1, 2 * (m + 1), 2))
        rows.append(row)
    return rows


def literal_binary_row(n: int) -> list[int]:
    """Slow independent enumeration of actual binary-word insertion histories."""
    out = [0] * (n + 1)

    def visit(word: list[int], lucky: int) -> None:
        m = len(word) // 2
        if m == n:
            out[lucky] += 1
            return
        first_high = next((i + 1 for i, bit in enumerate(word) if bit == 1), 2 * m + 1)
        for gap in range(2 * m + 1):
            new_word = word[:gap] + [1, 1] + word[gap:]
            new_word[new_word.index(1)] = 0
            visit(new_word, lucky + int(gap < first_high))

    visit([], 0)
    return out


def is_unimodal(row: list[int]) -> bool:
    peak = max(range(len(row)), key=row.__getitem__)
    return (all(row[k] <= row[k + 1] for k in range(peak))
            and all(row[k] >= row[k + 1] for k in range(peak, len(row) - 1)))


def verify(n_max: int = 300, literal_max: int = 8) -> None:
    rows = coefficient_rows(n_max)
    for n in range(1, min(n_max, literal_max) + 1):
        assert rows[n - 1] == literal_binary_row(n), n
    bad = [n for n, row in enumerate(rows, 1) if not is_unimodal(row)]
    if bad:
        raise AssertionError(f"first non-unimodal row: n={bad[0]}")
    print(f"PASS: projected DP agrees with literal insertion through n={min(n_max, literal_max)}")
    print(f"PASS: exact coefficient rows n=1..{n_max} are unimodal")
    print(f"PASS: total histories equal (2n-1)!! for every computed row")


if __name__ == "__main__":
    verify()
