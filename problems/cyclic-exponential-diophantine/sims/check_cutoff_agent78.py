#!/usr/bin/env python3
"""Independent exact rational audit of A7's elementary numerical constants."""
from fractions import Fraction as F


def log_bounds(x, terms=24):
    x = F(x)
    assert x > 0
    k = 0
    while x >= 2:
        x /= 2
        k += 1
    while x < 1:
        x *= 2
        k -= 1

    def twice_atanh(z):
        assert 0 <= z <= F(1, 3)
        lo = 2 * sum((z ** (2*j+1) / (2*j+1) for j in range(terms)), F(0))
        tail = 2*z**(2*terms+1) / ((2*terms+1)*(1-z*z))
        return lo, lo + tail

    l2, u2 = twice_atanh(F(1, 3))
    lo, hi = twice_atanh((x-1)/(x+1))
    return (lo+k*l2, hi+k*u2) if k >= 0 else (lo+k*u2, hi+k*l2)


def lo(x):
    return log_bounds(x)[0]


def hi(x):
    return log_bounds(x)[1]


t = F('12.6')
checks = {
    'log2 range': F(2, 3) < lo(2) <= hi(2) < F('.7'),
    'log3 greater than one': lo(3) > 1,
    'log300000 range': t < lo(300000) <= hi(300000) < 13,
    'log360000 upper': hi(360000) < F('12.8'),
    'coarse a height at t0': hi(3*(t+F('.7'))) < F('.3')*t,
    'coarse derivative': 1/(t+F('.7')) < F('.3'),
    'first Bprime endpoint': hi(2)+F('.38') < F('1.08') < F('.13')*t,
    'Laurent m18': 18 < F('1.43')*t,
    'first coefficient': F('20.3')*F('1.3')*F('1.43')**2 < 54,
    'first e/b': F(54*13**3, 300000) < F('.4'),
    'c squared': F('.6')**2 * 300000 > 2+F(1, 300000),
    'second a height': F('.7') < F('.056')*t,
    'second Bprime': 2*hi(2)+F('.38') < F('1.78') < F('.142')*t,
    'Laurent m14': 14 < F('1.142')*t,
    'second coefficient': F('22.1')*F('1.056')*F('1.142')**2 < 31,
    'second e/b': F(31*13**3, 300000) < F('.23'),
    'log(1-e/b) coefficient': F(2)/F('.77') < F('2.6'),
    'd/t^2 bound': 1/t**2+88 < (88-F('2.6')*31)*t,
    'd/b bound': F(88*13**2, 300000) < F('.05'),
    'lower c height': lo(F('.77')) > -F('.27'),
    'p-adic heights': t-F('.27') > hi(8),
    'Bprime denominator': lo(t-F('.27')) > F('2.5'),
    'log log8 offset': hi(hi(8))+F('.64') < F('1.38'),
    '6log8': 6*hi(8) < F('12.48'),
    'p-adic coefficient': 213/lo(8)**4 < F('11.4'),
    'F logarithmic derivatives': 2/(t+F('.05'))+2/(t-F('1.07')) < 1 and 3/t < 1,
    'F endpoint branch': F('12.8')-F('1.07') < F('12.48'),
    'F endpoint': 2+F('11.4')*F('12.85')**2*F('12.48')**2+31*F('12.8')**3 < 360000,
    'coarse final cap': 2*360000 < 2**20,
    'A7 atanh tail': 2*2**56*9 < 8*41*3**41,
    'A78 atanh tail': 2*2**59*9 < 8*49*3**49,
}
for name, valid in checks.items():
    assert valid, name
print(f'PASS {len(checks)} exact rational cutoff/tail inequalities')
