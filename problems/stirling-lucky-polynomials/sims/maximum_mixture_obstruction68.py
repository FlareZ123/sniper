#!/usr/bin/env python3
"""Exact obstruction to arbitrary mixtures of terminal maximum columns.

Uses the literal binary gap-insertion implementation in the companion checker.
No numerical root calculations or previously saved J table are used.
"""

from terminal_state_obstruction68 import binary_rows, deficits


def main():
    columns = None
    previous_total = None
    for n, states in enumerate(binary_rows(10)):
        total = tuple(sum(p[k] for p in states.values()) for k in range(n + 1))
        if n == 9:
            previous_total = total
        if n != 10:
            continue
        columns = [[0] * 11 for _ in range(11)]
        for state, counts in states.items():
            maximum = max(deficits(state))
            for k, count in enumerate(counts):
                columns[maximum][k] += count
        assert columns[10] == [0] + list(previous_total)
    assert columns is not None
    mountain = columns[1]
    boundary = columns[10]
    assert mountain == [0, 362880, 5248755, 24651270, 47634222,
                        38260214, 11113342, 921095, 26336, 285, 1]
    assert boundary == [0, 0, 40320, 691143, 3967714, 9962121,
                        11722471, 6390110, 1530568, 150116, 4862]
    mixture = [30 * a + b for a, b in zip(mountain, boundary)]
    assert mixture[7:10] == [34022960, 2320648, 158666]
    defect = mixture[8] ** 2 - mixture[7] * mixture[9]
    assert defect == -12879831456
    print("maximum_one=" + repr(mountain))
    print("maximum_ten=" + repr(boundary))
    print("mixture_weights=(30,1), selected maxima=(1,10)")
    print("rank_7_8_9=" + repr(mixture[7:10]))
    print("log_concavity_defect=" + str(defect))
    print("PASS: arbitrary nonnegative mixtures of actual maximum columns need not be log-concave")
    print("The unweighted global Stirling polynomial is a different polynomial.")


if __name__ == "__main__":
    main()
