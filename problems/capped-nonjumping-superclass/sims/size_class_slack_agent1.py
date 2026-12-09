#!/usr/bin/env python3
"""Exact rational diagnostics for A1 size-class slack, not a geometry proof."""
from fractions import Fraction as F
from random import Random

rng = Random(4065)


def epsilons(k, rho):
    return [rho * (F(1, 2**j) + F(1, k+1)) / 32 for j in range(k+1)]


def schedule(k, rho, r0):
    eps = epsilons(k, rho)
    a = [F((i+1)**2)/(eps[i]*eps[i+1]) for i in range(k)]
    assert sum(eps) <= 3*rho/32
    assert all(eps[j] >= rho/F(32*(k+1)) for j in range(k+1))
    assert a[0] >= 512/rho**2
    assert all(a[i] <= 2048 * 16**i / rho**2 for i in range(k))
    assert all(a[i] <= a[i+1] for i in range(k-1))
    # Start with delta0=1 and prescribed ratio r0; then normalize delta_k=D.
    lam = r0/a[0]
    ds = [F(1)]
    for i in range(k):
        ds.append(lam*a[i]*ds[-1]**2)
        assert ds[-1] >= 4*ds[-2]
    # Exact repeated-squaring unroll before normalization.
    prod = lam**(2**k-1)
    for i in range(k):
        prod *= a[i]**(2**(k-1-i))
    assert prod == ds[-1]
    sc = 8*ds[-1]
    ds = [d/sc for d in ds]
    lam *= sc
    assert ds[-1] == F(1,8)
    for i in range(k):
        assert ds[i+1] == lam*a[i]*ds[i]**2
    return eps, a, ds, lam


def diagnostics():
    schedules = charge_checks = slack_checks = 0
    for k in range(1, 10):
        for rho in [F(1), F(1,2), F(1,7)]:
            for r0 in [F(4), F(9,2), F(17)]:
                eps, a, ds, lam = schedule(k, rho, r0)
                schedules += 1
                cut = [eps[j]*ds[j+1]/8 for j in range(k)]
                for j in range(1,k+1):
                    tau = [eps[j]/(8*(i+1)**2) for i in range(j)]
                    assert all(tau[i] >= rho/F(256*(k+1)*(i+1)**2) for i in range(j))
                    assert sum(tau) <= eps[j]/4
                    z = sum(ds[i]**2/tau[i] for i in range(j))
                    assert z <= 9*j*j*ds[j-1]**2/eps[j]
                    assert z <= 72*cut[j-1]/lam
                    charge_checks += 1
                ss = [cut[0]/2, F(1)] + cut + [3*x/2 for x in cut]
                for s in ss:
                    j = next((i for i in range(k) if s <= cut[i]), k)
                    if j:
                        assert s > cut[j-1]
                    if j < k:
                        assert sum(min(F(1),2*s/d) for d in ds[j+1:]) <= eps[j]/2
                    for _ in range(16):
                        f = [F(rng.randrange(17),16)*min(F(1),2*s/d) for d in ds]
                        charge = sum(max(F(0),f[i]-eps[j]/(8*(i+1)**2)) for i in range(j))
                        assert sum((1-eps[i])*f[i] for i in range(k+1)) <= 1+charge
                        slack_checks += 1
    mass = moment = 0
    for k in range(1, 501):
        mass, moment = 2*mass+1, 2*moment+(k-1)
        assert mass == 2**k-1 and moment == mass-k
    A = 2**23
    assert F(4,2048) + F(131072,A)*F(80,27) < F(1,8)
    assert sum(F((i+1)**2,4**i) for i in range(100)) < F(80,27)
    print(f"PASS schedules={schedules} contact arithmetic={charge_checks} slack={slack_checks} dyadic=500")


if __name__ == '__main__':
    diagnostics()
