"""Exact off-diagonal stress tests and local-flux inequality sweeps."""
import random
from fractions import Fraction
from rowcorefull77 import certificate, flux


def cases():
    fixed = [
        (34, 34, 33), (34, 35, 33), (34, 33, 33), (35, 34, 33),
        (66, 66, 33), (33, 1089, 33),
        (65, 65, 64), (65, 64, 64), (128, 128, 64), (64, 4096, 64),
        (101, 101, 100), (101, 100, 100), (200, 200, 100), (100, 10000, 100),
    ]
    rng = random.Random(7715)
    bs = (33, 34, 40, 64)
    for _ in range(20):
        b = rng.choice(bs)
        r = b + rng.choice((0, 1, 2, 5, b // 2))
        s = rng.choice((33, b, b + 1, r - 1, r, r + 1, 2 * b, 3 * b))
        fixed.append((r, s, b))
    return list(dict.fromkeys(fixed))


def local_flux_sweep():
    cases = 0
    coefficients = 0
    for c in range(33, 101):
        for s in range(33, c + 1):
            caps = {max(c, s - 1)}
            if c >= 34:
                caps.add(c - 1)
            for K in caps:
                local = flux(c, s, K)
                cases += 1
                coefficients += sum(len(v) for v in local.values())
    return cases, coefficients


def top_previous_sweep():
    cases = 0
    for c in range(34, 101):
        K = c - 1
        for s in range(33, c + 1):
            top, previous = flux(c, s, K), flux(c - 1, s, K)
            assert top.keys() == previous.keys()
            for S in top:
                for x, y in zip(top[S], previous[S]):
                    assert x <= Fraction(3 * K, 4) * y
            cases += 1
    return cases


def main():
    selected = cases()
    terms = sum(certificate(r, s, b) for r, s, b in selected)
    local_cases, local_coefficients = local_flux_sweep()
    rank_cases = top_previous_sweep()
    print(
        f"PASS {len(selected)} fixed/seeded global triples; "
        f"{terms} sparse rational terms; {4 * len(selected)} conditional-count checks; "
        f"{local_cases} local-flux cases/{local_coefficients} exact coefficients; "
        f"{rank_cases} top/previous comparisons."
    )


if __name__ == "__main__":
    main()
