"""Exact small-k extension probe for the height-five leakage proof.

Uses only the pinned integer/Fraction recurrences in HeightFiveWitness65.py.
This first pass reports every sufficient-condition margin without assuming
that the k=22..27 proof range extends to smaller k.
"""
from HeightFiveSwitch65 import params
from HeightFiveWitness65 import thresholds, witnesses3


def main():
    all_pass = True
    for k in range(7, 22):
        e, R, U = params(k)
        w3_rows = [(r, witnesses3(k, r, U)) for r in range(R + 1)]
        min_w3 = min(v for _, v in w3_rows)
        rows = []
        min_w4 = 10**9
        min_margin = 10**9
        for r in range(1, R + 1):
            M = [thresholds(k, r, d)[-1] for d in (2, 3, 4)]
            w4 = k - r - sum(x - 1 for x in M[:2])
            margin = k - r - sum(x - 1 for x in M)
            min_w4 = min(min_w4, w4)
            min_margin = min(min_margin, margin)
            rows.append((r, M, w4, margin))
        ok = min_w3 >= 4 and min_w4 >= 2 and min_margin > 0
        all_pass = all_pass and ok
        print("K", k, "e/R/U", (e, R, U),
              "height3", w3_rows, "min3", min_w3,
              "rows", rows, "min4", min_w4,
              "min_height5_margin", min_margin, "SUFFICIENT", ok,
              flush=True)
    print("ALL_SMALL_K_SUFFICIENT", all_pass, flush=True)


if __name__ == "__main__":
    main()
