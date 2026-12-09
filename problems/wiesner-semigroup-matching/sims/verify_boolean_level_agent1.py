#!/usr/bin/env python3
"""Exact scalar checks for the all-rank level-symmetric Boolean-band theorem.

The proof reduces to q=6..511, 2<=h<q/2, 2<=K<=26. No bound on
band order/fiber weights. Also checks the polynomial inequalities used
in the unbounded parameter range. Standard library only.
"""
from fractions import Fraction as F
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def transformed(coeff, u):
    """Coeffs of (1+t)^d P(u*t/(1+t)), exact rational arithmetic."""
    d = len(coeff)-1
    return [sum((coeff[j]*u**j*C(d-j, i-j) for j in range(i+1)), F(0))
            for i in range(d+1)]


def check_polynomials():
    # P(x) = ((1-2x)^m - (1-2x/3)^m*(1-x)^k)/x.
    data = [(1, 2, F(3,10)), (3, 5, F(1,5)), (2, 3, F(1,10))]
    for m, k, u in data:
        p = [F((-2)**i*C(m,i)) for i in range(m+k+1)]
        for i in range(m+1):
            for j in range(k+1):
                p[i+j] -= F(-2,3)**i*C(m,i)*(-1)**j*C(k,j)
        assert p[0] == 0
        assert all(x>0 for x in transformed(p[1:], u))
        # Endpoint x=u corresponds to the leading transformed coefficient.
    assert 2*7**2 < 10**2  # 7/10 < 1/sqrt(2)
    assert 2*79**3 < 100**3  # 79/100 < 2^(-1/3)
    assert sum(F(7,10)**i/F(__import__('math').factorial(i)) for i in range(4)) > 2
    assert 16**8 < 2*15**8
    assert 64**27 < 2*63**27
    assert F(3,2)**9/16 > 2
    assert F(486*485,27*28)/64 > 2
    assert 9 > 8  # 1/(2 sqrt(2)) > 1/3


def check_finite():
    pairs = tests = 0
    min_slack = None
    for q in range(6,512):
        for h in range(2,(q-1)//2+1):
            c = [2*C(q-h,k)-C(q,k) for k in range(1,28)]
            K = next((k-1 for k,v in enumerate(c,1) if v<0), 27)
            if not 2 <= K <= 26:
                continue
            P = sum(c[:K])
            assert all(v>=0 for v in c[:K]) and c[K]<0
            pairs += 1
            for k in range(K//2+1,K+1):
                l = 3*k if 3*k <= 2*K else 2*k
                assert K < l <= 2*K < q
                b = C(q,l)-2*C(q-h,l)
                slack = b-P-2
                assert slack >= 0, (q,h,K,k,l,slack)
                min_slack = slack if min_slack is None else min(min_slack,slack)
                tests += 1
    assert pairs == 35035
    print(f'PASS: {pairs} parameter pairs, {tests} final levels; minimum slack {min_slack}')


if __name__ == '__main__':
    check_polynomials()
    check_finite()
