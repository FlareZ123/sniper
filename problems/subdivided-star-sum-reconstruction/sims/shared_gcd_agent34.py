#!/usr/bin/env python3
"""Exact direct connected-subtree census for the shared-gcd construction.
The mathematical proof is independent of this diagnostic. Uses only Python stdlib.
"""
from collections import Counter
from itertools import product
from math import gcd
import random


def spectrum(root, pendant, medium, long, alphabet):
    n = len(alphabet)
    ind = {ch: j for j, ch in enumerate(alphabet)}
    zero = (0,) * n
    def add(a, b):
        return tuple(x + y for x, y in zip(a, b))
    def prefix(word):
        c = [0] * n
        out = [zero]
        for ch in word:
            c[ind[ch]] += 1
            out.append(tuple(c))
        return out
    result = Counter()
    root_vec = prefix(root)[1]
    pendant_vec = prefix(pendant)[1]
    result[pendant_vec] += 1
    p, q = prefix(medium), prefix(long)
    for arm in (p, q):
        for i in range(len(arm)):
            for j in range(i + 1, len(arm)):
                result[tuple(x-y for x, y in zip(arm[j], arm[i]))] += 1
    for a in p:
        for b in q:
            v = add(root_vec, add(a, b))
            result[v] += 1
            result[add(v, pendant_vec)] += 1
    return result


def collision(u, x, y, m, n):
    assert u == u[::-1] and x != y and 1 <= m < n
    a, b, d = u+x+y, u+y+x, u+x+x
    return (y, x, a*(m-1)+d, b*n), (y, x, b*m, a*(n-1)+d)


def verify(u, m, n, alphabet, x='0', y='1'):
    a, b = collision(u, x, y, m, n)
    g = len(u)+2
    assert len(a[2]) == len(b[2]) == m*g
    assert len(a[3]) == len(b[3]) == n*g
    assert a != b
    sa = spectrum(*a, alphabet)
    sb = spectrum(*b, alphabet)
    assert sa == sb, (u, m, n, a, b, sa-sb, sb-sa)
    k, l = m*g, n*g
    assert sum(sa.values()) == 1 + k*(k+1)//2 + l*(l+1)//2 + 2*(k+1)*(l+1)
    return sum(sa.values())


def palindrome(half, length):
    return half + half[:length//2][::-1]


def main():
    binary = tri = pairs = sets = 0
    max_order = 0
    for g in range(2, 13):
        for tup in product('01', repeat=(g-1)//2):
            u = palindrome(''.join(tup), g-2)
            for m, n in ((1,2), (1,3), (2,3), (2,5), (3,7)):
                sets += verify(u, m, n, '01')
                binary += 1
                max_order = max(max_order, (m+n)*g+2)
    # Directly cover every shared-gcd pair in a rectangular range,
    # using one palindrome and no classification/filter by adjacent gcd or residue.
    for k in range(2, 25):
        for l in range(k+1, 61):
            g = gcd(k,l)
            if g <= 1:
                continue
            sets += verify('0'*(g-2), k//g, l//g, '01')
            pairs += 1
            max_order = max(max_order, k+l+2)
    rng = random.Random(20261205)
    for _ in range(150):
        g = rng.randrange(2, 18)
        u = palindrome(''.join(rng.choice('012') for _ in range((g-1)//2)),g-2)
        m = rng.randrange(1,5)
        n = rng.randrange(m+1,8)
        x,y = rng.sample('012',2)
        sets += verify(u,m,n,'012',x,y)
        tri += 1
        max_order = max(max_order, (m+n)*g+2)
    print(f'PASS {binary} palindromic binary cases, {pairs} shared-gcd parameter pairs, {tri} ternary cases')
    print(f'{sets} connected subtrees per first-labeling census in aggregate; maximum order {max_order}')


if __name__ == '__main__':
    main()
