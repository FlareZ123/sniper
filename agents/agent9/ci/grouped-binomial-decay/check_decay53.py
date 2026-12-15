#!/usr/bin/env python3
"""Exact rational certificate for the p/q=5/3 negative-axis factor bound."""
from fractions import Fraction as Q
from math import prod

R = Q(11, 10)
M = 8
S = [R**j + R**(-j) - 2 for j in range(1, M + 1)]


def solve_linear(a, b):
    n = len(b)
    a = [list(row) + [b[i]] for i, row in enumerate(a)]
    for col in range(n):
        pivot = next(i for i in range(col, n) if a[i][col])
        a[col], a[pivot] = a[pivot], a[col]
        v = a[col][col]
        a[col] = [x / v for x in a[col]]
        for i in range(n):
            if i == col:
                continue
            v = a[i][col]
            if v:
                a[i] = [x - v * y for x, y in zip(a[i], a[col])]
    return [a[i][-1] for i in range(n)]


# Lagrange weights: sum_j A_j s_j^(k+1) = (-1)^(k+1) 2*4^k.
V = [[S[j] ** (k + 1) for j in range(M)] for k in range(M)]
B = [(-1) ** (k + 1) * 2 * 4**k for k in range(M)]
A = solve_linear(V, B)
for k in range(M):
    assert sum(A[j] * S[j] ** (k + 1) for j in range(M)) == B[k]


def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else Q(0)) +
            (b[i] if i < len(b) else Q(0)) for i in range(n)]


def pscale(c, a):
    return [c * x for x in a]


def pmul(a, b):
    out = [Q(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def pprod(values):
    out = [Q(1)]
    for x in values:
        out = pmul(out, [Q(1), x])
    return out


def trim(a):
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


# Clear the denominator in G'(w) = 2/(1-4w) + sum A_j s_j/(1+s_j w).
base = pscale(Q(2), pprod(S))
num = base
for j in range(M):
    others = S[:j] + S[j + 1:]
    term = pscale(A[j] * S[j], pmul([Q(1), Q(-4)], pprod(others)))
    num = padd(num, term)
target = [Q(0)] * M + [Q(2) * prod(Q(4) + x for x in S)]
assert trim(num) == trim(target)


# C_j(t) = r^(j rho)+r^(-j rho) when t=r^rho+r^(-rho).
cheb = [[Q(2)], [Q(0), Q(1)]]
for j in range(1, M):
    nxt = padd(pmul([Q(0), Q(1)], cheb[j]), pscale(Q(-1), cheb[j - 1]))
    cheb.append(trim(nxt))
K = [Q(1)]
for j in range(1, M + 1):
    K = padd(K, pscale(A[j - 1], padd(cheb[j], [Q(-2)])))
K = trim(K)

# Rational enclosure of a=(11/10)^(3/5), hence t=a+1/a.
lo, hi = Q(10588, 10000), Q(10589, 10000)
assert lo**5 < Q(1331, 1000) < hi**5
tlo, thi = lo + 1 / lo, hi + 1 / hi
mid, rad = (tlo + thi) / 2, (thi - tlo) / 2

# Exact Taylor coefficients of K(mid+h), via Horner composition.
shifted = [Q(0)]
for c in reversed(K):
    shifted = padd([c], pmul([mid, Q(1)], shifted))
shifted = trim(shifted)
assert len(shifted) == M + 1
midpoint = shifted[0]
variation = sum(abs(shifted[k]) * rad**k for k in range(1, M + 1))
assert midpoint < -Q(39, 500)
assert variation < Q(3, 2000)
assert midpoint + variation < -Q(3, 40)


# Uniform monotonicity: K'(t)<-70 on the interval corresponding to 3/5<=rho<=1.
Kprime = [Q(i) * K[i] for i in range(1, len(K))]
t_right = Q(221, 110)
derivative_uppers = []
for i in range(8):
    left = tlo + (t_right - tlo) * i / 8
    right = tlo + (t_right - tlo) * (i + 1) / 8
    center, radius = (left + right) / 2, (right - left) / 2
    shifted_prime = [Q(0)]
    for c in reversed(Kprime):
        shifted_prime = padd([c], pmul([center, Q(1)], shifted_prime))
    shifted_prime = trim(shifted_prime)
    upper = shifted_prime[0] + sum(abs(shifted_prime[k]) * radius**k for k in range(1, len(shifted_prime)))
    assert upper < -70
    derivative_uppers.append(upper)

print("PASS: eight exact moment equations")
print("PASS: exact derivative numerator identity")
print("PASS: fifth-root rational enclosure")
print("PASS: K(mid) < -39/500")
print("PASS: Taylor variation < 3/2000")
print("PASS: K(t) < -3/40 for every rho in [3/5,1]")
print("PASS: K prime < -70 on eight exact subintervals")
