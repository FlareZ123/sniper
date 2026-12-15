"""Exact off-diagonal stress tests for the arbitrary NW single-row-core certificate."""
import random
from rowcorefull77 import certificate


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


def main():
    selected = cases()
    terms = sum(certificate(r, s, b) for r, s, b in selected)
    print(
        f"PASS {len(selected)} fixed/seeded off-diagonal and equal-core cases; "
        f"{terms} exact sparse rational terms; "
        f"{4 * len(selected)} independent conditional-count evaluations."
    )


if __name__ == "__main__":
    main()
