"""Finite sanity check for the complementary-pair orientation partition.

This checks divisor-class occupancy patterns, not vertex-subset counts and not
the analytic/log-concavity theorem. Each ordinary gcd class is treated as
either empty or nonempty; each square-zero class is treated as a singleton
choice. All independent class patterns are enumerated for the stated range.
"""
from itertools import combinations
from math import gcd


def proper_divisors(n):
    return [d for d in range(2, n) if n % d == 0]


def phi(n):
    return sum(gcd(k, n) == 1 for k in range(1, n + 1))


def check_modulus(n):
    divisors = proper_divisors(n)
    if len(divisors) > 18:
        return None

    pairs = []
    used = set()
    for d in divisors:
        if d in used:
            continue
        e = n // d
        if e not in divisors:
            continue
        used.update((d, e))
        if d == e:  # square midpoint is the separate clique option
            continue
        # V_d has size phi(n/d); smaller (phi(d), d) is the heavier side.
        heavy, light = (d, e) if (phi(d), d) <= (phi(e), e) else (e, d)
        pairs.append((heavy, light))

    cliques = [d for d in divisors if (d * d) % n == 0]

    def conflict(d, e):
        return d != e and (d * e) % n == 0

    heavies = [heavy for heavy, _ in pairs]
    if any((h * h) % n == 0 for h in heavies):
        return ("heavy-is-clique", n, heavies)
    if any(conflict(a, b) for a, b in combinations(heavies, 2)):
        return ("heavy-heavy-conflict", n, heavies)

    checked_patterns = 0
    for mask in range(1 << len(divisors)):
        selected = {
            divisors[i] for i in range(len(divisors)) if (mask >> i) & 1
        }
        if sum(d in selected for d in cliques) > 1:
            continue
        if any(conflict(d, e) for d, e in combinations(selected, 2)):
            continue

        # J: bases whose ordinary light classes are actually occupied.
        J = {
            heavy for heavy, light in pairs
            if light in selected and light not in cliques
        }
        # U: upward closure of J in the heavy-base divisibility poset.
        U = {
            b for b, _ in pairs
            if any(b % a == 0 for a in J)
        }
        # Minimal elements of U under divisibility.
        minimal = {
            a for a in U
            if not any(
                b != a and b in U and a % b == 0
                for b, _ in pairs
            )
        }
        if not minimal <= J:
            return ("minimal-not-selected", n, selected, J, U, minimal)

        light_sides = {light for heavy, light in pairs if heavy in U}
        if any(light in cliques for light in light_sides):
            return ("light-in-U-is-clique", n, selected, U, light_sides)
        if any(conflict(a, b) for a, b in combinations(light_sides, 2)):
            return ("light-light-conflict", n, selected, U, light_sides)

        heavy_sides = {heavy for heavy, _ in pairs if heavy not in U}
        if any(
            conflict(heavy, light)
            for heavy in heavy_sides
            for light in light_sides
        ):
            return (
                "heavy-light-conflict", n, selected, U,
                light_sides, heavy_sides
            )
        if not {n // a for a in minimal} <= selected:
            return ("minimal-light-not-occupied", n, selected, U, minimal)
        if not selected <= light_sides | heavy_sides | set(cliques):
            return (
                "selected-side-outside-orientation", n, selected, U,
                light_sides, heavy_sides
            )
        checked_patterns += 1

    return checked_patterns


def main():
    checked = 0
    patterns = 0
    for n in range(4, 301):
        result = check_modulus(n)
        if isinstance(result, tuple):
            raise AssertionError(result)
        if result is not None:
            checked += 1
            patterns += result
    print(
        f"PASS: {checked} moduli <=300 with <=18 proper divisors; "
        f"{patterns} independent divisor-class occupancy patterns"
    )


if __name__ == "__main__":
    main()
