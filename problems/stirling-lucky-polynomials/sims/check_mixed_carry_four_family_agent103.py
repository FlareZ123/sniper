#!/usr/bin/env python3
"""Reproduce the mixed carry-four state family and its scalar certificate."""

from math import comb


def build_state(a: int, s: int) -> tuple[list[int], list[tuple[int, int]], list[int], list[int]]:
    if a < 10 or s < 9:
        raise ValueError("the proved family uses a >= 10 and s >= 9")
    state: list[int] = []
    cores: list[tuple[int, int]] = []
    odd_singletons: list[int] = []
    even_singletons: list[int] = []

    for _ in range(2 * a):
        start = len(state)
        state.extend([2] * s)
        state.extend([0] * (s - 1))
        state.append(1)  # inherited singleton at carry one
        state.append(0)  # closes this positive-carry block
        cores.append((start, start + 2 * s - 1))  # strip the trailing singleton
        odd_singletons.append(start + 2 * s - 1)
        state.append(1)  # isolated singleton at carry zero
        even_singletons.append(len(state) - 1)

    start = len(state)
    state.extend([2] * s)
    state.extend([0] * (s - 4))
    cores.append((start, len(state) + 4))  # include the four zero-padding coordinates

    carry = 0
    carries: list[int] = []
    for value in state:
        carry = max(0, carry + value - 1)
        carries.append(carry)

    t = (2 * a + 1) * s
    p = sum(state) - carry
    expected_n = 2 * t + 4 * a - 4
    assert len(state) == expected_n
    assert p == expected_n
    assert carry == 4
    assert state.count(2) == t
    assert state.count(1) == 4 * a
    assert len(odd_singletons) == len(even_singletons) == 2 * a
    assert all(carries[j] == 1 for j in odd_singletons)
    assert all(carries[j] == 0 for j in even_singletons)

    for lo, hi in cores:
        visible_hi = min(hi, len(state))
        doubles = [j for j in range(lo, visible_hi) if state[j] == 2]
        assert len(doubles) == s
        incoming_parities = {(carries[j] - 1) % 2 for j in doubles}
        assert incoming_parities == {0, 1}

    coefficient = 2 * comb(2 * a + 1, a + 1)
    m = t + 2 * a
    assert coefficient * m * (m - 1) <= s ** (a + 1)
    return state, cores, odd_singletons, even_singletons


if __name__ == "__main__":
    for a, s in ((10, 9), (10, 10), (11, 9), (20, 9)):
        state, cores, odd, even = build_state(a, s)
        print(
            f"a={a} s={s} n={len(state)} cores={len(cores)} "
            f"doubles={state.count(2)} odd_singletons={len(odd)} "
            f"even_singletons={len(even)}"
        )
