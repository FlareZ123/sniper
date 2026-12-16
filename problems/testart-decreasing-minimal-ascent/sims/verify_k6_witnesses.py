#!/usr/bin/env python3
"""Independent checker for the pair-deletion witnesses emitted by the C++ search."""
import csv
import sys

K = 6

def verify(row, line_number):
    profile, case_tag, d_s, protected_s, A_s, i_s, j_s, word_s = row
    d = int(d_s)
    protected = int(protected_s)
    A = int(A_s)
    i = int(i_s)
    j = int(j_s)
    word = [int(x) for x in word_s.split()]

    assert d >= 2, (line_number, "too few prefix ranks")
    assert 0 <= i < j < d, (line_number, "invalid deleted ranks")
    assert protected == -1 or 0 <= protected < d
    assert i != protected and j != protected
    assert all(0 <= x < d for x in word)

    # Reconstruct the conservative upper bound for each original value rank.
    cap = [x + K - 1 - (1 if protected >= 0 else 0) for x in range(d)]
    original_ascents = 0
    previous = -1
    for x in word:
        if previous >= 0 and previous < x:
            original_ascents += 1
        cap[x] = min(cap[x], original_ascents)
        previous = x
    for x in range(d - 2, -1, -1):
        cap[x] = min(cap[x], cap[x + 1] - 1)
    assert original_ascents == A, (line_number, "wrong final ascent count")

    # Check every retained prefix entry after deleting the two complete
    # non-tail value classes and order-compressing the remaining values.
    filtered_ascents = 0
    filtered_previous = -1
    deleted_count = 0
    for x in word:
        if x == i or x == j:
            deleted_count += 1
            continue
        if filtered_previous >= 0 and filtered_previous < x:
            filtered_ascents += 1
        deleted_lower = int(i < x) + int(j < x)
        assert filtered_ascents >= cap[x] - deleted_lower, (
            line_number, "filtered prefix violates conservative value bound",
            profile, case_tag, x, filtered_ascents, cap[x], deleted_lower
        )
        filtered_previous = x

    assert deleted_count >= 2, (line_number, "deletion was not proper")
    assert filtered_previous >= 0, (line_number, "empty filtered prefix")
    assert filtered_ascents >= A - 2, (
        line_number, "first decreasing-tail entry is not admissible"
    )

def main(path):
    count = 0
    with open(path, newline="", encoding="utf-8") as source:
        for line_number, row in enumerate(csv.reader(source), 1):
            if not row:
                continue
            assert len(row) == 8, (line_number, "bad certificate row")
            verify(row, line_number)
            count += 1
    print(f"independent witness checker: verified {count} pair-deletion certificates")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify_k6_witnesses.py CERTIFICATE.csv")
    main(sys.argv[1])
