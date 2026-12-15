"""Exact supplementary regression for the marked maximal-degenerate bound."""
from itertools import combinations, product
from math import comb
from random import Random


def subsets(n, j):
    return [sum(1 << v for v in x) for x in combinations(range(n), j)]


def good(parents, mask):
    # The least selected vertex is the unique permitted source.
    left = mask & (mask - 1)
    while left:
        bit = left & -left
        v = bit.bit_length() - 1
        if not parents[v] & mask:
            return False
        left ^= bit
    return True


def coef(k, m, d):
    if d < 0 or d > m * (k - 1):
        return 0
    a = [1]
    for _ in range(m):
        b = [0] * (len(a) + k - 1)
        for i, x in enumerate(a):
            for t in range(k):
                b[i + t] += x
        a = b
    return a[d]


def lower(n, k, j, r):
    m, d = j - r + 1, n - j
    return max(0, coef(k, m, d) - (r - 2) * coef(k, m, d - k))


def check(n, k, parents, all_marks):
    count = 0
    for j in range(2, n + 1):
        good_sets = [s for s in subsets(n, j) if good(parents, s)]
        for r in range(2, j + 1):
            marks = subsets(n, r)
            if not all_marks and len(marks) > 20:
                marks = marks[:10] + marks[-10:]
            b = lower(n, k, j, r)
            for mark in marks:
                actual = sum(s & mark == mark for s in good_sets)
                assert actual >= b, (n, k, j, r, parents, mark, actual, b)
                count += 1
    return count


def sharp(n, k, r):
    j = n - k
    # 0 and the last r-1 vertices are marked.
    mark = 1 | sum(1 << v for v in range(n-r+1, n))
    unused = [s for s in subsets(n, k) if not s & mark]
    used = set()
    parents = []
    for v in range(n):
        if v <= k:
            p = (1 << v) - 1
        else:
            avail = [s for s in unused if s < (1 << v) and s not in used]
            if avail:
                p = max(avail) # uses the newly available nonmarked vertex, if any
                used.add(p)
            else:
                p = (1 << k) - 1
        parents.append(p)
    expected = min(j-1, comb(n-r, k))
    assert len(used) == expected, (n,k,r,expected,len(used))
    # In the D=k layer, every bad set has its complement equal to a
    # parent set of an eligible vertex. Conversely each such complement
    # avoids the marks, has that vertex and has the earlier mark 0.
    bad = {parents[v] for v in range(k+1,n) if not parents[v] & mark}
    assert len(bad) == expected
    assert lower(n,k,j,r) == comb(n-r,k)-expected
    if n <= 14:
        literal = sum(good(parents,s) for s in subsets(n,j) if s&mark == mark)
        assert literal == comb(n-r,k)-expected


def main():
    cases = systems = 0
    for n in range(2,7):
        for k in range(1,n):
            choices = [subsets(v,min(k,v)) for v in range(n)]
            for parents in product(*choices):
                cases += check(n,k,parents,True)
                systems += 1
    rng = Random(20261215)
    for n in range(7,11):
        for k in range(1,n):
            choices = [subsets(v,min(k,v)) for v in range(n)]
            for _ in range(6):
                parents = [rng.choice(c) for c in choices]
                cases += check(n,k,parents,False)
                systems += 1
    sharp_cases = 0
    for k in range(1,7):
        for j in range(2,11):
            for r in range(2,j+1):
                sharp(j+k,k,r)
                sharp_cases += 1
    print(f'PASS: {systems} saturated systems, {cases} marked inequalities, {sharp_cases} sharp constructions')


if __name__ == '__main__':
    main()
