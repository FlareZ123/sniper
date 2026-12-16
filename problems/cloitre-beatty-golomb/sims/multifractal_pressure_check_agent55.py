#!/usr/bin/env python3
"""Floating-point corroboration for the square-order pressure identities."""
import math


def build(p):
    s = len(p)
    assert s >= 2 and all(x > 0 for x in p) and abs(sum(p) - 1) < 1e-12
    logs = [math.log(x / s) for x in p]

    def log_m(t):
        values = [t * z for z in logs]
        shift = max(values)
        return shift + math.log(sum(math.exp(v - shift) for v in values))

    def mean_log(t):
        return sum(math.exp(t*z-log_m(t))*z for z in logs)

    def tau(q):
        target = -log_m(q)
        lo, hi = -2048.0, 2048.0
        for _ in range(240):
            mid = (lo + hi) / 2
            if log_m(mid) > target:
                lo = mid
            else:
                hi = mid
        return -(lo + hi) / 2

    def tau_prime(q):
        t = tau(q)
        return mean_log(q) / mean_log(-t)
    return tau, tau_prime


def check(p):
    s = len(p)
    tau, deriv = build(p)
    for q in (-5., -2., -1., 0., .5, 1., 2., 5.):
        t = tau(q)
        assert abs(tau(-t) + q) < 2e-10
        assert abs(deriv(-t) * deriv(q) - 1) < 2e-10
    assert abs(tau(1)) < 2e-10 and abs(tau(0) + 1) < 2e-10
    h = -sum(x*math.log(x) for x in p)
    g = -sum(math.log(x) for x in p)/s
    d = (math.log(s)+h)/(math.log(s)+g)
    assert abs(deriv(1)-d) < 2e-10
    if max(p) > min(p):
        pmax, pmin = max(p), min(p)
        mmax, mmin = p.count(pmax), p.count(pmin)
        amin = math.log(s/pmax)/math.log(s/pmin)
        amax = 1/amin
        fmin = math.log(mmax*mmin)/math.log(s/pmin)
        fmax = math.log(mmax*mmin)/math.log(s/pmax)
        assert amin < 1 < amax and abs(fmin/amin-fmax) < 2e-12
        print(p, "d=", round(d, 12), "alpha=", (amin, amax), "f_end=", (fmin, fmax))
    else:
        print(p, "uniform: d=1")


if __name__ == "__main__":
    for vector in ([1/3, 2/3], [.1, .2, .3, .4], [.3, .3, .2, .2], [.25]*4):
        check(list(vector))
    print("all pressure and endpoint diagnostics passed")
