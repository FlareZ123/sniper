#!/usr/bin/env python3
"""High-precision diagnostic only: double roots of local fractional kernels."""
import mpmath as mp
mp.mp.dps = 70
L = 2 * mp.pi
J = mp.quad(lambda x: (1 - mp.cos(x)) / x, [0, L])
K = mp.quad(lambda x: mp.log(L / x) * (1 - mp.cos(x)) / x, [0, L])
S = mp.si(L)
C0 = L * L / (2 * J)
X0 = -L - C0 * S
C1 = (L**4 / 8 - C0**2 * K - X0**2 / 2) / J

def H(p, n, c, u):
    p = mp.mpf(p)
    a = c / p
    t = mp.mpf(1)
    h = mp.mpf(0)
    du = mp.mpf(0)
    for j in range(1, 2000):
        k = 2*j
        t *= -((p+k-2)*(p+k-1))/((k-1-a)*(k-a)) * (u/p)**2
        v = -t * (mp.zeta(2*n+k) if n is not None else 1)
        h += v
        du += k*v/u
        if j > 25 and abs(v) < mp.mpf('1e-75'):
            return h,du
    raise RuntimeError('series did not converge')

def root(p,n=None):
    c,u = mp.findroot(lambda c,u: H(p,n,c,u),
                      (C0+C1/p, L+X0/p), tol=mp.mpf('1e-65'))
    return c,u

if __name__ == '__main__':
    print('C0',mp.nstr(C0,22),'C1',mp.nstr(C1,22),'X0',mp.nstr(X0,22),'2/J',mp.nstr(2/J,22))
    print('single-kernel: p, c, p(c-C0), p(u-L), p^2(c-C0-C1/p)')
    for p in (31,101,501,2001,10001):
        c,u=root(p)
        print(p,*(mp.nstr(x,16) for x in (c,p*(c-C0),p*(u-L),p*p*(c-C0-C1/p))))
    print('full kernel p=4n+1: n, p, 4^n(delta_full-delta_single), p*4^(-n)')
    for n in (5,8,12,16,24,32):
        p=4*n+1
        c,u=root(p,n); cs,us=root(p)
        print(n,p,mp.nstr((c-cs)/p*4**n,20),mp.nstr(mp.mpf(p)/4**n,10))
