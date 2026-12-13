#!/usr/bin/env python3
"""All-order cumulant monomials and an independent q=2 diagnostic.

The Fraction checks are exact formal-algebra regression tests. The q=2
numerical experiments use ordinary floats, not interval certificates; the
finite error theorem is proved analytically in the accompanying manuscript.
"""
from fractions import Fraction
from math import factorial, prod, sqrt, pi, exp, log, erfc, gamma, comb
from collections import defaultdict
import sys


def indices(order, max_weight):
    """nu_3,...,nu_(2*order+1) with sum (j-2)*nu_j <= max_weight."""
    weights = tuple(range(1, 2 * order))
    def go(i, left, prefix):
        if i == len(weights):
            yield prefix
            return
        w = weights[i]
        for v in range(left // w + 1):
            yield from go(i + 1, left - v * w, prefix + (v,))
    yield from go(0, max_weight, ())


def weight(nu):
    return sum((j + 1) * k for j, k in enumerate(nu))


def degree(nu):
    return sum((j + 3) * k for j, k in enumerate(nu))


def core_sets(order):
    P = list(indices(order, 2 * order - 1))
    B = [v for v in indices(order, 4 * order - 2)
         if weight(v) >= 2 * order and
         all(weight(v) - j - 1 < 2 * order for j, a in enumerate(v) if a)]
    return P, B


def coeff(nu):
    d = degree(nu)
    if d % 2:
        return Fraction(0)
    return Fraction((-1)**(d // 2) * prod(range(1, d, 2)),
                    prod(factorial(k) * factorial(j+3)**k for j, k in enumerate(nu)))


def exact_checks():
    for r in range(1, 5):
        P, B = core_sets(r)
        checked = 0
        for nu in indices(r, 5*r):
            assert (degree(nu) - weight(nu)) == 2 * sum(nu)
            if weight(nu) >= 2*r:
                assert any(all(a <= b for a,b in zip(v,nu)) for v in B)
            checked += 1
        # An independent lambda-polynomial exp recurrence. theta and cumulants
        # represented by a rational test point, so all arithmetic is exact.
        for x in [Fraction(-2,3), Fraction(2,5), Fraction(1)]:
            p = [Fraction(0)] + [x**(j+2)*Fraction((-1)**j, j+1)
                                  for j in range(1,2*r)]
            e = [Fraction(1)]
            for k in range(1,2*r):
                e.append(sum(j*p[j]*e[k-j] for j in range(1,k+1))/k)
            actual = [Fraction(0) for _ in range(2*r)]
            for v in P:
                actual[weight(v)] += prod(p[j+1]**k/factorial(k) for j,k in enumerate(v))
            assert e == actual
        print(f'order {r}: {len(P)} retained, {len(B)} minimal boundary, {checked} exact crossing regressions')
    p,_ = core_sets(3)
    c = {tuple((j+3,k) for j,k in enumerate(v) if k):coeff(v) for v in p if weight(v) in (2,4)}
    assert c == {((4,1),):Fraction(1,8), ((3,2),):Fraction(-5,24),
                 ((6,1),):Fraction(-1,48), ((3,1),(5,1)):Fraction(7,48),
                 ((4,2),):Fraction(35,384), ((3,2),(4,1)):Fraction(-35,64),
                 ((3,4),):Fraction(385,1152)}
    print('Exact Edgeworth coefficients through weight four:', c)


def hermite(n, x):
    if n == 0: return 1.0
    a,b = 1.0,x
    for k in range(1,n): a,b = b,x*b-k*a
    return b


def normal_moment(j, variance):
    return (2*variance)**(j/2)*gamma((j+1)/2)/sqrt(pi)


def evaluation(order, cumulants, moment_sum, moment_max, delta, t, arc_bound):
    P,B = core_sets(order)
    V = cumulants[2]
    s = 2*order+2
    a = [cumulants[j]/factorial(j) for j in range(3,s)]
    D = 2*moment_sum
    def monomial(v): return prod(abs(c)**k/factorial(k) for c,k in zip(a,v))
    def radius_ok(h):
        return sum(abs(c)*h**(j+1) for j,c in enumerate(a))+D*h**(s-2) <= V/4
    M = 2**max(1,int(log(1/t,2))) if t <= .5 else 2
    hi = min(1/M, moment_max**(-1/s))
    lo = 0.0
    for _ in range(60):
        mid = (lo+hi)/2
        if radius_ok(mid): lo = mid
        else: hi = mid
    h = lo
    x = delta/sqrt(V)
    approx = exp(-x*x/2)*sum((-1)**degree(v)*hermite(degree(v),x)*V**(-degree(v)/2)*
                               prod(c**k/factorial(k) for c,k in zip(a,v)) for v in P)
    central = sqrt(2)*(D*normal_moment(s,2/V)+
                         sum(monomial(v)*normal_moment(degree(v),2/V) for v in B))
    poly_tail = sqrt(2)*exp(-V*h*h/4)*sum(monomial(v)*normal_moment(degree(v),2/V) for v in P)
    E = central+poly_tail+arc_bound(h,M,V)
    return approx,E,h


def q2_diagnostic(t, max_order=3):
    import numpy as np
    # q=2: each M_k is negative binomial of shape 1/2, parameter exp(-tk).
    # Its cumulants are half of the sum of m^(j-1) x^m, evaluated by
    # Stirling numbers. All positive terms, no near-zero subtraction.
    s = 2*max_order+2
    Kcut = int(50/t)+1
    k = np.arange(1,Kcut+1,dtype=float)
    x = np.exp(-t*k)
    y = -np.expm1(-t*k)
    p = x/y
    st = [[0]*(s+1) for _ in range(s+1)]
    st[0][0]=1
    for j in range(1,s+1):
        for i in range(1,j+1): st[j][i]=st[j-1][i-1]+i*st[j-1][i]
    ck = [np.zeros_like(k), .5*k*p]
    for j in range(2,s+1):
        ck.append(.5*k**j*sum(st[j-1][i]*factorial(i)*p**i/y for i in range(1,j)))
    K = [float(np.sum(v)) for v in ck]
    # Centered moments from positive cumulants with kappa_1 set to zero.
    moments = [np.ones_like(k),np.zeros_like(k)]
    for j in range(2,s+1):
        moments.append(sum(comb(j-1,i-1)*ck[i]*moments[j-i] for i in range(2,j+1)))
    phi = -.5*float(np.log(y).sum())
    n = round(K[1]); delta = K[1]-n
    # Direct coefficient recurrence from logarithmic derivative, independent of saddle.
    sig = np.zeros(n+1)
    for d in range(1,n+1): sig[d::d] += d
    a = np.zeros(n+1); a[0]=1
    for j in range(1,n+1): a[j]=np.dot(sig[1:j+1],a[j-1::-1])/(2*j)
    G=exp(log(a[n])-n*t-phi)*sqrt(2*pi*K[2])
    def arc_bound(h,M,V):
        weights = x*(1-x)/2
        J = M.bit_length()-1
        block = [M//(2**j) for j in range(J)]
        av = [m*float(np.min(weights[m-1:2*m-1])) for m in block]
        H = 2/pi**2*float(np.sum(weights[M-1:2*M-1]*k[M-1:2*M-1]**2))
        L = av[0]/(8*pi*pi)
        A=np.cumsum(av)/4
        return (sqrt(V/(2*H))*erfc(h*sqrt(H)) + sqrt(V/(2*L))/M*erfc(pi/2*sqrt(L)) +
            sqrt(2*V/pi)*sum((pi*2**j/M)*exp(-a) for j,a in enumerate(A)))
    print(f'q=2 t={t} n={n} delta={delta:.6g} G={G:.12g}')
    for r in range(1,max_order+1):
        v=moments[2*r+2]
        H,E,h=evaluation(r,K,float(v.sum()),float(v.max()),delta,t,arc_bound)
        err=abs(H-G)
        assert err <= E + 2e-10
        print(f'  order={r}: approx={H:.12g} actual_abs_err={err:.4g} bound={E:.4g} h/t={h/t:.4g}')


if __name__ == '__main__':
    exact_checks()
    if '--diagnostic' in sys.argv:
        for t in [.1,.04,.025,.01]: q2_diagnostic(t)
