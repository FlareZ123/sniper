#!/usr/bin/env python3
"""Finite diagnostics for the mean-constant proof, not an asymptotic proof."""
from fractions import Fraction as F
from math import log


def threshold_tables(N):
    y = {}
    zero = {}
    checks = 0
    for d in range(1, N + 1):
        law = {0: F(1)}
        for t in range(d - 1, N + 1):
            Q = 2 * t + 1
            y[t, d] = sum(F(a, Q) * w for a, w in law.items())
            zero[t, d] = law.get(0, F(0))
            if t == N:
                break
            nxt = {}
            for a, w in law.items():
                p = F(t + 1 - d + a, Q)
                assert 0 <= p <= 1
                for b, prob in ((0, 1 - p), (1, p)):
                    if prob:
                        j = max(a + 2 * b - 1, 0)
                        nxt[j] = nxt.get(j, F(0)) + w * prob
                checks += 1
            assert sum(nxt.values()) == 1
            # Exact normalized quadratic drift, a check of the noise scale.
            Y2 = sum(F(a * a, Q * Q) * w for a, w in law.items())
            Y2new = sum(F(a * a, (Q + 2)**2) * w for a, w in nxt.items())
            assert (Q + 2)**2 * (Y2new - Y2) == (
                1 - F(t + d, Q)*zero[t,d] - 4*Y2 - 2*(2*d-1)*y[t,d]
            )
            law = nxt
    return y, zero, checks


def main():
    N = 40
    y, zero, checks = threshold_tables(N)
    H = [F(0)]
    for i in range(1, 2*N + 1):
        H.append(H[-1] + F(1, i))
    total = F(0)
    deterministic = F(0)
    correction = F(0)
    for n in range(1, N + 1):
        t = n - 1
        total += sum(zero[t, d] for d in range(1, t + 2)) / (2*t+1)
        deterministic += 1 - H[2*t] + H[t]
        if t:
            correction += sum(F(2*d-3, (t+d)*(t+d-1))*y[t,d]
                              for d in range(1, t+1))
        terminal = sum(F(2*n+1, n-1+d)*y[n,d] for d in range(1,n+1))
        assert deterministic == n+n*(H[n]-H[2*n])+H[2*n]/2-H[n]/4
        assert total == deterministic+terminal-correction
        for d in range(1,n+1):
            x = F(d,n)
            Xmean = (2*n+1)*y[n,d]
            r = F(2*n+1,n-1+d)*y[n,d]-F(1,2*d)
            assert n*r == Xmean/(1+x-F(1,n))-1/(2*x)
            stat = (1-x)/(2*x)
            assert stat/(1+x)-1/(2*x) == -1/(1+x)
        if n in (10,20,40):
            residual = float(total)-(1-log(2))*n-(F(1,4)+log(2)/2)*log(n)
            print(f'n={n}: mean={float(total):.12f}, residual={residual:.12f}')
    mesh_checks = 0
    for t in range(2,81):
        suffix = [F(0)]*(t+1)
        for j in range(t-1,-1,-1):
            suffix[j] = suffix[j+1] + F(1,(2*j+3)**2)
        for d in range(1,t+1):
            for T in (F(1,4),F(1),F(3)):
                j = next(j for j in range(d-1,t+1) if d*d*suffix[j] <= T)
                assert d*d*suffix[j] >= d*d*(F(1,2*j+3)-F(1,2*t+3))/2
                assert F(d,2*j+3) <= 2*T/d + F(d,2*t+3)
                if j>d-1:
                    assert 0 <= T-d*d*suffix[j] < F(d*d,(2*j+1)**2)
                mesh_checks += 1
    print(f'PASS: {checks} exact transitions/quadratic drift checks, '
          f'{N} cumulative identities, {N*(N+1)//2} terminal scalings, '
          f'{mesh_checks} variance mesh checks')


if __name__ == '__main__':
    main()
