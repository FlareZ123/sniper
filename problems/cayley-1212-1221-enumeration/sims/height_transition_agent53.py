#!/usr/bin/env python3
"""Exact finite diagnostic for the 1221 three-run first-coefficient height theorem.

The finite half-height proof uses only integer arithmetic. The optional
asymptotic table compares exact integer differences with a floating limit;
that table is diagnostic, not used to establish the limit theorem.
"""
from math import comb, exp, log, sqrt
from fractions import Fraction
import argparse


def finite_certificate(limit=99):
    C = [[comb(n, k) for k in range(n + 1)] for n in range(3 * limit + 1)]
    def c(n, k):
        return C[n][k] if 0 <= k <= n else 0
    wanted = [(4, 2, 1), (6, 3, 2), (8, 4, 3)]
    exceptions = []
    comparisons = identities = coefficient_checks = 0
    small = {}
    for s in range(3, limit + 1):
        full = c(2 * s, s)
        H = []
        for a in range(1, s // 2 + 1):
            b = s - a
            base = c(2*a, a) * c(2*b, b)
            # Independently build both orientations of the finite convolution.
            terms = [0] * s
            for i in range(1, s):
                f_a = c(2*a-i-1, a-1)
                f_b = c(2*b-i-1, b-1)
                g_a = c(2*a+i, a) - c(2*a, a)
                g_b = c(2*b+i, b) - c(2*b, b)
                terms[i] = f_a*g_b + f_b*g_a
                if s <= 16:
                    direct = sum(f_a*c(2*b+r-1,b-1)+f_b*c(2*a+r-1,a-1)
                                 for r in range(1,i+1))
                    assert terms[i] == direct
                    coefficient_checks += 1
            assert sum(terms) + base == full
            identities += 1
            prefix, tail = 0, sum(terms)
            vals = [0] * (s + 1)
            for h in range(1, s + 1):
                if h > 1:
                    prefix += terms[h-1]
                    tail -= terms[h-1]
                vals[h] = full - prefix
                assert vals[h] == base + tail
                identities += 1
            H.append(vals)
        for h in range((s+1)//2, s + 1):
            values = [v[h] for v in H]
            assert len(values) == len(set(values)), (s,h,values)
            if s in (4,6,8) and h == s//2:
                small[(s,h)] = values
            for a, (x,y) in enumerate(zip(values, values[1:]), 1):
                comparisons += 1
                if x <= y:
                    exceptions.append((s,h,a))
    assert exceptions == wanted, exceptions
    print('PASS exact finite certificate:', identities, 'tail identities,',
          coefficient_checks, 'literal double-sum checks,', comparisons,
          'half-height adjacent comparisons')
    print('Exceptions to decreasing order, not to injectivity:', small)


def tails(a, b):
    ca, cb = comb(2*a,a), comb(2*b,b)
    fa, fb, ga, gb = ca//2, cb//2, ca, cb
    terms = [0] * (max(a,b) + 2)
    for i in range(1, max(a,b)+1):
        fa = fa*(a-i+1)//(2*a-i) if i <= a else 0
        fb = fb*(b-i+1)//(2*b-i) if i <= b else 0
        ga = ga*(2*a+i)//(a+i)
        gb = gb*(2*b+i)//(b+i)
        terms[i] = fa*(gb-cb)+fb*(ga-ca)
    assert sum(terms) + ca*cb == comb(2*(a+b),a+b)
    for i in range(len(terms)-2, 0, -1):
        terms[i] += terms[i+1]
    return ca*cb, terms


def asymptotic_table(ns):
    for n in ns:
        base0,t0 = tails(n,n)
        base1,t1 = tails(n-1,n+1)
        assert Fraction(base1-base0,base0) == Fraction(1,(n+1)*(2*n-1))
        for x in (-1.0,0.0,1.0):
            h = max(2, round(sqrt(2*n*(.5*log(n)+.5*log(log(n))+x))))
            if h > n:
                continue
            D = base1-base0+t1[h]-t0[h]
            value = float(Fraction(2*n*n*D,base0))
            heuristic = 1-h*exp(-h*h/(2*n))
            attained = h*h/(2*n)-.5*log(n)-.5*log(log(n))
            print('n=%d h=%d x=%.5f exact_scaled=%.8f first_asymptotic=%.8f' %
                  (n,h,attained,value,heuristic))


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--asymptotic', nargs='*', type=int)
    args=p.parse_args()
    finite_certificate()
    if args.asymptotic:
        asymptotic_table(args.asymptotic)
