#!/usr/bin/env python3
"""Exact rational diagnostics for independent transitive-order parity factors.

The analytic theorem is all-kernel and does not rely on these finite examples.
"""
from fractions import Fraction as Q
from math import comb, exp, pi, sqrt


def krawtchouk_row(m, w):
    # K_0=1, K_1=m-2w; (j+1)K_(j+1)=(m-2w)K_j-(m-j+1)K_(j-1).
    vals = [1, m - 2*w]
    for j in range(1, m):
        num = (m - 2*w)*vals[-1] - (m-j+1)*vals[-2]
        v, rem = divmod(num, j+1)
        assert rem == 0
        vals.append(v)
    return vals


def central_coefficients(m):
    return [Q((-1)**j * comb((m-1)//2, j), comb(m, 2*j))
            for j in range((m+1)//2)]


def check(m):
    coeff = central_coefficients(m)
    assert coeff[0] == 1 and coeff[1] == -Q(1, m)
    central = (m-1)//2
    if central % 2:
        central += 1
    row = krawtchouk_row(m, central)
    assert all(coeff[j] == Q(row[2*j], comb(m, 2*j)) for j in range(len(coeff)))
    weights = [(w, comb(m, w)) for w in range(0, m+1, 2)]
    D = 2**(m-1)
    assert sum(c for w,c in weights) == D
    f2, f3 = [], []
    for w, c in weights:
        k = krawtchouk_row(m, w)
        assert k[2] == ((m-2*w)**2-m)//2
        assert all(k[j] == k[m-j] for j in range(m+1))  # even-word group
        a = sum(coeff[j]**2 * k[2*j] for j in range(len(coeff)))
        b = sum(coeff[j]**3 * k[2*j] for j in range(len(coeff)))
        assert a >= 0 and b >= 0
        f2.append((w, c, a))
        f3.append((w, c, b))
    assert sum(c*a for w,c,a in f2) == D
    assert sum(c*b for w,c,b in f3) == D
    tv = sum(c*abs(a-1) for w,c,a in f2)/Q(2*D)
    tv_lead = sum(c*abs(Q(((m-2*w)**2-m)//2,m*m)) for w,c in weights)/Q(2*D)
    l2_squared = sum(c*(a-1)**2 for w,c,a in f2)/D
    spec4 = sum(comb(m,2*j)*coeff[j]**4 for j in range(1,len(coeff)))
    assert l2_squared == spec4
    three_error = max(abs(b-1) for w,c,b in f3)
    three_remainder = max(abs(b-1 + Q(((m-2*w)**2-m)//2,m**3)) for w,c,b in f3)
    return tv, tv_lead, three_error, three_remainder


if __name__ == '__main__':
    print('m  m*TV(two)  m*leading_TV  m*max_error(three)  m^2*remainder(three)')
    for m in (5,7,9,13,21,33,65,129,257):
        tv, lead, err, rem = check(m)
        print(m, *(f'{float(v):.9f}' for v in (m*tv,m*lead,m*err,m*m*rem)))
    print('limiting m*TV:', exp(-.5)/sqrt(2*pi))
    print('limiting m*max_error(three):', 0.5)
    print('All checks exact rational; only displayed decimals are approximate.')
