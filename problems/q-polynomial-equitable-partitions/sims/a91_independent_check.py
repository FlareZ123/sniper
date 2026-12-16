#!/usr/bin/env python3
"""Independent exact-arithmetic checks for A91's discrete witness data.

This is corroborating computation only. It does not prove the infinite
additive-generation or character-obstruction lemmas.
"""
from itertools import product
from math import gcd, lcm


def generated_units(m: int) -> set[int]:
    """Closure of 1 under negation and unit-valued addition modulo odd m."""
    if m == 1:
        return {0}
    units = {x for x in range(m) if gcd(x, m) == 1}
    generated = {1 % m}
    changed = True
    while changed:
        changed = False
        for x in tuple(generated):
            y = (-x) % m
            if y not in generated:
                generated.add(y)
                changed = True
        snapshot = tuple(generated)
        for x in snapshot:
            for y in snapshot:
                z = (x + y) % m
                if z in units and z not in generated:
                    generated.add(z)
                    changed = True
    return generated


def main() -> None:
    failures = []
    for modulus in range(3, 500, 2):
        actual = generated_units(modulus)
        expected = {x for x in range(modulus) if gcd(x, modulus) == 1}
        if actual != expected:
            failures.append((modulus, sorted(expected - actual)))
    assert not failures, failures
    print("additive-generation closure: all odd moduli 3..499 passed")

    small_primes = [
        p for p in range(3, 37, 2)
        if all(p % k for k in range(2, int(p**0.5) + 1))
    ]
    primitive_roots = {
        3: 2, 5: 2, 7: 3, 11: 2, 13: 2,
        17: 3, 19: 2, 23: 5, 29: 2, 31: 3,
    }
    logs = {}
    local_possible = []
    for p in small_primes:
        root = primitive_roots[p]
        log = {pow(root, e, p): e for e in range(p - 1)}
        assert set(log) == set(range(1, p))
        logs[p] = log
        exponents = []
        for exponent in range(p - 1):
            valid = True
            for x in range(1, p - 1):
                square_x = log[x] % 2 == 0
                square_x1 = log[x + 1] % 2 == 0
                square_two = log[2] % 2 == 0
                if square_x and square_x1 != square_two:
                    k = exponent * log[x] % (p - 1)
                    if k == 0 or (3 * k) % (p - 1) != 0:
                        valid = False
                        break
            if valid:
                exponents.append(exponent)
        if exponents:
            local_possible.append(p)

    expected_possible = [3, 5, 7, 13, 19]
    assert local_possible == expected_possible, local_possible
    print("local possible primes:", local_possible)

    active_sets = []
    for mask in range(1, 1 << len(local_possible)):
        primes = [
            local_possible[i] for i in range(len(local_possible))
            if mask & (1 << i)
        ]
        parity_minus_one = sum((p - 1) // 2 for p in primes) % 2
        parity_two = sum(logs[p][2] for p in primes) % 2
        if parity_minus_one == 0 and parity_two == 0:
            active_sets.append(tuple(primes))

    witnesses = {
        (3, 19): (18, [(1, 4), (1, 6)]),
        (5, 13): (12, [(2, 8)]),
        (3, 5, 7): (12, [(1, 2, 5), (1, 1, 2)]),
        (3, 7, 13): (12, [(1, 3, 2), (1, 1, 3)]),
        (5, 7, 19): (36, [(2, 1, 3), (1, 1, 6)]),
        (7, 13, 19): (36, [(1, 2, 2), (1, 3, 7)]),
        (3, 5, 13, 19): (36, [(1, 2, 8, 1)]),
    }
    assert set(active_sets) == set(witnesses), active_sets
    print("active sets:", active_sets)

    def char_exp(order, primes, exponents, values):
        return sum(
            (order // (p - 1)) * a * logs[p][x]
            for p, a, x in zip(primes, exponents, values)
        ) % order

    def nontrivial_cube(order, exponent):
        return exponent % order != 0 and (3 * exponent) % order == 0

    for primes in active_sets:
        order, points = witnesses[primes]
        assert order == lcm(*(p - 1 for p in primes))
        for point in points:
            assert all(0 < x and x + 1 < p for p, x in zip(primes, point))
            assert sum(logs[p][x] for p, x in zip(primes, point)) % 2 == 0
            assert sum(logs[p][x + 1] for p, x in zip(primes, point)) % 2 == 1

        survivors = 0
        for exponents in product(*(range(p - 1) for p in primes)):
            phases = []
            valid = True
            for point in points:
                first = char_exp(order, primes, exponents, point)
                if not nontrivial_cube(order, first):
                    valid = False
                    break
                second_values = tuple(x + 1 for x in point)
                second = char_exp(order, primes, exponents, second_values)
                phases.append((first + second) % order)
            # Necessary condition: one fixed inactive-factor phase works
            # across all witnesses. This deliberately relaxes the equation.
            if valid and len(set(phases)) == 1:
                survivors += 1
        assert survivors == 0, (primes, survivors)
        print(f"witness exponents {primes}: 0 survivors")

    print("finite character witness test: PASS")


if __name__ == "__main__":
    main()
