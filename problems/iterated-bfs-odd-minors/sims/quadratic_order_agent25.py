#!/usr/bin/env python3
"""Exact lower-bound recurrence from the Agent25 high-root-chain theorem.
No external libraries and no floating-point bounds. This is diagnostic only;
the analytic theorem does not depend on these computations.
"""
from math import isqrt


def icbrt(n):
    lo, hi = 0, 1
    while hi**3 <= n:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**3 <= n:
            lo = mid
        else:
            hi = mid
    return lo


def sequence(K, c, check_slow=False):
    from bisect import bisect_right
    assert K >= 0 and c >= 1
    B, A, old = [1], [0], [1]
    for k in range(1, K + 1):
        u = 4*c + 3
        aj = (isqrt(u*u + 24*(k-c)) - u)//12 if k >= c else 0
        old.append(old[-1] + 2 + aj)
        base = max(B[-1] + 2, old[-1])

        def admissible(a):
            q = bisect_right(B, a, lo=1)
            if q >= k:
                return False
            D = k - q - a
            if D <= 0:
                return False
            need = a + a*a//D + 4*(k+c) + max(
                3*a+4, icbrt((k+c)*a**3)+1)
            return base >= need

        lo, hi = 0, k
        while hi-lo > 1:
            mid = (hi+lo)//2
            if admissible(mid):
                lo = mid
            else:
                hi = mid
        if check_slow and k <= 500:
            assert lo == max([0] + [a for a in range(1,k) if admissible(a)])
        A.append(lo)
        B.append(max(base, B[-1] + 2 + lo))
    return B, A, old


if __name__ == '__main__':
    sample = (10,50,100,250,500,1000,2500,5000,10000)
    for c in (1,2,5):
        B,A,old = sequence(max(sample), c, check_slow=True)
        print(f'c={c}; k, Director bound, new bound, certified a')
        for k in sample:
            print(k, old[k], B[k], A[k])
    print('PASS: exact recurrence; binary versus linear threshold searches through k=500')
