#!/usr/bin/env python3
"""Independent finite checks for the mod-11 arithmetic-row reduction."""
N, P = 2000, 11

def phase_interval(d, k):
    lo = max(1, N + 1 - k*d)
    hi = min(d, N - (k-1)*d)
    return range(lo, hi + 1)

def check_residue_structure():
    checked = 0
    for d in range(201, 630):
        if d <= 222:
            lengths = (9,)
        elif d <= 500:
            b = N // d
            lengths = (b, b+1)
        else:
            lengths = (4,)
        for k in lengths:
            for a in phase_interval(d, k):
                residues = {(a+j*d) % P for j in range(k)}
                if d % P:
                    assert len(residues) == k, (a, d, k, residues)
                else:
                    assert len(residues) == 1, (a, d, k, residues)
                checked += 1
    return checked

def main():
    checked = check_residue_structure()
    middle = range(223, 501)
    assert sum(N // d for d in middle) == 1492
    assert N - 4*9 - 93*4 - 1492 == 100
    assert 4 + 278 + 93 == 375
    assert sum(x % P == 0 for x in range(1, N+1)) == 181
    print(f"PASS: {checked} admissible rows; 181 multiples of 11; H=93 budget exact")

if __name__ == "__main__":
    main()
