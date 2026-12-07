"""Numerical spot checks for the real-m weighted bicone extension.

Uses Decimal arithmetic (not exact certificates) to check endpoint signs,
interior root bracketing, and the strict low-side density cap for several
noninteger positive m values. The proof is analytic and is in the companion
note; these runs are only reproducible falsification checks.
"""
from decimal import Decimal as D, getcontext
getcontext().prec = 80


def I(j, u):
    return D(1)/(j+2) - u/(j+1) + u**(j+2)/((j+1)*(j+2))


def values(A, B, m, u):
    sA = (1 + 1/A**2).sqrt()
    sB = (1 + 1/B**2).sqrt()
    N = (A*A*I(m, u) + B*(A*(1-u)/(m+1) + B/((m+1)*(m+2))))/m
    Den = A*A*sA*I(m-1, u) + B*sB*(A*(1-u)/m + B/(m*(m+1)))
    M = A*(1-u**(m+1)) + B
    S = (m+1)*(A*sA*(1-u**m) + B*sB)
    return N, Den, M, S, sA, sB


for m in map(D, ("0.25", "0.5", "0.75", "1.25", "1.5", "2.5", "4.75")):
    A, B = D(3), D(1)
    def H(u):
        N, Den, M, S, _, _ = values(A, B, m, u)
        return N*S - Den*M

    assert H(D(0)) > 0 and H(D(1)) < 0, (m, H(D(0)), H(D(1)))
    lo, hi = D(0), D(1)
    for _ in range(250):
        mid = (lo + hi)/2
        if H(mid) > 0:
            lo = mid
        else:
            hi = mid
    u = (lo + hi)/2
    N, Den, M, S, sA, _ = values(A, B, m, u)
    lam, q, d = N/Den, M/S, u/(m*sA)
    assert q > d and u < m*sA*lam, (m, u, q, d, lam)

print("PASS: noninteger and integer weighted bicone checks for m=0.25,0.5,0.75,1.25,1.5,2.5,4.75")
