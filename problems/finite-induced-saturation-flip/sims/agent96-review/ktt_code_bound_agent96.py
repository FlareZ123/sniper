#!/usr/bin/env python3
"""Arithmetic regression for the multipartite code-distance lower bound."""

def ceil_div(a: int, b: int) -> int:
    return (a + b - 1) // b

for s in range(2, 10001):
    denominator = (s * s) // 4
    numerator = s * (s - 1) ** 2
    exact_bound = s + 2 + ceil_div(numerator, denominator)
    if s == 2:
        assert exact_bound == 6, (s, exact_bound)
    if s >= 3:
        assert exact_bound >= 5 * s - 5, (s, exact_bound, 5 * s - 5)

print("PASS: exact multipartite code-bound formula and n >= 5s-5 for s=3..10000")
for s in range(2, 9):
    denominator = (s * s) // 4
    numerator = s * (s - 1) ** 2
    print(f"s={s}: n >= {s + 2 + ceil_div(numerator, denominator)}")
