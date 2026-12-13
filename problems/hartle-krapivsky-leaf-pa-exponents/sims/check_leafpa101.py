#!/usr/bin/env python3
"""Finite diagnostics for the killed joint degree/leaf-degree recurrence.
No external dependencies. Exact arithmetic for finite comparisons; floats
for large-index asymptotic diagnostics. These do not replace the proof.
"""
from fractions import Fraction as F
import math


def joint_rows(model, a, lam, max_k):
    """Solve the stationary balance in increasing k, decreasing ell."""
    old = []
    for k in range(1, max_k + 1):
        row = [a * 0 for _ in range(k)]
        for l in range(k - 1, -1, -1):
            b = l + a if model == 'leaf' else k - 1 + a
            d = a * l
            src = lam if k == 1 and l == 0 else a * 0
            if l > 0:
                prev_b = l - 1 + a if model == 'leaf' else k - 2 + a
                src += prev_b * old[l - 1]
            if l + 1 < k:
                src += a * (l + 1) * row[l + 1]
            row[l] = src / (lam + b + d)
        yield row
        old = row


def birth_epoch_probs(model, a, lam, max_k):
    """Independent discounted birth-epoch recursion, including killing."""
    w = [a * 0 + 1]  # weights E[exp(-lam*tau_b); L(tau_b)=ell], b=0
    for k in range(1, max_k + 1):
        incoming = w.copy()
        nxt = [a * 0 for _ in range(k + 1)]
        killed = [a * 0 for _ in range(k)]
        for l in range(k - 1, -1, -1):
            b = l + a if model == 'leaf' else k - 1 + a
            d = a * l
            den = lam + b + d
            mass = incoming[l] / den
            killed[l] = lam * mass
            nxt[l + 1] += b * mass
            if l:
                incoming[l - 1] += d * mass
        assert sum(w) == sum(nxt) + sum(killed)
        yield killed
        w = nxt


def exact_checks():
    cases = [('leaf', F(3, 8), F(9, 8)), ('leaf', F(2, 3), F(4, 3)),
             ('degree', F(1, 3), F(4, 3)), ('degree', F(1), F(2)),
             ('degree', F(5, 2), F(7, 2))]
    total = 0
    for model, a, lam in cases:
        if model == 'leaf':
            assert (lam - F(1, 2)) ** 2 == a * a + F(1, 4)
        else:
            assert lam == 1 + a
        prev = None
        cumulative = F(0)
        for k, (row, independent) in enumerate(zip(joint_rows(model, a, lam, 36), birth_epoch_probs(model, a, lam, 36)), 1):
            assert row == independent
            n_k = sum(row)
            if model == 'degree':
                expected = lam / (lam + a) if k == 1 else prev * (k - 2 + a) / (lam + k - 1 + a)
                assert n_k == expected
            cumulative += n_k
            assert lam * (1 - cumulative) == sum((l + a if model == 'leaf' else k - 1 + a) * x for l, x in enumerate(row))
            prev = n_k
            total += len(row)
        print('exact', model, a, lam, '36 rows PASS')
    print('exact state checks:', total)


def large_diagnostics():
    for model, a, max_k in [('leaf', 0.2, 2400), ('leaf', 0.375, 2400),
                            ('leaf', 2/3, 2400), ('degree', 0.4, 2400),
                            ('degree', 2.0, 2400)]:
        lam = .5 + math.sqrt(a*a+.25) if model == 'leaf' else 1+a
        r = 1-a if model == 'leaf' else 1
        beta = lam/r
        base = beta*math.exp(math.lgamma(a+beta)-math.lgamma(a))
        c_k = base*r**(-2*beta) if model == 'leaf' else base
        c_l = base*r**(-beta) if model == 'leaf' else base*lam**(-beta)
        m = [0.0]*max_k
        print('asymptotic', model, 'parameter', a, 'exponent', 1+beta,
              'degree constant', c_k, 'leaf constant', c_l)
        for k, row in enumerate(joint_rows(model, a, lam, max_k), 1):
            if k in (100, 300, 1000, 2400):
                print('degree ratio', k, sum(row)*k**(1+beta)/c_k)
            for l,x in enumerate(row):
                m[l] += x
        for l in (30, 100, 300):
            print('truncated leaf ratio', l, m[l]*l**(1+beta)/c_l)


if __name__ == '__main__':
    exact_checks()
    large_diagnostics()
