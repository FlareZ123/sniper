"""Exact rational effective constants for uniform normalized Kummer zero theorem.
No external dependencies. Analytic proof in effective-zero-review-agent8.md.
"""
from fractions import Fraction as F


def product_bound(c, r, sign):
    """For prod_{j>=0}(1+sign*c*r**j), lower (-) or upper (+)."""
    assert 0 < r < 1 and c >= 0 and sign in (-1, 1)
    if sign == -1:
        assert c < 1
    p = F(1)
    n = 0
    term = c
    while 2*term > 1-r:
        p *= 1 + sign*term
        term *= r
        n += 1
    assert p > 0 and term/(1-r) <= F(1,2)
    return p/2 if sign == -1 else 2*p, n


def cutoff(rho, B):
    """Uniform for 0<|q|<=rho**2, |b|<=B. Count k>=K0; series k>=K1."""
    rho, B = F(rho), F(B)
    assert 0 < rho < 1 and B >= 0
    r, C = rho**2, B+1
    D, nD = product_bound(r, r, -1)
    E, nE = product_bound(rho, r, -1)
    P, nP = product_bound(B*r, r, 1)
    U, nU = product_bound(r, r, 1)
    d = (1-r)/4
    V, nV = product_bound(r/(1-d), r, -1)
    theta = D*E**2
    A = V**2/((1+d)*U**2)
    M = 8*C/A
    # The outer circle error inequality. Conditions monotone in k.
    K0 = 0
    while True:
        y = rho**(2*K0+1)
        if C*y <= F(1,2) and B*y <= (1-r)/2 and 4*P*C*rho**((K0+1)**2) < theta:
            break
        K0 += 1
    K1 = max(1, K0+1)
    while True:
        x = r**K1/(1-d)
        h = F(1,2*(K1+1))
        e = P*r**(K1*(K1+1)//2)/D**3
        if h <= d and C*x <= F(1,2) and B*x <= (1-r)/2 and 2*M*(K1+1)*e < 1:
            break
        K1 += 1
    # Independent boundary and successive-index ratio checks.
    assert r**(K1+1) < F(1,2)
    assert 1-d > rho and 1+d < 1/rho
    return K0, K1, (nD,nE,nP,nU,nV), (D,E,P,A,M)


if __name__ == '__main__':
    for rho in [F(1,5),F(1,2),F(3,4),F(9,10),F(19,20)]:
        for B in [0,1,5,20]:
            k0,k1,n,_ = cutoff(rho,B)
            print(f'rho={rho} B={B} count={k0} series={k1} prefixes={n}')
