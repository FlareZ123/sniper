#!/usr/bin/env python3
"""Independent row-level checker of A94's rank-two terminal gates.
Input: stdout of the pinned RankTwoRefinement100.cpp executable.
No occupancy enumeration, randomization, or external dependencies.
"""
from collections import Counter
from math import isqrt, comb
import sys


def divisors(q):
    return [h for h in range(1, q + 1) if q % h == 0]


def prime(q):
    return q >= 2 and all(q % d for d in range(2, isqrt(q) + 1))


def F(m):
    return 1 + (m + 1)**2 // 4


def cap(m, r):
    return max(a for a in range(m + 1) if r*F(a) < F(m))


def first_gate(row):
    m, M, u, b, a, c = row
    q = M // 4
    t = 2**((a > 1) + (c > 1))
    k = (b - 1) // 2
    if u == 0:
        return 'symmetric'
    if b >= 4 and 2*m-q > 8 and 3*m > 2*q and 2*m-q > t:
        return 'dense-difference'
    if b >= 5 and 2*(m-1)-q > t:
        return 'two-sum'
    if 1 <= k <= m-1 and prime(q) and k*(m-1-k)+1 >= q:
        return 'prime'
    if b >= 4 and a > 1 and c == 1 and m+u > q//2+2:
        return 'involution'
    return 'residual'


def even_gate(row, reasons):
    m, M, u, b, a, c = row
    q, n = M//4, m-4
    assert a > 1 and c == 1 and b >= 8 and q % 2 == 0
    assert 4*n-8 > q and m-cap(m, 2)-4 >= 2
    for h in divisors(q)[:-1]:
        r = q//h
        ell = (r+2)//4
        if h % 2 == 0:
            assert n > ell*(h//2)+1
            reasons['even-period'] += 1
        elif n > ell*h:
            reasons['odd-capacity'] += 1
        elif r == 2:
            reasons['odd-index2'] += 1
        elif ell <= 2 and r//2 > 1 and m-u-8 > cap(m, r//2):
            reasons['odd-two-cosets'] += 1
        else:
            assert n == ell*h and ell % 2 == 0
            reasons['odd-full-even-cosets'] += 1


def kneser(q, n):
    return min(h*(2*((n+h-1)//h)-1) for h in divisors(q))


def odd_gate(row):
    m, M, u, b, a, c = row
    q, n, k = M//4, m-1, (b-1)//2
    assert a == c == 1 and q % 2 == 1 and k >= 3
    T = 3*n-q-6
    margin = n+(kneser(q,n)-1)*T-n*n
    if T >= 0 and margin > 0:
        return 'three', margin
    assert k >= 4 and n-u-1 >= 2
    d = n-u-1
    B0 = min(2*d-3, kneser(q,d))
    if (q,n,d) == (99,38,36):
        # If B < 69, restricted=ordinary on the paired core, and the
        # sole possible stabilizer order is 9; exactly four full cosets.
        assert [h for h in divisors(q) if h*(2*((d+h-1)//h)-1)<69] == [9]
        assert d == 4*9 and n>d and q//9==11 and prime(q//9)
        assert 9*(2*5-1)>=69 and 9*(4+5-1)>=69
        B0 = 69
    L = n//2
    assert L >= 4
    margin = comb(n,2)-((L-2)*q-(L-4)*B0)
    assert margin > 0, (row,B0,margin)
    return 'four', margin


def main():
    rows = [tuple(map(int,l.split())) for l in sys.stdin if l.strip()]
    assert len(rows) == len(set(rows)) == 433
    for m,M,u,b,a,c in rows:
        assert m>0 and M%4==0 and 0<=u<=m and (m-u)%2==0
        assert b>=0 and a>=c>=1 and M%(2**(a+c))==0
        assert (M//(2**(a+c)))%2==1
    first = Counter(map(first_gate,rows))
    assert first == Counter({'symmetric':53,'dense-difference':89,'two-sum':74,
                            'prime':22,'involution':48,'residual':147})
    ev,od = [],[]
    for row in rows:
        if first_gate(row)=='residual':
            assert row[5]==1 and row[3]>=8
            (ev if row[4]>1 else od).append(row)
    assert (len(ev),len(od))==(121,26)
    reasons = Counter()
    for row in ev:
        even_gate(row,reasons)
    assert reasons == Counter({'even-period':643,'odd-capacity':312,'odd-index2':40,
                              'odd-two-cosets':1,'odd-full-even-cosets':1})
    results = [(row,*odd_gate(row)) for row in od]
    assert Counter(method for _,method,_ in results)==Counter({'three':22,'four':4})
    print('first:', dict(first))
    print('even:', len(ev), dict(reasons))
    for (m,M,u,b,a,c),method,margin in results:
        print(f'odd: m={m}, q={M//4}, u={u}, b={b}: {method}, margin={margin}')
    print('PASS: all 380 asymmetric rows excluded conditionally; no occupancy vectors.')


if __name__ == '__main__':
    main()
