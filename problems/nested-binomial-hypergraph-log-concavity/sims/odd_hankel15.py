#!/usr/bin/env python3
"""Exact prefix/Hankel diagnostics for the odd shifted-root lower bound.
The unbounded result follows from the accompanying analytic proof, not sampling.
No full polynomial or approximate root computations are needed.
"""
from fractions import Fraction as Q
from math import comb, factorial, log, floor


def rising_prefix(t, d, kmax):
    p = [comb(d + comb(t+k, t) - 1, comb(t+k, t) - 1)
         for k in range(kmax+1)]
    D = t*d
    h = [sum((-1)**j * comb(D+1,j) * p[k-j] for j in range(k+1))
         for k in range(kmax+1)]
    return p,h


def newton(e):
    assert e[0] == 1
    s = [0]
    for k in range(1,len(e)):
        s.append((-1)**(k-1)*k*e[k] +
                 sum((-1)**(j-1)*e[j]*s[k-j] for j in range(1,k)))
    return s


def positive_definite_integer(a):
    """Sylvester criterion, exact fraction-free symmetric elimination."""
    a = [row[:] for row in a]
    previous = 1
    for k in range(len(a)):
        pivot = a[k][k]
        if pivot <= 0:
            return False
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                value, rem = divmod(pivot*a[i][j]-a[i][k]*a[k][j], previous)
                assert rem == 0
                a[i][j] = value
        previous = pivot
    return True


def check(t,d,m):
    assert t >= 3 and t % 2 == 1 and d >= 64*comb(t+2*m,t)
    p,e = rising_prefix(t,d,2*m)
    assert e[0] == 1 and all(x > 0 for x in e)
    for k in range(1,2*m):
        assert p[k-1]*p[k+1] >= 27*p[k]**2
        assert e[k-1]*e[k+1] >= 16*e[k]**2
    for k in range(2*m+1):
        assert 16*abs(e[k]-p[k]) < p[k]
    s = newton(e)
    for k in range(1,2*m+1):
        assert 15*abs(s[k]-(-1)**(k-1)*k*e[k]) <= 2*k*e[k]
    a = [[-s[i+j] for j in range(1,m+1)] for i in range(1,m+1)]
    assert positive_definite_integer(a)
    return m*(m+1)//2


def edge_checks():
    # Normalized F_3^(j)(-x) alternating partial sums.
    def partial(j,x,n):
        assert Q(x,(n+1)*(n+j+1)**2) < 1
        return sum(Q((-x)**k*factorial(j)**2,
                     factorial(k)*factorial(k+j)**2) for k in range(n+1))
    assert partial(1,8,2) == Q(-1,9)
    assert partial(1,27,7) == Q(14989201,2247884800) > 0
    assert partial(3,27,5) == Q(4951759,200704000) > 0
    assert partial(0,27,7) == Q(223728563,43904000) > 5
    assert Q(-1)-Q(8**3,216) > -5
    assert Q(-2,25)+Q(25**2,1800)*(1-Q(27,147)) > 0
    # Geometric circle dominance, exact squared magnitudes. Floating logs
    # select the candidate integer only; they do not prove these comparisons.
    cases = 0
    for d in list(range(100,301))+[512,1000,2048,4096,10000]:
        n = floor(log(d)+log(log(d))/2-1)
        assert n >= 1
        assert 64*n**d <= (n+1)**d
        assert 81*(n*(n+1))**(n*d) < 49*factorial(d)**2*factorial(n)**(2*d)
        cases += 1
    print(f'PASS {cases} exact rising-edge circles, four F3 partial sums')


def main():
    assert Q(11,4)**3 < 21 and 64 > 3*21
    assert 27*Q(15,17)**2 > 16
    q = Q(1,16); delta = 2*q/(1-q)
    tail = q*q/(1-q) + (q/(1-q)**2-q)/2
    assert delta == Q(2,15) and tail == Q(61,7200)
    assert 2*(1+delta)*(Q(9,32)+tail) < 1-delta
    assert Q(3,320) < Q(1,64) and Q(1,63) < Q(1,16)
    ncases = pivots = entries = 0
    for t, mmax in [(3,10),(5,5),(7,3),(9,2),(11,2)]:
        for m in range(1,mmax+1):
            b = comb(t+2*m,t)
            if b > 2500:
                continue
            for scale in [64,65,128]:
                entries += check(t,scale*b,m)
                ncases += 1
                pivots += m
    print(f'PASS {ncases} exact prefix cases, {pivots} positive Bareiss pivots, {entries} symmetric entries')
    edge_checks()


if __name__ == '__main__':
    main()
