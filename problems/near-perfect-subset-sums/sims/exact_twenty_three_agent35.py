#!/usr/bin/env python3
"""Exact radius-23 closure, using A70's general arithmetic sieve."""
from exact_r27_40_agent70 import sieve, mixed_witness

EXPECTED = """320 43 64 sparse 35 7
342 47 38 sparse 46 11
351 67 27 sparse 33 67
400 43 25 sparse 42 43
456 31 57 sparse 30 31
540 67 3 weighted 66 67
576 43 64 sparse 42 29
612 47 34 sparse 24 21
616 61 7 weighted 60 61
630 307 7 sparse 306 300
760 83 152 sparse 52 10
768 59 2 weighted 58 59
780 41 78 sparse 40 19
855 61 19 sparse 60 61
910 31 182 sparse 16 18
920 131 2 weighted 130 131
924 71 154 sparse 36 22
936 131 26 sparse 130 131
1008 67 7 weighted 66 67
1134 43 81 sparse 42 37
1190 41 17 weighted 40 41
1210 41 242 sparse 26 41
1248 43 52 sparse 42 26
1296 37 162 sparse 10 34
1326 41 221 sparse 30 41
1386 457 22 sparse 180 105
1456 97 182 sparse 96 34
1495 83 13 weighted 82 83
1518 41 11 weighted 40 41
1540 59 11 weighted 58 59
1596 43 266 sparse 28 11"""
def main():
    counts, candidates = sieve(23)
    assert counts == [1585,458,196,196,88,59,41,31], counts
    actual = []
    for m, parity in candidates:
        witness = mixed_witness(m,23,parity)
        assert witness is not None, (m,parity)
        actual.append(" ".join(map(str,(m,*witness))))
    assert "\n".join(actual) == EXPECTED, actual
    print("Sieve:", counts)
    print(EXPECTED)
    print("PASS: no noncentral radius-23 parameter survives")
if __name__ == "__main__":
    main()
