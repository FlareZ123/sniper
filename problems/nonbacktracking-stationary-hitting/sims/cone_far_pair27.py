#!/usr/bin/env python3
"""Exact scalar certificate for the cubic far-pair p-adic obstruction."""
from fractions import Fraction as F


def valuation(x, p):
    if not x:
        return float('inf')
    n, d = abs(x.numerator), x.denominator
    ans = 0
    while n % p == 0:
        n //= p
        ans += 1
    while d % p == 0:
        d //= p
        ans -= 1
    return ans


def certificate():
    X, f, b, p = 24, 3, 7, 260
    u, a, q = X - 1 - f, p - 1, b + 1
    Y = F(X*a, b)
    v0 = F(p*q, u)
    assert (Y, v0) == (888, 104)
    t, w, v, h = 1/(X+Y), F(1,u+p), 1/(v0+q), X/(X+Y)
    eta = 1/(h/w+(1-h)/v)
    G, Go = 1/(1-t-w), 1/(1-t-v)
    ci, co, c = 1/(1-2*w), 1/(1-2*v), 1/(1-w-v)
    D = (1-t-w)*(w+t-2*t*eta/(1+eta))
    U = (1-2*t)*t/(1+eta)+(w-t)**2
    Q = (1-t-w)*(h+(1-h)*w/(1-t))
    Lam = G+(u+1)*ci+a*c
    beta = (Lam/ci+f)*U-Q
    val = lambda x: valuation(x,2)
    z, r = val(Go), min(val(b*c),val(co))
    gamma, alpha, lam = val(c),val(ci),val(Lam)
    m0 = min(map(val,(D,U,Q)))
    Cstar = max(alpha+1,lam)
    e = 2*gamma-z
    jmin = m0+alpha-Cstar
    error = e+jmin-alpha
    assert (z,r,gamma,alpha,lam,m0,Cstar,e,jmin,error) == (0,3,4,2,2,-8,3,8,-9,-3)
    assert z<r and e>Cstar
    assert beta == F(15759145929841307,55945772560730400)
    assert val(beta) == -5 < error
    assert X > 1+f+f*(f-1)
    print('PASS: far-pair valuation -5 < -3, cubic radius-two bound 10 < 24')
    print('beta =',beta)


if __name__ == '__main__':
    certificate()
