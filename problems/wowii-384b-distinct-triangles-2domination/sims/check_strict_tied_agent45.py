#!/usr/bin/env python3
"""Exact coverage conditional on inherited m2 compact certificate and theorems."""
from collections import Counter
from check_regular_two_marker_agent52 import records, regular
from check_nonregular_z_exchange_agent36 import excluded as excluded36
from check_single_strict_tight_agent45 import excluded as excluded45

def excluded(p):
    return tuple(p[:4]) == (1,0,1,0)

def main():
    rows=[(h,p) for h,p in records(2) if h>=17 and not regular(p) and not excluded36(p) and not excluded45(p)]
    assert Counter(h for h,p in rows)=={17:16,19:9,21:6,23:4}
    removed=[(h,p) for h,p in rows if excluded(p)]
    assert Counter(h for h,p in removed)=={17:8,19:6,21:4,23:4}
    assert Counter(p[5] for h,p in removed)=={2:11,3:11}
    rest=[(h,p) for h,p in rows if not excluded(p)]
    assert Counter(h for h,p in rest)=={17:8,19:3,21:2}
    assert len(rest)==13
    print("strict-plus-tied: 22 of 35 m2 eliminated; 13 remain")
    print("h counts:",sorted(Counter(h for h,p in rest).items()))
    print("total residue: 650 m1 + 13 m2 = 663")

if __name__=="__main__":
    main()
