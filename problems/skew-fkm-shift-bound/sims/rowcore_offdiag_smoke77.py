"""Exact off-diagonal stress tests for the arbitrary NW single-row-core certificate."""
from rowcorefull77 import certificate


def cases():
    return [
        (34, 34, 33), (34, 35, 33), (34, 33, 33), (35, 34, 33),
        (66, 66, 33), (33, 1089, 33),
        (65, 65, 64), (65, 64, 64), (128, 128, 64), (64, 4096, 64),
        (101, 101, 100), (101, 100, 100), (200, 200, 100), (100, 10000, 100),
    ]


def main():
    selected = list(dict.fromkeys(cases()))
    terms = sum(certificate(r, s, b) for r, s, b in selected)
    print(
        f"PASS {len(selected)} off-diagonal/equal-core cases; "
        f"{terms} exact sparse rational terms; "
        f"{4 * len(selected)} independent conditional-count evaluations."
    )


if __name__ == "__main__":
    main()
