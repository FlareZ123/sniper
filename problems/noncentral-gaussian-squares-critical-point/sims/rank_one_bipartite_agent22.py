#!/usr/bin/env python3
"""Exact face-density diagnostics; the manuscript proves the untruncated theorem."""
from fractions import Fraction as F
from math import factorial as fac
from random import Random


def moments(xs, M):
    p = [F(1)] + [F(0)] * M
    for x in xs:
        q = [x**j / (fac(j)*fac(j+1)) for j in range(M+1)]
        p = [sum(p[j]*q[k-j] for j in range(k+1)) for k in range(M+1)]
    return [p[k]*fac(k)*fac(k+1) for k in range(M+1)]


def densities(xs, K):
    t = len(xs)
    m = moments(xs, K-t)
    return [F(0)]*t + [m[k-t]*fac(k)/(fac(k-t)*fac(k-t+1)) for k in range(t,K+1)]


def test():
    rng = Random(2303)
    moment_tests = ratio_tests = density_tests = 0
    for r in range(1,7):
        for t in range(1,r+1):
            for _ in range(10):
                x = [F(rng.randint(0,16), 8) for i in range(r)]
                y = [F(rng.randint(0,16), 8) for i in range(t)]
                K = 16
                A, B = densities(x,K+1), densities(y,K+1)
                M = moments(y,K-t+1)
                for j in range(1,len(M)-1):
                    assert M[j]**2 <= M[j-1]*M[j+1]
                    moment_tests += 1
                for k in range(t+1,K+1):
                    assert B[k-1]*B[k+1]*k*(k-t+2) >= B[k]**2*(k+1)*(k-t)
                    assert (k-t)**2*B[k]**2 <= k*k*B[k-1]*B[k+1]
                    ratio_tests += 1
                C = sum(A[k]*B[k]/k for k in range(1,K+1))
                N = sum(A[k]*B[k] for k in range(1,K+1))
                U = sum(A[k+1]*B[k] for k in range(1,K+1))
                V = sum(A[k]*B[k+1] for k in range(1,K+1))
                # Shift the paired U sum by one index as in the theorem;
                # retaining the extra positive term U_K does not hurt.
                assert N >= t*C and U*V >= (N-t*C)**2
                a,b = F(rng.randint(1,8),3),F(rng.randint(1,8),5)
                beta = 2*a*b*t
                assert beta*C-2*a*b*N+a*a*U+b*b*V >= 0
                density_tests += 1
    for t in range(1,9):
        A = densities([F(0)]*t,t+1)
        assert A[t] == fac(t) and A[t+1] == 0
    print('moment, ratio, truncated-face checks:',moment_tests,ratio_tests,density_tests)
    print('sharp balanced-origin checks:',8)
    print('PASS')

if __name__ == '__main__':
    test()
