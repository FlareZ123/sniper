#!/usr/bin/env python3
"""Exact checks of arbitrary-depth Franel lifting, with modular row recurrence.

No enormous integer binomial coefficients are constructed. The row identity
u_q(k)=u_q(k-1)*(1-p^q/k) is evaluated only after cancelling the p-power of k.
For short rows, cross-check with direct integer binomial coefficients.
"""
from math import comb


def vp(n, p):
    assert n != 0
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def row(p, q, modulus):
    n = p**q
    u = 1
    yield u
    for k in range(1, n):
        d = p**vp(k, p)
        u = u*(1-(n//d)*pow(k//d, -1, modulus)) % modulus
        yield u


def normalized(p, q, h, precision):
    m = vp(h, p)
    divisor = p**(q+m)
    modulus = divisor*p**precision
    s = sum(pow(u, h+1, modulus) for u in row(p, q, modulus)) % modulus
    assert s % divisor == 0
    return (-(s//divisor)*pow(h//p**m, -1, p**precision)) % p**precision


def exact_checks():
    count = 0
    weighted = 0
    limits = 0
    for p in (3, 5, 7, 11, 13, 17, 19, 23, 29):
        qmax = 1
        while p**(qmax+1) <= 30000:
            qmax += 1
        # All t=v_p(R) classes including t>0, not just the MO exponents.
        hs = set(range(1, 13)) | {p**m for m in range(1, 5)} | {p**t-1 for t in range(1, 5)} | {2*p**t-1 for t in range(1, 4)}
        for h in sorted(hs):
            R = h+1
            t = vp(R, p)
            precision = qmax+t+4
            ns = [normalized(p, q, h, precision) for q in range(1, qmax+1)]
            assert all(a % p == 1 for a in ns)
            for q in range(2, qmax+1):
                a,b = ns[q-1],ns[q-2]
                delta = (a-b) % p**precision
                assert delta != 0 and vp(delta,p) == q+t-1, (p,q,h,a,b)
                modulus = p**(q+t)
                factor = 1-R*p**(q-1)
                if p >= 5:
                    modulus *= p
                    factor = 1-R*p**(q-1)*(1-p)
                    modulus *= p
                    if q == 2:
                        factor -= R*R*p**3
                assert (a-factor*b) % modulus == 0, (p,q,h,a,b)
                count += 1
            for q in range(1, qmax):
                # Approximate limit by the final available level. Compare only
                # to precision already justified by the exact stabilization rate.
                a, b = ns[q-1], ns[-1]
                modulus = p**min(qmax+t,q+t+(3 if p>=5 else 1))
                assert (b-(1-R*p**q)*a) % modulus == 0, (p,q,h,a,b)
                limits += 1
            if p**min(qmax,3) <= 2000:
                q = min(qmax,3)
                modulus = p**(q+vp(h,p)+precision)
                assert list(row(p,q,modulus)) == [((-1)**k*comb(p**q-1,k)) % modulus for k in range(p**q)]
        # Weighted block moment for exact signed rows and representative polynomials.
        for r in range(1, min(qmax,4)+1):
            for h in (1, p-1, p, p*p-1, 2*p):
                m = vp(h,p)
                modulus = p**(m+r+1)
                ds = [(pow(u,h+1,modulus)-u)%modulus for u in row(p,r,modulus)]
                for degree in range(0, p+2):
                    z = sum(d*pow(s,degree,modulus) for s,d in enumerate(ds)) % modulus
                    power = m+r if degree<p-1 else m+r-1
                    assert z % p**power == 0, (p,r,h,degree,z)
                    weighted += 1
    print(f'PASS {count} exact rate/recurrence, {limits} limit approximation, {weighted} weighted moments')


if __name__ == '__main__':
    exact_checks()
