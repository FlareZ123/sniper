"""Finite diagnostics only; the manuscript gives the all-n proof."""
from math import comb, factorial
from fractions import Fraction

def v3(x):
    if not x:
        return float('inf')
    x = Fraction(x)
    def v(z):
        r = 0
        while z % 3 == 0:
            z //= 3
            r += 1
        return r
    return v(x.numerator) - v(x.denominator)

def s3(x):
    s = 0
    while x:
        x, r = divmod(x, 3)
        s += r
    return s

values = 0
terms = 0
coeffs = 0
for n in range(501):
    m, e = divmod(n, 2)
    gammas = [factorial(n+k)//(factorial(n-2*k)*factorial(k)**3) for k in range(m+1)]
    if n <= 80:
        for r in range(n+1):
            assert sum(gammas[k]*comb(n-2*k,r-k) for k in range(min(r,n-r)+1)) == comb(n,r)**3
            coeffs += 1
    for t in (2, 5, 8, 26, -4, Fraction(1,2), Fraction(-5,2)):
        if t == -1: continue
        h = v3(1+t)
        assert h >= 1
        t = Fraction(t)
        u, d = t.numerator, t.denominator
        direct = sum(comb(n,k)**3*u**k*d**(n-k) for k in range(n+1))
        target = s3(m)+e*h
        assert v3(direct) == target, (n,t)
        unit = (1+t)/3**h
        assert (direct // 3**target) % 3 == pow(d,n,3)*pow(unit.numerator*pow(unit.denominator,-1,3),e,3) % 3, (n,t)
        values += 1
    top = v3(gammas[-1])
    for j in range(1,m+1):
        assert v3(gammas[m-j])+2*j >= top+1, (n,j)
        terms += 1
print(f'PASS: {values} direct valuations and leading units; {terms} strict term comparisons; {coeffs} polynomial coefficients.')
