#!/usr/bin/env python3
"""Exact integer endpoint signs for nine local interlacing triples.

Nominal saddle ranks are locators only, not a certified total root count.
No floating point or external dependencies. Analytic proof is independent.
"""
def row(n):
    a = [1]
    for m in range(1, n + 1):
        b = [0] * (len(a) + 1)
        for k, v in enumerate(a):
            b[k] += (m*m + (k+1)**2) * v
            b[k+1] += v
        a = b
    return a

def sign_at(a, numerator, denominator):
    x = -numerator*numerator
    w = denominator*denominator
    out = a[-1]
    wp = 1
    for v in reversed(a[:-1]):
        wp *= w
        out = out*x + v*wp
    return (out > 0) - (out < 0)

# n, nominal rank, lower bracket numerators for n+1,n,n+1.
cases = [
    (80, 6, 41663167979, 41676221451, 48746759328),
    (80, 12, 85328113487, 85404981091, 92944158744),
    (80, 22, 168144711620, 168581056564, 177412436765),
    (160, 12, 82959137314, 82969938484, 89998798265),
    (160, 23, 162471420182, 162536027309, 169979889854),
    (160, 43, 326325489670, 326731623950, 335443755098),
    (320, 23, 158543588362, 158552180244, 165547114559),
    (320, 46, 324281069076, 324343782883, 331764385704),
    (320, 85, 642747441508, 643138691852, 651790928297),
]
def main():
    den = 10**10
    rows = {}
    for n, rank, a, b, c in cases:
        for m in (n, n+1):
            if m not in rows:
                rows[m] = row(m)
        assert a+1 < b and b+1 < c
        for m, z in ((n+1,a),(n,b),(n+1,c)):
            assert sign_at(rows[m],z,den)*sign_at(rows[m],z+1,den) == -1
        print("PASS", n, rank, a, b, c)
    print("ALL PASS",len(cases),"local triples")
if __name__ == "__main__":
    main()
