#!/usr/bin/env python3
"""Exact finite Hausdorff tests and numerical Airy growth; no positivity proof."""
from fractions import Fraction
from math import log
import argparse

def moments(nmax):
    p = [1]
    g = [1]
    for n in range(1, nmax + 1):
        q = []
        for k in range(n + 1):
            q.append((q[-1] if k else 0) +
                     (2*n+k+1)*(p[k] if k < len(p) else 0))
        p = q
        g.append(sum(q))
    return g

def hausdorff(g, shape):
    den = Fraction(1)
    v = [Fraction(1)]
    for i, x in enumerate(g[1:], 1):
        den *= 12*(shape+i-1)
        v.append(x/den)
    for k in range(len(g)):
        if min(v) < 0:
            return (k, min(range(len(v)), key=v.__getitem__))
        v = [x-y for x, y in zip(v, v[1:])]
    return None

def scaled_recurrence(nmax):
    p = [1.0]
    log_h = 0.0
    checkpoints = {10, 100, 500, 1000, 2000, nmax}
    for n in range(1, nmax + 1):
        q = [0.0]*(n+1)
        for k in range(n+1):
            q[k] = (q[k-1] if k else 0) + (
                (2*n+k+1)/(4*(3*n+1))*(p[k] if k < len(p) else 0))
        z = sum(q)
        log_h += log(z)
        p = [v/z for v in q]
        if n in checkpoints:
            print(n, -log_h/n**(1/3))
    print("Airy limit", 3**(1/3)*2.338107410459767)

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--exact", type=int, default=150)
    parser.add_argument("--asymptotic", type=int, default=6000)
    args = parser.parse_args()
    g = moments(args.exact)
    assert g[:6] == [1,6,81,1806,57447,2399058]
    for shape in [Fraction(1,2), Fraction(1), Fraction(11,10),
                  Fraction(6,5), Fraction(5,4), Fraction(4,3),
                  Fraction(3,2), Fraction(2), Fraction(7,2)]:
        print("shape", shape, "first failure (order,index)", hausdorff(g,shape))
    assert hausdorff(g,Fraction(4,3)) is None
    scaled_recurrence(args.asymptotic)
