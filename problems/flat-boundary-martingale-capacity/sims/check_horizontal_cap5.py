#!/usr/bin/env python3
"""Exact scalar checks for weighted concave-width and branch-clearance theorem."""
from fractions import Fraction as F
from math import comb
from random import Random


def homogeneous(n, *xs):
    """h_n, computed by complete homogeneous recurrence in each variable."""
    h = [F(1)] + [F(0)] * n
    for x in xs:
        for k in range(1, n + 1):
            h[k] += x * h[k - 1]
    return h[n]


def pmul(p, q):
    r = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            r[i+j] += x*y
    return r


def pint(p, l, r):
    return sum(c*(r**(i+1)-l**(i+1))/F(i+1) for i,c in enumerate(p))


def width_integrals(n,a,v):
    rho = [F(comb(n,k))*a**(n-k)*(1-a)**k for k in range(n+1)]
    J0 = pint(pmul(rho,[F(1),F(-1)]),F(0),F(1))
    parts = []
    if v:
        parts.append((F(0),v,[F(0),1/v]))
    if v < 1:
        parts.append((v,F(1),[1/(1-v),-1/(1-v)]))
    I1 = J1 = I2 = F(0)
    for l,r,w in parts:
        I1 += pint(pmul(rho,w),l,r)
        J1 += pint(pmul(pmul(rho,w),[F(1),F(-1)]),l,r)
        I2 += pint(pmul(rho,pmul(w,w)),l,r)
    return I1,J1,J0,I2


def gamma(n,a):
    return (1-a)/((2**(n+1))*(n+3)*comb(n+2,2)**2)


def main():
    tent_checks = ratio_checks = 0
    for n in range(1,13):
        for a in map(F,['1/100','1/10','1/3','1/2','9/10','99/100']):
            for i in range(17):
                v = F(i,16)
                c = a+(1-a)*v
                H = homogeneous(n,a,F(1),c)
                C = homogeneous(n,a,a,F(1))
                U = homogeneous(n,a,a,F(1),c)
                V = homogeneous(n,a,F(1),c,c)
                I1,J1,J0,I2 = width_integrals(n,a,v)
                f = (n+1)*(n+2)
                assert I1 == H/f and J0 == C/f
                assert J1 == (U+(1-v)*V)/(f*(n+3))
                assert I2 == 2*V/(f*(n+3))
                assert H*U >= C*V
                assert J1/I1-J0*I2/(2*I1**2) >= gamma(n,a) > 0
                tent_checks += 1
                prev = F(1)
                for k in range(1,n+1):
                    ratio = homogeneous(k,a,F(1),c)/homogeneous(k,a,a,F(1))
                    assert ratio >= prev and (c == a or ratio > prev)
                    prev = ratio
                    ratio_checks += 1
    # Nonnegative mixtures of tents: exact integration on the common break grid.
    rng = Random(20261207)
    mixture_checks = 0
    for _ in range(150):
        n = rng.randrange(1,9)
        a = F(rng.randrange(1,19),20)
        vs = sorted(set(F(rng.randrange(0,21),20) for _ in range(5)))
        amps = [F(rng.randrange(1,10),7) for _ in vs]
        knots = sorted(set([F(0),F(1)]+vs))
        rho = [F(comb(n,k))*a**(n-k)*(1-a)**k for k in range(n+1)]
        J0 = pint(pmul(rho,[F(1),F(-1)]),F(0),F(1))
        I1 = J1 = I2 = F(0)
        for l,r in zip(knots,knots[1:]):
            w = [F(0),F(0)]
            for v,h in zip(vs,amps):
                p = [F(0),1/v] if r <= v else [1/(1-v),-1/(1-v)]
                w[0] += h*p[0]; w[1] += h*p[1]
            I1 += pint(pmul(rho,w),l,r)
            J1 += pint(pmul(pmul(rho,w),[F(1),F(-1)]),l,r)
            I2 += pint(pmul(rho,pmul(w,w)),l,r)
        assert J1/I1-J0*I2/(2*I1**2) >= gamma(n,a)
        mixture_checks += 1
    print(f'PASS {tent_checks} exact tent integral/gap checks, {ratio_checks} ratio steps, {mixture_checks} piecewise-linear mixtures')


if __name__ == '__main__':
    main()
