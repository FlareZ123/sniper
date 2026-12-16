#!/usr/bin/env python3
"""Exact singular-coefficient lane exclusion, using the ordinary-contact lanes.

Only the scalar consequences of the geometry are tested here.
Run next to dao_ordinary_tangency50.py.
"""
from dao_ordinary_tangency50 import all_lanes, triples


def main():
    minimum = {}
    for x in all_lanes():
        k = x[:3]
        if k not in minimum or sum(x[3:]) < sum(minimum[k][3:]):
            minimum[k] = x
    # A singular reduced quartic permits at most 18 simple lines.
    candidates = [tr for tr in triples(list(minimum.values()))
                  if sum(x[1] for x in tr) <= 18]
    expected = ((0,16,0,0,0),(8,0,0,0,2),(8,0,0,0,2))
    assert candidates == [expected], candidates
    survivors = []
    for tr in candidates:
        m = 3*sum(sorted(25-2*x[0]+x[2] for x in tr)[-2:])
        t = sum(x[3]+x[4] for x in tr)
        # One node costs 72; one cusp costs 1053/8 >72.
        if 676*8*m+351*25*t+72*25*8 <= 2976*25*8:
            survivors.append(tr)
    assert not survivors, survivors
    print("PASS: singular flex cap 18 leaves one compressed lane before "
          "singularity penalty; zero after penalty >=72")


if __name__ == "__main__":
    main()
