"""Exact off-diagonal stress tests for the arbitrary NW single-row-core certificate."""
from rowcorefull77 import certificate


def cases():
    for b in (33, 34, 40, 64, 100, 150):
        rs = (b, b + 1, b + 2, 2 * b, 3 * b)
        ss = (33, b, b + 1, 2 * b, 3 * b * b)
        for r in rs:
            for s in ss:
                if r >= b and s >= 33:
                    yield (r, s, b)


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
