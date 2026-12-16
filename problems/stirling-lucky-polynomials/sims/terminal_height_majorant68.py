#!/usr/bin/env python3
"""Replay the terminal height majorant against literal binary insertion."""

from math import factorial

from terminal_state_obstruction68 import binary_rows, deficits


def first_defect_functional(H):
    p = 0
    result = 0
    for i, h in enumerate(H, 1):
        r = i - h
        if i >= 2:
            if h == H[i - 2]:
                p += 1
            elif r <= 1:
                p = 0
        result += r * p
    return result


def main():
    checked = 0
    for n, states in enumerate(binary_rows(8)):
        for word, coefficients in states.items():
            H = deficits(word)
            R = max((i - h for i, h in enumerate(H, 1)), default=0)
            height = maximum = 0
            for bit in word:
                height += 1 if bit == 0 else -1
                maximum = max(maximum, height)
            assert height == 0
            if n:
                assert R == maximum - 1, (word, H, R, maximum)
                assert first_defect_functional(H) == coefficients[n - 1]
            weighted_majorant = height_majorant = [1]
            weighted_scale = 0
            for i, h in enumerate(H, 1):
                weight = (i - 1) * (i - h)
                weighted_scale += weight
                out = weighted_majorant + [0]
                height_out = height_majorant + [0]
                for d, coefficient in enumerate(weighted_majorant):
                    out[d + 1] += weight * coefficient
                for d, coefficient in enumerate(height_majorant):
                    height_out[d + 1] += (i - 1) * R * coefficient
                weighted_majorant, height_majorant = out, height_out
            height_scale = R * n * (n - 1) // 2
            for d, coefficient in enumerate(reversed(coefficients)):
                assert coefficient <= weighted_majorant[d] <= height_majorant[d], (n, H, d)
                assert factorial(d) * coefficient <= weighted_scale ** d <= height_scale ** d, (n, H, d)
                if H == (1,) * n:
                    assert factorial(d) * coefficient * 3 ** d <= n ** (3 * d), (n, d)
            assert coefficients[n] == 1
            checked += 1
        print(f"n={n} terminal_states={len(states)} all_coefficients=PASS")
    print(f"PASS: {checked} terminal states; exact functional and both majorants")


if __name__ == "__main__":
    main()
