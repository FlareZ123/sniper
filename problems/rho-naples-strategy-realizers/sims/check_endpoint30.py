#!/usr/bin/env python3
"""Independent endpoint coefficient diagnostics, exact integer arithmetic.
No finite computation is used as a premise of the asymptotic proof.
"""
from fractions import Fraction
from math import comb, factorial, gamma, log, pi, sqrt
import argparse


def mul_add(dst, u, v, scale):
    for i, a in enumerate(u):
        if a:
            for j in range(len(dst)-i):
                b = v[j]
                if b:
                    dst[i+j] += scale*a*b


def counts(N, K, reverse=False):
    """Low-q coefficients, or coefficients of s^m P_m(1/s).
    E contains the same truncation of e_m, P of P_m.
    """
    C = [1]+[(n+1)**(n-1) for n in range(1,N+1)]
    E = [[0]*(K+1)]
    P = [[1]+[0]*K]
    for m in range(1,N+1):
        e = [0]*(K+1)
        idx = m-1 if reverse else 1
        if idx <= K:
            e[idx] = (m-1)*C[m-1]
        for j in range(1,m):
            l = m-1-j
            if reverse:
                factor = P[l].copy()
                if l+1 <= K:
                    factor[l+1] += C[l]
            else:
                factor = [C[l]]+P[l][:K]
            mul_add(e, E[j], factor, comb(m-1,j)*j)
        E.append(e)
        p = [0]*(K+1)
        idx = m if reverse else 0
        if idx <= K:
            p[idx] = C[m]
        for j in range(1,m+1):
            mul_add(p, E[j], P[m-j], comb(m,j))
        P.append(p)
    return P


def check(N, K):
    lo = counts(N,K)
    hi = counts(N,K+1,True)
    # Full algebraic reversal and canonical coefficient bound on small rows.
    full = counts(2*K+2,2*K+2)
    rev = counts(2*K+2,2*K+2,True)
    for n in range(1,len(full)):
        assert rev[n][:n+1] == full[n][:n+1][::-1]
    H = Fraction(0)
    tested = 0
    for n in range(1,N+1):
        H += Fraction(1,n)
        assert lo[n][0] == (n+1)**(n-1)
        assert hi[n][0] == 0 and hi[n][1] == factorial(n-1)
        if n>=2:
            assert hi[n][2] == factorial(n)*H
        # All canonical pairs have defect polynomial prod_j((j)+(n+1)s).
        top = factorial(n-1)
        elementary = [Fraction(1)]+[Fraction(0)]*K
        for j in range(1,n):
            for d in range(K,0,-1):
                elementary[d] += Fraction(n+1,j)*elementary[d-1]
        for d in range(min(n-1,K)+1):
            assert 0 <= hi[n][d+1] <= top*elementary[d]
            tested += 1
        if n in (10,30,100,N):
            low_ratios = [float(Fraction(lo[n][k],lo[n][0]))/n**(k/2)
                          for k in range(min(n-1,K)+1)]
            high_ratios = [float(Fraction(hi[n][d+1],top))/(n*log(n))**d
                           for d in range(min(n-1,K)+1)]
            print('n',n,'low ratios',low_ratios,'high ratios',high_ratios)
    print('low limits', [sqrt(pi)/(2**(k/2)*gamma((k+1)/2)) for k in range(K+1)])
    print('high limits', [1/factorial(d) for d in range(K+1)])
    print('PASS',N,'exact top/one-defect checks;',tested,'canonical coefficient bounds;',len(full)-1,'full reversal rows')

if __name__ == '__main__':
    p=argparse.ArgumentParser(); p.add_argument('--n',type=int,default=200); p.add_argument('--k',type=int,default=4)
    a=p.parse_args(); check(a.n,a.k)
