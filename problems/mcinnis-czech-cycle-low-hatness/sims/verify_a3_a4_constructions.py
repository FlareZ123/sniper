#!/usr/bin/env python3
"""Exhaustive finite checks of Agent4's A3/A4 constructive strategies.

This checks only the displayed constructions on the finite palette patterns
listed below. It is not a proof of the arbitrary-length necessity arguments.
Uses only Python's standard library.
"""
import itertools

BITS = {0: (0, 0), 1: (1, 1), 2: (0, 1), 3: (1, 0)}
FROM_BITS = {v: k for k, v in BITS.items()}
PI = {0: 1, 1: 0, 2: 3, 3: 2}


def a3_guesses(x, h):
    n = len(h)
    a, b, z = x[0], x[1], x[-1]
    omitted = 0 if b == 0 or z == 0 else (1 if b == 1 or z == 1 else 2)
    out = [set(range(3)) - {omitted}]
    if a in (0, 1):
        gb = a
    else:
        c_left, _ = BITS[x[2]]
        gb = next(k for k in (2, 3) if BITS[k][1] == c_left)
    out.append({gb})
    for i in range(2, n - 1):
        r_left = BITS[x[i - 1]][1]
        l_right = BITS[x[i + 1]][0]
        guess = FROM_BITS[(1 - r_left, l_right)]
        if guess >= h[i]:
            guess = 0
        out.append({guess})
    if a in (0, 1):
        gz = a
    else:
        _, r_y = BITS[x[-2]]
        gz = next(k for k in (2, 3) if BITS[k][0] != r_y)
    out.append({gz})
    return out


def verify_a3(h):
    checked = 0
    for x in itertools.product(*[range(v) for v in h]):
        guesses = a3_guesses(x, h)
        assert any(x[i] in guesses[i] for i in range(len(h))), (h, x, guesses)
        checked += 1
    return checked


def a4_guesses(x, h):
    n = len(h)
    a, b, z = x[0], x[1], x[-1]
    omitted = {b, z} if b != z else {b, PI[b]}
    out = [set(range(4)) - omitted]
    c, d, xx, y = x[2], x[3], x[-3], x[-2]
    out.append({PI[a] if c == (a % 2) else a})
    out.append({2 if d == 2 else b % 2})
    if c in (0, 1):
        gd = 2
    else:
        l_next = BITS[x[4]][0]
        gd = next(k for k in (0, 1) if BITS[k][1] == l_next)
    out.append({gd})
    for i in range(4, n - 3):
        r_left = BITS[x[i - 1]][1]
        l_right = BITS[x[i + 1]][0]
        guess = FROM_BITS[(1 - r_left, l_right)]
        if guess >= h[i]:
            guess = 0
        out.append({guess})
    if y in (0, 1):
        gx = 2
    else:
        r_prev = BITS[x[-4]][1]
        gx = next(k for k in (0, 1) if BITS[k][0] != r_prev)
    out.append({gx})
    out.append({2 if xx == 2 else z % 2})
    out.append({PI[a] if y == (a % 2) else a})
    return out


def verify_a4(h):
    checked = 0
    for x in itertools.product(*[range(v) for v in h]):
        guesses = a4_guesses(x, h)
        assert len(guesses) == len(h), (h, len(guesses))
        assert any(x[i] in guesses[i] for i in range(len(h))), (h, x, guesses)
        checked += 1
    return checked


def main():
    for n in range(4, 9):
        total = 0
        for interior in itertools.product((3, 4), repeat=n - 3):
            total += verify_a3([3, 4, *interior, 4])
        print(f"A3: n={n}, all palette patterns, assignments={total}")

    for n in range(7, 10):
        total = 0
        for middle in itertools.product((3, 4), repeat=n - 7):
            total += verify_a4([4, 4, 3, 3, *middle, 3, 3, 4])
        print(f"A4: n={n}, all middle patterns, assignments={total}")

    for middle in ((3, 3, 3), (4, 4, 4), (3, 4, 3)):
        h = [4, 4, 3, 3, *middle, 3, 3, 4]
        print(f"A4: n=10, middle={middle}, assignments={verify_a4(h)}")


if __name__ == "__main__":
    main()
