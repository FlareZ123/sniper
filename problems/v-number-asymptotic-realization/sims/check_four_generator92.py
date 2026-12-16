#!/usr/bin/env python3
"""Literal k-fold sumsets: diagnostic for Agent 92's four-generator theorem."""


def params(r, v):
    if v == 1:
        return 1, r + 1, 1
    n = v - 1 + max(r - 2, 0) * ((v - 1) // 2)
    c = 2 * n + 1
    return 2, c + 2 * r, c


def main():
    total = 0
    for r in range(1, 21):
        for v in range(1, 21):
            a, B, c = params(r, v)
            A = (0, a, B, B+c)
            sums = {0}
            for k in range(1, 31):
                sums = {x + y for x in sums for y in A}
                xs = sorted(sums)
                gaps = [y - x for x, y in zip(xs, xs[1:])]
                assert min(gaps) == (2 if k < v else 1), (r,v,k,min(gaps))
                assert max(gaps) == max(c, B-a*k), (r,v,k,max(gaps))
                total += 1
    print(f"Verified literal sumsets and both extrema for {total} parameterized powers.")


if __name__ == "__main__":
    main()
