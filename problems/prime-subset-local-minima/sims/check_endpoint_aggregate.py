#!/usr/bin/env python3
"""Finite diagnostics for aggregate identity, endpoint stabilization and asymptotic."""
from fractions import Fraction
from math import log, pi
from check_prime_local_minima_agent18 import primes_through, counts, brute, constants, coeff


def endpoint_counts(n):
    # For B containing all odd primes <= 2n, no larger prime can occur in
    # a strict local minimum with target n. DP only to degree 2n.
    if n == 0:
        return 1,1
    ps = primes_through(2*n)
    r = [1]+[0]*(2*n)
    for p in ps:
        for m in range(2*n,p-1,-1):
            r[m] += r[m-p]
    hit = lm = r[n]
    q = U = 0
    for t in range(1,n+1):
        while q < len(ps) and ps[q] <= 2*t:
            a = ps[q]
            for m in range(a,2*n+1):
                r[m] -= r[m-a]
            U += a
            q += 1
        lm += r[n+t] if t < n else 0
        if n-t-U >= 0:
            lm += r[n-t-U]
    return lm,hit


def main():
    cases = 0
    for b in [[3,5,7,11,13,17][:k] for k in range(1,7)] + [[1,2,7,9,16],[2],[2,4,6],[1,1,3],[2,2,4]]:
        exact = sum(brute(b,n)[0] for n in range(sum(b)+1))
        formula = 1+sum((a-(a%2==0))*2**(len(b)-j) for j,a in enumerate(b,1))
        assert exact == formula, (b, exact, formula)
        cases += 1
    print('aggregate exact cases:', cases)
    ps = primes_through(200)
    for n in range(1,101):
        assert endpoint_counts(n)==counts(ps,n),(n,endpoint_counts(n),counts(ps,n))
    print('endpoint stabilization comparisons: 100')
    for k in range(6,17):
        b=ps[:k]; T=sum(b); r=coeff(b)
        assert {n for n in range(T+1) if r[n]==0}=={1,2,4,6,9,T-1,T-2,T-4,T-6,T-9}
    print('coverage checks: 11 (k=6..16)')
    gamma,C = constants(primes_through(10000)[:300])
    print('predicted endpoint coefficient pi^2*C/6:',pi*pi*float(C)/6)
    for n in [100,300,1000,3000,10000]:
        lm,hit = endpoint_counts(n)
        R = Fraction(lm,hit)
        print(n,float(R),n*log(n)*float(R-gamma))


if __name__ == '__main__':
    main()
