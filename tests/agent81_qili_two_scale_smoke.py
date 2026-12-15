#!/usr/bin/env python3
"""Numerical smoke test for Agent 6's two-scale upper-branch expansion.

This is deliberately a sanity check, not a substitute for the analytic
uniform-remainder argument in global-critical-agent6.md.
"""
import mpmath as mp

mp.mp.dps = 70

def chi(y):
    if abs(y) < mp.mpf("1e-30"):
        return 1 + y/2 - y*y/6 + y**3/12 - y**4/20
    return (1+y)*mp.log(1+y)/y

def chi_prime(y):
    if abs(y) < mp.mpf("1e-30"):
        return mp.mpf(1)/2 - y/3 + y*y/4 - y**3/5
    return (y-mp.log(1+y))/(y*y)

beta = mp.findroot(lambda z: chi(z*z)-2, (mp.mpf("1.9"), mp.mpf("2.1")))
c0 = mp.log(2*mp.pi)/2

def Z_and_W(u):
    def rfun(z):
        return u/(1+u*mp.log(z))
    z = mp.findroot(
        lambda z: chi(z*z)-2+2*rfun(z),
        (beta-mp.mpf("0.2"), beta+mp.mpf("0.2")),
    )
    r = rfun(z)
    a0 = -mp.mpf(1)/2 + (c0+mp.mpf(1)/2)*r-r*r/2
    az = 2*z*chi_prime(z*z)
    bz = -z*(1+z*z)*chi_prime(z*z) - ((1-z*z)*(1-r)+2*a0)/z
    return z, -bz/az

def actual_upper_critical_point(lam):
    tau = lam*lam
    def equation(z):
        x = lam*z
        h = x*(x-1)
        y = h/(x+tau)
        q = x*mp.digamma(x)/mp.loggamma(x)
        e = (2*x-1-y)/((x-1)*chi(y))
        return q-e
    z = mp.findroot(
        equation,
        (beta-mp.mpf("0.05"), beta+mp.mpf("0.05")),
    )
    return lam*z

# Check the closed form for W(0).
_, w0 = Z_and_W(mp.mpf(0))
w0_exact = -(1+beta*beta)/(2*(beta*beta-1))
assert abs(w0-w0_exact) < mp.mpf("1e-55")

for exponent in (4, 5, 6):
    lam = mp.mpf(10)**exponent
    u = 1/mp.log(lam)
    z, w = Z_and_W(u)
    x_actual = actual_upper_critical_point(lam)
    scaled_error = lam*(x_actual-(lam*z+w))
    # The proved expansion predicts a bounded scaled error; the observed
    # value tends to -1/2. Keep a generous numerical margin.
    assert abs(scaled_error) < 2, (exponent, scaled_error)
    print(
        f"lambda=1e{exponent}: Z={mp.nstr(z,18)} "
        f"W={mp.nstr(w,18)} lambda*error={mp.nstr(scaled_error,18)}"
    )

print("two-scale asymptotic smoke test: PASS")
