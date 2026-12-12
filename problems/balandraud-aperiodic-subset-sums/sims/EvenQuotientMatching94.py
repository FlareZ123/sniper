#!/usr/bin/env python3
"""Eliminate all 121 even-quotient rows from ShortSection94.py output."""
from collections import Counter
import sys


def F(m):
    return 1 + (m+1)**2//4


def cap(m, r):
    return max(a for a in range(m+1) if r*F(a) < F(m))


def main():
    rows = [tuple(map(int, line.split())) for line in sys.stdin if line.strip()]
    assert len(rows) == len(set(rows)) == 147
    counts = Counter()
    even = odd = 0
    for row in rows:
        m, M, u, b, a, c = row
        assert c == 1 and b >= 8
        q = M//4
        if a == 1:
            assert q % 2 == 1
            print(*row)
            odd += 1
            continue
        even += 1
        n = m-4
        assert q % 2 == 0 and 4*n-8 > q
        assert m-cap(m, 2)-4 >= 2
        for h in range(1, q):
            if q % h:
                continue
            r = q//h
            ell = (r+2)//4
            if h % 2 == 0:
                assert n > ell*(h//2)+1, row+(h,)
                counts['even period'] += 1
            elif n > ell*h:
                counts['odd capacity'] += 1
            elif r == 2:
                counts['odd index2'] += 1
            elif ell <= 2 and r % 2 == 0 and r//2 > 1 and m-u-8 > cap(m, r//2):
                counts['odd two cosets'] += 1
            elif n == ell*h and ell % 2 == 0:
                counts['odd full even cosets'] += 1
            else:
                raise AssertionError((row,h,r,ell))
    assert (even,odd) == (121,26)
    assert counts == {'even period':643, 'odd capacity':312, 'odd index2':40,
                      'odd two cosets':1, 'odd full even cosets':1}
    print(dict(counts), 'even closed',even,'odd residual',odd,file=sys.stderr)


if __name__ == '__main__':
    main()
