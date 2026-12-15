"""Finite exact regressions for the fourth determinant moment cycle formula.
The all-dimensional combinatorial proof is in fourth-moment-agent128.md.
No random sampling or floating-point arithmetic is used.
"""
from collections import Counter
from itertools import permutations
from fractions import Fraction


def sign(p):
    return (-1) ** sum(p[i] > p[j] for i in range(len(p)) for j in range(i+1, len(p)))


def cycle_count(p):
    seen = set()
    count = 0
    for i in range(len(p)):
        if i not in seen:
            j = i
            size = 0
            while j not in seen:
                seen.add(j)
                j = p[j]
                size += 1
            count += size > 1
    return count


def check(n):
    perms = list(permutations(range(n)))
    signs = {p: sign(p) for p in perms}
    actual = Counter()
    for p in perms:
        for q in perms:
            # Fix the first permutation to the identity. At each column the
            # fourth value is forced if an even-multiplicity completion exists.
            r = []
            fixed = 0
            for j, (a, b) in enumerate(zip(p, q)):
                if a == b:
                    r.append(j)
                    fixed += a == j
                elif a == j:
                    r.append(b)
                elif b == j:
                    r.append(a)
                else:
                    break
            else:
                rr = tuple(r)
                if rr in signs:
                    s = signs[p] * signs[q] * signs[rr]
                    assert s == 1, (n, p, q, rr)
                    actual[fixed] += s
    expected = Counter()
    for p in perms:
        expected[sum(i == x for i, x in enumerate(p))] += 3 ** cycle_count(p)
    assert actual == expected, (n, actual, expected)
    for r in (Fraction(9, 5), Fraction(3), Fraction(5)):
        value = sum(v*r**k for k, v in expected.items())
        a, b = Fraction(1), r
        for k in range(2, n+1):
            a, b = b, (k-1+r)*b+(k-1)*(3-r)*a
        assert value == (a if n == 0 else b), (n, r, value)
    return sum(actual.values())


if __name__ == '__main__':
    for n in range(1, 7):
        print(f'n={n}: {check(n)} valid completions; all signs +; exact polynomial agrees')
