#!/usr/bin/env python3
"""Exact scalar certificate for the b=5,e=2 weighted residual exclusion.
All exclusions use integers/Fraction; no tail profiles or floats. Python 3.9+.
"""
from fractions import Fraction as F
from math import comb, lcm


def log_interval(x, terms=100):
    """Rational enclosure of log(x) via the atanh series."""
    x = F(x)
    if x < 1:
        lo, hi = log_interval(1/x, terms)
        return -hi, -lo
    t = (x-1)/(x+1)
    s = sum((2*t**(2*j+1)/F(2*j+1) for j in range(terms)), F(0))
    return s, s+2*t**(2*terms+1)/((2*terms+1)*(1-t*t))


def margins():
    q = F(201,1000)
    # J - h(q) = 5 log 5 - 2 log 2 - (4+q) log(4+q)
    #            + q log q - q log 4.
    lo5, _ = log_interval(5)
    _, hi2 = log_interval(2)
    _, hi4q = log_interval(4+q)
    loq, _ = log_interval(q)
    _, hi4 = log_interval(4)
    assert 5*lo5-2*hi2-(4+q)*hi4q+q*loq-q*hi4 > F(1,40)
    assert F(3001,3000)/(5*(1-F(1,20000))*(1-F(3,3000))) < q
    assert F(15,2)*F(2,5)**30 < F(1,10000)
    assert F(225,96) < 3
    assert F(7,20)/F(199,100)/F(49,100) < F(1,2)
    # 1200 < exp(8), 3000 < exp(9) using positive Taylor sums.
    from math import factorial
    for a,z in [(8,1200),(9,3000)]:
        assert sum((F(a**i,factorial(i)) for i in range(20)),F(0)) > z
    assert 8+3*9 < F(3000,40)
    assert F(3,3000) < F(1,40)


def bounds(d):
    n = 6*d
    E = F(15,2)*F(2,5)**d
    mu = F(4*d,n+2)
    v = F(4*(d+1)*(5*d+1),(n+2)**2*(n+3))
    gamma = F(1,2)-3*v/(8*(mu-F(1,3)))
    assert gamma > 0 and E < F(1,2)
    P = F(d*(d+1),5*d*(5*d-1))
    C = ((n+1)*P/(2-E)-1)/gamma
    delta = v/(mu-F(1,3))**2/(1-v/mu**2)
    # k=C-number_of_tail_cycles is even. A nonempty tail has k<=C-1.
    K = F(d+1,5)/(1-E/2)/(1-delta) if delta < 1 else C
    k = int(min(K,C-1)); k -= k%2
    return int(C), k


def exact_grid(n,d,k):
    # A universal denominator for U and (n+1)V over all admissible W.
    D0 = 1
    for i in range(k+1):
        D0 = lcm(D0,F(comb(d+i,i),comb(n+i+1,i)).denominator)
    for i in range(k+2):
        D0 = lcm(D0,F((n+1)*comb(d+1+i,i),comb(n+i,i)).denominator)
    return 2*D0


def main():
    margins()
    L = [1]
    for j in range(1,3001): L.append(lcm(L[-1],j))
    counts = dict(small_mass=0, general_grid=0, exact_grid=0)
    fallback = []
    for d in range(3,3000):
        C,k = bounds(d)
        if C <= 24:
            counts['small_mass'] += 1
            continue
        assert 0 <= k < len(L)-1
        n = 6*d
        B = 5*d*(5*d-1)
        # B D |eps U| <= 30 B(C+1) L_(k+1) binom(4d+k,k)
        #                * binom(6d,d)/binom(6d,2d).
        den = comb(n,2*d)
        num = 30*B*(C+1)*L[k+1]*comb(4*d+k,k)*comb(n,d)
        if num < den:
            counts['general_grid'] += 1
            continue
        # Same bound but use exact universal denominator and exact moments.
        D = exact_grid(n,d,k)
        # U_q <= 2(C+1) E_(n,2d)[u^k] if the ACTUAL degree is k.
        # For a smaller actual degree j, E[u^j] is larger. Thus we must
        # use its own exact D and moment, or verify each possible j.
        for j in range(0,k+1,2):
            Dj = exact_grid(n,d,j)
            bound = F(15*B*(C+1)*Dj*comb(n,d)*comb(4*d+j,j),
                      den*comb(n+j+1,j))
            assert bound < 1, (d,C,k,j,bound)
        counts['exact_grid'] += 1
        fallback.append(d)
    assert sum(counts.values()) == 2997
    print('PASS', counts, 'fallback d:', fallback)

if __name__ == '__main__': main()
