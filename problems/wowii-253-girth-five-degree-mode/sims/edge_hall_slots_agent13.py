#!/usr/bin/env python3
"""Exact degree-Hall slot dual and infinite residue-class certificates."""

THRESHOLDS = {5: 14, 6: 26, 7: 52, 8: 293}
PERIOD = 312


def direct(s, p):
    k = s * (p + 1)
    B = (s - 1) * p + 1
    total = 0
    for j in range(1, B + 1):
        profit = 0  # an empty slot
        for m in range(min(s, j) + 1):
            r = max(1, m) if 2*j <= k else min(s, j)
            w = -(j-r) if 2*j <= k else j-r
            cost = m*(j-1) + (k-2)*m*(m-1)
            profit = max(profit, 55*k*m - 24*cost - 54*w)
        total += profit
    return total


def closed(s, p):
    k = s * (p + 1)
    B = (s - 1)*p + 1
    a = k//2
    b = (7*k+66)//24
    c = (55*k+24+54*s)//78
    assert k >= 25 and a >= s and 2 <= b <= a <= c <= B
    return (55*k*a + 15*a*(a-1)
            + (b-1)*(7*k+66) - 24*(b*(b+1)//2-1)
            + (c-a)*(55*k+24+54*s)
            - 78*(c*(c+1)//2-a*(a+1)//2))


def gap(s, p):
    k = s*(p+1)
    P = closed(s, p)
    ell = s*(s-1)//2
    A = 55*k*(k-1) - P - 24*(k-1)*(k-p-1)
    G = A*(2*p+2*s) + P - 55*k*(k-2*s+2*ell)
    return A, G


def differences(values):
    result = []
    while values:
        result.append(values[0])
        values = [b-a for a,b in zip(values, values[1:])]
    return result


def verify():
    for s, p0 in THRESHOLDS.items():
        # a, b, c and B increase by 156s, 91s, 220s and 312(s-1).
        assert 0 < 91*s <= 156*s <= 220*s <= 312*(s-1)
        minima = [[None]*3, [None]*4]
        for p in range(p0, p0+PERIOD):
            assert direct(s,p) == closed(s,p)
            for i, d in enumerate((2,3)):
                ds = differences([gap(s,p+PERIOD*j)[i] for j in range(d+1)])
                assert min(ds)>0, (s,p,i,ds)
                minima[i] = [v if old is None else min(old,v)
                             for old,v in zip(minima[i],ds)]
        print(s,p0,minima)
    print('PASS: 1248 infinite residue classes, positive Newton coefficients')


if __name__ == '__main__':
    verify()
