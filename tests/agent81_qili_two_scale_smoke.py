#!/usr/bin/env python3
"""Numerical smoke test for the third-term two-scale upper-branch expansion.

This is a sanity check only; the uniform asymptotic remainder is proved in
problems/qi-li-gamma-monotonicity-transition/im-results/agent81-third-term-asymptotic.md.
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

def chi_second(y):
    if abs(y) < mp.mpf("1e-25"):
        return -mp.mpf(1)/3 + y/2 - 3*y*y/5
    return (y*y/(1+y)-2*y+2*mp.log(1+y))/(y**3)

C = mp.log(2*mp.pi)/2
beta = mp.findroot(lambda z: chi(z*z)-2, (mp.mpf("1.9"), mp.mpf("2.1")))

def rfun(z, u):
    return u/(1+u*mp.log(z))

def a0(r):
    return -mp.mpf(1)/2 + (C+mp.mpf(1)/2)*r-r*r/2

def a1(r):
    return -r/12 + (C/2+mp.mpf(1)/6)*r*r-r**3/4

def A0(z, u):
    return chi(z*z)-2+2*rfun(z,u)

def B0(z, u):
    r=rfun(z,u)
    return -z*(1+z*z)*chi_prime(z*z)-((1-z*z)*(1-r)+2*a0(r))/z

def C2(z, u):
    r=rfun(z,u)
    b1=(1-z*z)/z
    b2=z*z+1/(z*z)
    return (
        z*z*(1+z*z)*chi_prime(z*z)
        + mp.mpf(1)/2*z*z*(1+z*z)**2*chi_second(z*z)
        - (2*a1(r)/(z*z)+b1*a0(r)/z+b2*(1-r))
    )

def ZWV(u):
    if abs(u) < mp.mpf("1e-30"):
        guesses=(beta-mp.mpf("0.2"),beta+mp.mpf("0.2"))
    else:
        guesses=(beta-4*u,beta-2*u)
    z=mp.findroot(lambda z:A0(z,u),guesses)
    Az=mp.diff(lambda q:A0(q,u),z)
    Azz=mp.diff(lambda q:A0(q,u),z,2)
    Bz=mp.diff(lambda q:B0(q,u),z)
    w=-B0(z,u)/Az
    v=-(C2(z,u)+Bz*w+mp.mpf(1)/2*Azz*w*w)/Az
    return z,w,v

def actual_upper_critical_point(lam,zguess):
    tau=lam*lam
    def equation(z):
        x=lam*z
        h=x*(x-1)
        y=h/(x+tau)
        q=x*mp.digamma(x)/mp.loggamma(x)
        e=(2*x-1-y)/((x-1)*chi(y))
        return q-e
    z=mp.findroot(equation,(zguess-mp.mpf("0.05"),zguess+mp.mpf("0.05")))
    return lam*z

# Independent closed form for V(0).
_,_,v0=ZWV(mp.mpf(0))
s=beta*beta
v0_closed=(2*s**4-5*s**2-2*s+1)*(1+s)/(8*beta*(s-1)**3)
assert abs(v0-v0_closed) < mp.mpf("1e-55")

for exponent in (4,5,6):
    lam=mp.mpf(10)**exponent
    u=1/mp.log(lam)
    z,w,v=ZWV(u)
    x_actual=actual_upper_critical_point(lam,z)
    scaled_error=lam*(x_actual-(lam*z+w))
    assert abs(scaled_error-v) < mp.mpf("0.1"), (exponent,scaled_error,v)
    print(
        f"lambda=1e{exponent}: V(u)={mp.nstr(v,18)} "
        f"lambda*error={mp.nstr(scaled_error,18)}"
    )


def J(x):
    return mp.loggamma(x)*(2*x-1)-x*(x-1)*mp.digamma(x)

a=mp.findroot(J,(mp.mpf("3.5"),mp.mpf("5.5")))
Jprime=mp.diff(J,a)
assert Jprime>0
lower_coefficient=(2*a+1)*a*(a-1)*mp.loggamma(a)/(2*Jprime)

def actual_lower_critical_point(tau):
    def equation(x):
        h=x*(x-1)
        y=h/(x+tau)
        q=x*mp.digamma(x)/mp.loggamma(x)
        e=(2*x-1-y)/((x-1)*chi(y))
        return q-e
    delta=lower_coefficient/tau
    return mp.findroot(equation,(a+delta/2,a+3*delta/2))

for exponent in (4,5,6):
    tau=mp.mpf(10)**exponent
    x_lower=actual_lower_critical_point(tau)
    scaled_lower=tau*(x_lower-a)
    assert abs(scaled_lower-lower_coefficient)<mp.mpf("0.1"), (exponent,scaled_lower,lower_coefficient)
    print(
        f"tau=1e{exponent}: lower coefficient={mp.nstr(lower_coefficient,18)} "
        f"tau*(x_minus-a)={mp.nstr(scaled_lower,18)}"
    )

print("upper and lower critical-branch asymptotic smoke tests: PASS")
