#!/usr/bin/env python3
"""Exact rational certificate for uniform Class 2 non-Stieltjes interval.

Uses the last-rank recurrence, not a guessed moment representation.
The analytic operator inequality and moment identity are proved in the note.
Run with Python 3 (no dependencies).
"""
from fractions import Fraction as F
from itertools import permutations


def moments(q, n):
    p = [F(1)]
    v = [F(1)]
    for m in range(1, n + 1):
        tot = sum(v)
        p.append(tot)
        prefix = F(0)
        w = []
        for k in range(m + 1):
            w.append(prefix + q**k * (tot - prefix))
            if k < m:
                prefix += v[k]
        v = w
    return p


# Independent literal permutation count for several small cases.
for q in [F(0), F(1, 5), F(1, 3), F(1)]:
    p = moments(q, 7)
    for n in range(8):
        expected = 0
        for pi in permutations(range(n)):
            occ = sum(pi[i] < pi[j+1] < pi[j]
                      for j in range(1, n-1) for i in range(j))
            expected += q**occ
        assert p[n] == expected, (q, n)
    assert p[:5] == [1, 1, 2, 5+q, 15+6*q+3*q*q]

# Parent interval x in [a,b], target y=q^2*[L,U].
q0 = F(1, 5)
L, U = F(5, 2), F(49, 10)
a, b = L-1, U-1
assert q0*U < 1
assert (1-q0)**2*2*L > 1  # -numerator of F increases in Y
assert (1-q0)*L > q0       # -numerator decreases in q
N = (1-q0)**2*L**2-(1-q0*q0)*L-1
assert N == F(3, 5)
D = U**2*(1+q0)*(1+U)**2*(1+q0*U)
# E[X^2(X-a)(b-X)] = 3/10 - 3q/5 - 3q^2.
# Monotonically decreasing for q>=0.
p = moments(q0, 24)
mass_num = -p[4]+(a+b)*p[3]-a*b*p[2]
assert mass_num == F(3, 50)
mass = mass_num*4/(b*b*(b-a)**2)
assert mass == F(25, 9126)
negative = F(2, 3)*N*mass/D
# Tail divided by q^2: r=q^(n+1), j>=3. For r<=1/16, the
# bracket 1/(1-r)+(3-3r+r^2)/(1-r)^3 is <5.
assert q0**25 <= F(1, 16)
assert F(16, 15)+3*F(16, 15)**3 < 5
# Each P_n(q) is monotone, so q=q0 bounds the whole interval.
tail = 15*p[24]*q0**25/(L-q0)**24
assert negative > F(1, 2000000)
assert tail < F(1, 6000000)
assert tail < negative
print('PASS: independent literal counts through n=7 at four q values')
print('PASS: all exact rational bounds for 0<q<=1/5')
print('negative/q^2 >=', negative, 'approx', float(negative))
print('tail/q^2 <=', float(tail))
print('P24(1/5) approx', float(p[24]))
