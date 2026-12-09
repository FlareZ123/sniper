#!/usr/bin/env python3
"""Exact rational field-threshold checks for the odd q-Kneser third-moment bound."""
from fractions import Fraction as F
from math import comb


def prime_powers_below(limit):
    out = set()
    for p in range(2, limit):
        if any(p % d == 0 for d in range(2, int(p**0.5) + 1)):
            continue
        x = p
        while x < limit:
            out.add(x)
            x *= p
    return sorted(out)


def bounded_sequences(N, colors, h):
    a = [1] + [0] * N
    for _ in range(colors):
        a = [sum(comb(i, r) * a[i-r] for r in range(min(i, h)+1))
             for i in range(N+1)]
    return a[N]


def third_moment_bound(k, q):
    assert k >= 5 and k % 2 == 1 and q >= 2
    h = (k-1)//2
    N = k+2
    n = k*(h+2)-1
    g = (q*q-1)*(q*q-q)
    R = 1+(q+1)*(q**k-1)
    A, rem = divmod(R**N-1-(q+1)*(q**(k*N)-1), g)
    assert rem == 0
    S = bounded_sequences(N, q+1, h)
    B, rem = divmod(S*(q**k-1)**N, g)
    assert rem == 0
    delta = F(S, (q+1)**N)
    p = F(1, q**(2*n))
    alpha = A*p
    lam = B*p
    L = (q**(N+(k-1)*h-1)-1)//(q-1)
    P3 = q*q+q+1
    P4 = q**3+q*q+q+1
    mu = lam*(q+1)*L/q**n
    E1 = mu*(lam+F(P3*L, q**n)+P3)/2
    E2 = lam*lam*P4*F(L, q**n)/6
    z = F(q-1, q**k-1)
    E3 = lam*lam*g*(z+(1-z)/(q+1))**N/(6*delta)
    return 1-alpha+(lam*lam-lam*p)/2-lam**3/6-E1-E2-E3


def main():
    for k in range(5, 24, 2):
        lower = 2*k+9
        upper = 3*(k+2)
        qs = [q for q in prime_powers_below(upper) if q >= lower]
        values = [third_moment_bound(k, q) for q in qs]
        assert values and all(value > 0 for value in values), (k, qs, values)
        print(f"k={k}; q={','.join(map(str, qs))}; "
              f"minimum={float(min(values)):.9f}; exact_positive=true")


if __name__ == "__main__":
    main()
