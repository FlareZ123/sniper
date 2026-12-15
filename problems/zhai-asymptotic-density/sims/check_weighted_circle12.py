#!/usr/bin/env python3
"""Exact rational regression checks for the common-residue weighted theorem.

The direct envelope enumerates all possible anchors, not the active prefix.
The analytic theorem is all-real, not a conclusion of this finite replay.
"""
from fractions import Fraction as F
from random import Random
import argparse

def gaps(theta, t):
    p = sorted(((j * theta) % 1, j) for j in range(t))
    assert len({a for a, _ in p}) == t
    return {j: (h, (b-a) % 1 or F(1))
            for (a, j), (b, h) in zip(p, p[1:] + p[:1])}

def direct(theta, delta, n):
    p = [(j * theta % 1, j*delta) for j in range(n+1)]
    breaks = sorted({a for a, _ in p})
    mean, diam = F(0), F(0)
    for i, a in enumerate(breaks):
        b = breaks[i+1] if i+1 < len(breaks) else F(1)
        z = min(w + (a-s) % 1 for s, w in p)
        mean += z*(b-a)+(b-a)**2/2
        diam = max(diam, z+b-a)
    return mean, diam

def check(q, theta, delta, x):
    m = next((j for j in range(1, q) if j*theta % 1 <= j*delta), q)
    d = delta/2
    mid = theta-d
    assert m == 1 or (m-1)*delta < 1
    S, G = {}, {}
    mean, diam = F(0), F(0)
    for n in range(q):
        t = min(n+1, m)
        a, b = direct(theta, delta, n)
        mean += n*x+a
        diam = max(diam, n*x+b)
        orig, shear = gaps(theta, t), gaps(mid, t)
        assert orig.keys() == shear.keys()
        for j, (h, g) in orig.items():
            k, w = shear[j]
            assert h == k and g == w + (h-j)*d
            assert shear[t-1-h] == (t-1-j, w)
        actual_mean = sum(j*delta*g+g*g/2 for j, (h, g) in orig.items())
        actual_diam = max(j*delta+g for j, (h, g) in orig.items())
        assert (a, b) == (actual_mean, actual_diam)
        S[t] = sum(g*g for _, g in shear.values())
        G[t] = max(g for _, g in shear.values())
        penalty = d*d/2 * sum((h-j)**2 for j, (h, _) in shear.items())
        assert a == S[t]/2 + (t-1)*d - penalty
        assert b >= G[t]+(t-1)*d
    mean /= q
    D0 = (q-1)*x+G[m]
    dc = D0+(m-1)*d
    mu0 = (q-1)*x/2 + sum(S[min(n+1, m)] for n in range(q))/(2*q)
    muc = mu0+(m-1)*d*(1-F(m, 2*q))
    for t in range(1, m+1):
        assert G[t]-G[m] <= F(m-t, m)
        assert (t-1)*x+G[t] <= D0
    assert D0 >= 1
    assert mu0 <= (F(2, 3)-F(1, 6*m*m))*D0
    assert mean <= muc and diam >= dc
    r = F(2, 3)-F(1, 6*q*q)
    assert muc <= r*dc
    assert mean <= r*diam
    if q >= 2:
        equality = delta == 0 and x == F(1, q) and theta in (F(1, q), 1-F(1, q))
        assert (mean == r*diam) == equality

def main(maxq, maxden, random_cases):
    cases = 0
    for q in range(1, maxq+1):
        for theta in sorted({F(a, b) for b in range(1, maxden+1) for a in range(b)}):
            cuts = sorted({F(0), F(1), *((j*theta % 1)/j for j in range(1, q))})
            deltas = sorted(set(cuts + [(a+b)/2 for a, b in zip(cuts, cuts[1:])]))
            for delta in deltas:
                for x in (F(1,q), F(3,2*q)):
                    check(q, theta, delta, x)
                    cases += 1
    rng = Random(6063)
    for _ in range(random_cases):
        q = rng.randrange(2, 32)
        theta = F(rng.randrange(201), 201)
        delta = F(rng.randrange(31), 10*q*q)
        x = F(1,q) + F(rng.randrange(20), 10*q)
        check(q, theta, delta, x)
        cases += 1
    print(f"PASS: {cases} exact rational weighted-circle cases; envelope, shear, capped bound, equality.")

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--maxq', type=int, default=8)
    p.add_argument('--maxden', type=int, default=9)
    p.add_argument('--random', type=int, default=80)
    a = p.parse_args()
    main(a.maxq, a.maxden, a.random)
