#!/usr/bin/env python3
"""Exact rational diagnostics for the Class 2 orbit-spectral proof.
The theorem is analytic; these tests check finite identities, not positivity.
"""
from fractions import Fraction as F
from itertools import permutations
from math import prod


def rank_moments(q, N):
    p = [F(1), F(1)]
    v = [F(1)]
    for n in range(1, N):
        total, prefix = sum(v), F(0)
        nxt = []
        for k in range(n + 1):
            nxt.append(prefix + q**k * (total - prefix))
            if k < n:
                prefix += v[k]
        v = nxt
        p.append(sum(v))
    return p[:N + 1]


def occ(w):
    return sum(w[i] < w[j + 1] < w[j]
               for j in range(len(w) - 1) for i in range(j))


def mul_linear(p, c):
    z = [F(0)] * (len(p) + 1)
    for j, v in enumerate(p):
        z[j] += c*v
        z[j + 1] += v
    return z


def qprod(q, n):
    return prod((1-q**j for j in range(1, n+1)), start=F(1))


def u(q, x, n):
    return 1/prod((1+(1-q**j)*x for j in range(1, n+1)), start=F(1))


def tail(q, z, n):
    return prod((1-z*q**j for j in range(n)), start=F(1))


def main():
    ranks = factors = modes = 0
    for q in map(F, ['1/10', '2/5', '1/2', '4/5', '99/100']):
        p = rank_moments(q, 9)
        S = [F(1)]
        for n in range(9):
            if n:
                S = mul_linear(S, 1-q**n)
                S[n] += q**n
            assert sum(a*b for a,b in zip(S,p)) == p[n+1]
            ranks += 1
            if n < 7:
                assert p[n] == sum((q**occ(w) for w in permutations(range(n))), F(0))
                ranks += 1
        for x in map(F, ['0','1/13','1','5/3','20']):
            Y = 1+x
            # Positive and negative modal coefficient recurrences, normalized
            # with a_0=1 for the former (its actual scalar cancels).
            b = F(0)
            aprev = F(1)
            for j in range(1,13):
                aj = q**j/(Y**j*qprod(q,j))
                assert (Y-q**j*Y)*aj == q*aprev
                bj = x*q**j*u(q,x,j)
                assert (Y-q**j*x)*bj == (q*x if j == 1 else q*b)
                aprev, b = aj,bj
                modes += 2
        for a in [1+(1/q-1)/3, 1+(1/q-1)*2/3, 1/q]:
            for i in range(-5,6):
                x = q**i*a
                Y = 1+x
                t = a/Y
                c = x/Y
                for k in range(max(0,i), max(0,i)+5):
                    M = k-i+8
                    lhs = a**k*u(q,x,k-i)*tail(q,c*q,M)
                    rhs = Y**i*t**k*tail(q,q**(k+1)*t,M-k+i)
                    assert lhs == rhs
                    factors += 1
            for m in range(6):
                Y = q**(-m)*a
                for k in range(5):
                    M = k+m+8
                    lhs = a**k*Y**(-k-m)*qprod(q,M)/qprod(q,k+m)
                    rhs = Y**(-m)*(q**m)**k*tail(q,q**(k+m+1),M-k-m)
                    assert lhs == rhs
                    factors += 1
    print(f'PASS {ranks} rank/avoidance identities, {modes} modal recurrences, {factors} finite product factorizations')


if __name__ == '__main__':
    main()
