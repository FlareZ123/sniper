#!/usr/bin/env python3
"""Exact diagnostics for the Critic's subdivided-star full-moment theorem."""
from collections import Counter
from itertools import product
from math import gcd


def subsets(k, l):
    for start, n in ((1, 1), (2, k), (2+k, l)):
        for i in range(n):
            for j in range(i+1, n+1):
                yield tuple(range(start+i, start+j))
    for a, b, c in product(range(2), range(k+1), range(l+1)):
        yield (0,) + tuple(range(1, 1+a)) + tuple(range(2, 2+b)) + tuple(range(2+k, 2+k+c))


def spectrum(k, l, word):
    return Counter((len(h), sum(word[i] == '1' for i in h)) for h in subsets(k, l))


def check_exception(k):
    l = 2*k-1
    n = k+l+2
    d = [0, 1, -1] + [0]*(k-2) + [-1]
    d += [(-1)**(i+1) if i < k else 0 if i in (k, l) else (-1)**i for i in range(1, l+1)]
    zero = [i for i in range(n) if d[i] == 0]
    rows = [[0]*n for _ in range(n+1)]
    sums = [0]*(n+1)
    for h in subsets(k, l):
        v = sum(d[i] for i in h)
        sums[len(h)] += v
        for i in h:
            if d[i] == 0:
                rows[len(h)][i] += v
    assert not any(sums)
    def verify(size, terms):
        expected = [0]*n
        for i, v in terms:
            expected[i] += v
        assert rows[size] == expected, (k, size, rows[size], expected)
    b = lambda j: 1+j
    c = lambda j: 1+k+j
    for t in range(2, k):
        verify(n-t, [(b(k-t+1), -1), (c(l), 1)] + [(b(j), -2) for j in range(k-t+2, k)])
    verify(n-k, [(b(j), -3) for j in range(2, k)] + [(c(k), 1), (c(l), 2)])
    verify(n-k-1, [(b(j), -3) for j in range(2, k)] + [(c(k), 2), (c(l), 1)])
    verify(2, [(0, 1), (b(2), -1), (b(k-1), -1), (c(l), 1)])
    verify(k+1, [(0, -1), (c(k), 1)] + [(b(j), -2) for j in range(2, k)])
    # The listed exact rows force the sum of b's common signs to equal c_l,
    # then all c_l, c_k and root signs coincide; size k+1 forces that sign 0.
    return len(zero)


def witness(k, l):
    K = k+1
    r = (l+1) % K
    if k % 2:
        m = (k-1)//2
        if r == 1:
            t = l//K
            A = '10'*m
            return '01'+A+'0'+('00'+A)*t, '00'+A+'1'+(A[::-1]+'00')*t
        if r == K-1:
            t = (l+2)//K
            A = '01'*m
            return '01'+'0'+A+(A[::-1]+'00')*(t-1)+A[::-1], '00'+'1'+A+(A+'00')*(t-1)+A
    else:
        A = '10'*(k//2)
        if r == 1:
            t = l//K
            return '11'+A+(A[::-1]+'1')*(t-1)+A[::-1]+'0', '10'+A[::-1]+('1'+A)*t
        if r == 2:
            t = (l-1)//K
            W = ('0'+A)*t
            return '01'+A+'0'+W, '00'+A+W+'1'
    return None


if __name__ == '__main__':
    exceptions = sum(check_exception(k) for k in range(3, 32, 2))
    count = Counter()
    for k in range(2, 23):
        for l in range(k+1, 4*(k+1)+3):
            pair = witness(k, l)
            if pair is None:
                continue
            u, v = pair
            assert u != v and len(u) == len(v) == k+l+2
            assert spectrum(k, l, u) == spectrum(k, l, v), (k, l, u, v)
            count[k % 2, (l+1) % (k+1)] += 1
    print('PASS 15 odd exceptions; exact rows on', exceptions, 'common coordinates')
    print('PASS', sum(count.values()), 'full-spectrum witness pairs')
