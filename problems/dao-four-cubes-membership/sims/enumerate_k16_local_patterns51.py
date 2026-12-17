#!/usr/bin/env python3
"""Enumerate necessary arithmetic k=16 repeated-factor patterns.

This is not a geometric realizability test. A repeated factor has multiplicity
r>=2, degree c, and contact m with L_i satisfying m == c (mod 3),
1<=m<=4c. Its contribution is r*m. The remaining simple components through
p are lines, at most four by the sharpened polar-cubic bound.
"""
from collections import defaultdict

PROFILES = [
    (0, 4, 17), (0, 5, 15), (0, 6, 13),
    (1, 5, 16), (1, 6, 14),
    (2, 5, 17), (2, 6, 15), (2, 7, 13),
]
FACTORS = sorted(
    (r, c, (r - 1) * c, (r - 2) * c)
    for r in (2, 3, 4)
    for c in range(1, 7)
    if (r - 1) * c <= 7 and (r - 2) * c <= 2
    and not (r == 3 and c > 2) and not (r == 4 and c > 1)
)

def factorizations(target_d, target_h):
    out = []
    def visit(start, chosen, d, h, support):
        if (d, h) == (target_d, target_h):
            out.append(tuple(chosen))
            return
        if d > target_d or h > target_h or support > 6:
            return
        for j in range(start, len(FACTORS)):
            r, c, dd, hh = FACTORS[j]
            visit(j, chosen + [(r, c)], d + dd, h + hh, support + c)
    visit(0, [], 0, 0, 0)
    return out

def local_patterns(factors):
    out = set()
    def visit(i, through, outside, contact):
        if i == len(factors):
            n1 = 16 - contact
            repeated_transverse_lines = sum(1 for r, c, m in through if c == 1 and m == 1)
            if through and 0 <= n1 <= 4 and n1 + repeated_transverse_lines <= 4:
                out.add((n1, tuple(through), tuple(outside)))
            return
        r, c = factors[i]
        visit(i + 1, through, outside + [(r, c)], contact)
        for m in range(1, min(4 * c, 16 // r) + 1):
            if m % 3 == c % 3 and contact + r * m <= 16:
                visit(i + 1, through + [(r, c, m)], outside, contact + r * m)
    visit(0, [], [], 0)
    return sorted(out)

def main():
    total_factors = total_patterns = 0
    for h, d, sigma in PROFILES:
        fs = factorizations(d, h)
        patterns = set()
        for factors in fs:
            patterns.update(local_patterns(factors))
        if not patterns:
            raise AssertionError(f"no local patterns for profile {(h, d, sigma)}")
        total_factors += len(fs)
        total_patterns += len(patterns)
        by_n1 = defaultdict(int)
        for n1, _, _ in patterns:
            by_n1[n1] += 1
        print(f"(H2,D,sigma)=({h},{d},{sigma}): {len(fs)} factorization(s), "
              f"{len(patterns)} local pattern(s); N1 counts={dict(sorted(by_n1.items()))}")
        for n1, through, outside in sorted(patterns)[:5]:
            print(f"  example: N1={n1}, through={list(through)}, outside={list(outside)}")
    print(f"TOTAL: {total_factors} factorization(s), {total_patterns} local pattern(s)")

if __name__ == "__main__":
    main()
