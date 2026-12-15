"""Floating-point diagnostic for uniform upper-region phase births.
No sign or theorem proof relies on these samples; see analytic manuscript.
The stable variable is p=3-beta, e=2-alpha; no near-corner subtraction of alpha.
"""
import math
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import gammaln, gamma


def fold_value(T, p, e):
    alpha = 2-e
    eta = p-e
    delta = 1-p
    theta = math.pi/alpha
    y = math.pi*e/(2*alpha)
    s, lam = math.cos(y), math.sin(y)
    a = math.sin(math.pi*min(eta, delta+e))/math.pi
    b = math.sin(math.pi*min(p, delta))/math.pi
    c = math.cos(math.pi*e)
    G = gamma(delta+e)
    logM_const = -gammaln(delta+e)

    def cut(x):
        t = (T-eta*theta+x)/s
        def f(v):
            w = (v/t)**alpha
            den = 1+2*c*w+w*w
            return math.exp(-v)*v**(eta-1)*w*(b-2*c*a-a*w)/den
        def f1(v):
            w = (v/t)**alpha
            den = 1+2*c*w+w*w
            return math.exp(-v)*v**eta*(a+b*w)/den
        r = G*quad(f, 0, math.inf, epsabs=1e-14, epsrel=1e-10)[0]
        mu = G*quad(f1, 0, math.inf, epsabs=1e-14, epsrel=1e-10)[0]/(t*(1+r))
        h = math.log1p(-e/2)+lam*t-eta*math.log(t)+logM_const+math.log1p(r)-math.log(math.cos(x))
        hx = (lam-mu)/s+math.tan(x)
        return h, hx
    x = brentq(lambda x: cut(x)[1], -1.5, 1.5, xtol=2e-14)
    return cut(x)[0]


def birth(T, p):
    # The proof ensures a unique interior birth; solve in relative coordinate.
    return p*brentq(lambda y: fold_value(T,p,p*y)/p, 1e-13, min(1-1e-13,0.5/p), xtol=2e-14)


def lambert_approx(T,p):
    # Solve the exact logarithmic equation instead of constructing huge exp(k delta).
    delta=1-p
    L=math.log(T)
    k=math.pi*T/4+L
    # log Gamma(delta) evaluated with log Gamma(1+delta) avoids overflow at delta=0.
    def f(y):
        e=p*y
        return (k*e + math.log(delta+e)-p*L-gammaln(1+delta))/p
    return p*brentq(f,1e-15,1,xtol=2e-14)


if __name__ == '__main__':
    max_scaled = 0
    for n in (10, 100, 1000):
        T=2*math.pi*n
        for p in (1, .95, .5, .1, .001, 1e-6):
            e = birth(T,p)
            approx = lambert_approx(T,p)
            rel = abs(e-approx)/e
            scaled = rel*T/math.log(T)
            assert 0<e<p and 0<approx<p and scaled<10, (n,p,e,approx,scaled)
            max_scaled=max(max_scaled,scaled)
            print('n=%4d p=%9g eps=%.12g approx=%.12g scaled_relative_error=%.6g' % (n,p,e,approx,scaled),flush=True)
    print('18 diagnostics passed; maximum scaled relative error',max_scaled)
