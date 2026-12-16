"""Replay the exact complete order-nine extendable-three-matching census.
Run from any directory: python3 check_k5_lift_order9_agent93.py
Requires g++ supporting C++17 and __int128; no Python dependencies.
"""
import pathlib
import re
import subprocess
import tempfile

EXPECTED = {
    (15, 30): (19, 11912782, 137053, 21945071, 8),
    (15, 60): (21, 36532275, 368474, 56105126, 7),
    (15, 120): (16, 23601850, 195741, 30361451, 7),
    (15, 240): (6, 2287314, 15533, 2325196, 6),
    (15, 496): (15, 6716649, 50263, 7635426, 6),
}
SOURCE = pathlib.Path(__file__).with_name("check_k5_lift_order9_agent93.cpp")

def representatives(A, B):
    D = 511 ^ (A | B)
    groups = [A & ~B, B & ~A, A & B, D]
    seen = {}
    for q in range(256):
        if q.bit_count() > 4 - ((D >> 8) & 1):
            continue
        key = tuple((q & g).bit_count() for g in groups)
        if A.bit_count() == B.bit_count() and (A & 256) == (B & 256):
            key = min(key, (key[1], key[0], key[2], key[3]))
        seen.setdefault(key, q)
    return sorted(seen.values())

def main():
    with tempfile.TemporaryDirectory() as d:
        binary = pathlib.Path(d) / "check"
        subprocess.run(["g++", "-O3", "-std=c++17", str(SOURCE), "-o", str(binary)], check=True)
        for (A, B), expected in EXPECTED.items():
            n = reps = minimal = rows = largest = 0
            for q in representatives(A, B):
                line = subprocess.check_output([str(binary), str(A), str(B), str(q)], text=True).strip()
                print(line, flush=True)
                m = re.fullmatch(r"PASS (\d+),(\d+) qmiss (\d+) slice 0 268435456 reps (\d+) minimal (\d+) rows (\d+) maxcoef (\d+)", line)
                assert m, line
                a, b, q2, s, t, u, v = map(int, m.groups())
                assert (a, b, q2) == (A, B, q)
                n += 1
                reps += s
                minimal += t
                rows += u
                largest = max(largest, v)
            assert (n, reps, minimal, rows, largest) == expected
        print("PASS all 77 cases, 767064 minimal representatives, 118372270 integer matching rows")
if __name__ == "__main__":
    main()
