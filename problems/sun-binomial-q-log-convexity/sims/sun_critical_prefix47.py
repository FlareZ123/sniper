#!/usr/bin/env python3
"""Exact finite and rational certificates for the critical-weight prefix theorem.

No floating-point decisions.  Every finite prefix pair 1 <= n < 1024,
0 <= j <= n is checked.  Literal factorial rows independently confirm
the multiplicative recurrence used in the Lean kernel checker.
"""
from fractions import Fraction as Q
from math import comb
from itertools import accumulate

LIMIT = 1023
LOW = [Q(x, 10000) for x in
       (9672, 8751, 7408, 5866, 4345, 3011, 1952, 1184)]


def exp_upper(x):
    """16th Taylor partial sum plus an exact geometric tail upper bound."""
    term = total = Q(1)
    for k in range(1, 17):
        term = term*x/k
        total += term
    return total + (term*x/17)/(1-x/18)


def check_constants():
    for k, low in enumerate(LOW, 1):
        assert low*exp_upper(Q(k*k, 30)) <= 1
    gap_sum = Q(0)
    for a in range(8):
        for b in range(a+1, 8):
            d = max(Q(0), Q(b*b-(a+1)**2)
                    + Q(min(3*(a+1)-b, 0), 8) - Q(1, 32))
            gap_sum += LOW[a]*LOW[b]*d*d
    gap = Q(1,36)*Q(49,100)**2*Q(2,9)**4*gap_sum
    assert gap == Q(56781940647851377, 1889568000000000000)
    assert gap > Q(1,35)
    err = Q(2,5*32)+Q(8,5*1024)+Q(1,1024*32)+Q(6,5*1024**2*32)
    assert err == Q(1182211,83886080) < Q(1,70)
    assert Q(7,4)*Q(37,20)**4 > 20
    assert exp_upper(Q(9,4)) < 10
    assert Q(1,10)*Q(2,5)/Q(65,32) > Q(1,70)
    assert (Q(2047,2048)*(Q(1,4)+Q(1024,1025)**2/4)
            / Q(961,960)**2 > Q(49,100))
    assert Q(22,14) < Q(63,50)**2
    assert Q(1,16)+Q(63,50) < Q(4,3)
    print("PASS exact rational constants:", gap, ">", Q(1,35), flush=True)


def check_prefixes():
    fac = [1]
    for k in range(1, 2*(LIMIT+1)+1):
        fac.append(fac[-1]*k)

    def prefix(n):
        b = comb(2*n,n)
        values = [b]
        for j in range(n):
            b, rem = divmod(2*(n-j)*b, 2*n-j)
            assert rem == 0
            values.append(b)
        for j, b in enumerate(values):
            literal, rem = divmod(fac[2*n-j], fac[n]*fac[n-j])
            assert rem == 0 and b == literal*(1 << j)
        return list(accumulate(b*b for b in values))

    prev, cur = prefix(0), prefix(1)
    checks = 0
    for n in range(1, LIMIT+1):
        nxt = prefix(n+1)
        for j in range(n+1):
            assert prev[min(j,n-1)]*nxt[j] > cur[j]*cur[j], (n,j)
            checks += 1
        prev, cur = cur, nxt
    assert checks == LIMIT*(LIMIT+3)//2 == 524799
    print("PASS exact literal factorial rows and prefix comparisons:", checks, flush=True)


if __name__ == "__main__":
    check_constants()
    check_prefixes()
