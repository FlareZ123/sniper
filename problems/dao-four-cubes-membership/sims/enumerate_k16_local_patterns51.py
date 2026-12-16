#!/usr/bin/env python3
"""Enumerate k=16 arithmetic patterns; not a geometric realizability test."""
PROFILES = [
    (0, 4, 17), (0, 5, 15), (0, 6, 13),
    (1, 5, 16), (1, 6, 14),
    (2, 5, 17), (2, 6, 15), (2, 7, 13),
]
FACTORS = sorted(
    (r, c, (r - 1) * c, (r - 2) * c)
    for r in (2, 3, 4) for c in range(1, 7)
    if (r - 1) * c <= 7 and (r - 2) * c <= 2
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
            m1 = sum(1 for _, c, m in through if c == 1 and m == 1)
            if through and 0 <= n1 <= 4 and n1 + m1 <= 4:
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
    for h2, d, sigma in PROFILES:
        fs = factorizations(d, h2)
        patterns = set()
        for factors in fs:
            patterns.update(local_patterns(factors))
        assert patterns, (h2, d, sigma)
        assert all(n1 + sum(1 for _, c, m in through if c == 1 and m == 1) <= 4
                   for n1, through, _ in patterns)
        assert not any(all(c == 1 and m == 1 for _, c, m in through)
                       for _, through, _ in patterns), (h2, d, sigma)
        total_factors += len(fs)
        total_patterns += len(patterns)
        print(f"PASS profile {(h2, d, sigma)}: {len(fs)} factorizations, {len(patterns)} patterns")
    print(f"PASS total: {total_factors} factorizations, {total_patterns} patterns")

if __name__ == "__main__":
    main()
