#!/usr/bin/env python3
"""Exact scalar constants for Agent39's harmonic-strip exclusion theorem.
Only standard-library Fraction arithmetic; no sampled inequalities.
The analytic inequalities themselves are proved in the accompanying manuscript.
"""
from fractions import Fraction as Q
from math import factorial


def q(x):
    return Q(str(x))


def exp_bounds(x):
    x = Q(x)
    if x < 0:
        l, h = exp_bounds(-x)
        return 1/h, 1/l
    N = 80
    assert x < N+2
    t = Q(1)
    v = t
    for k in range(1, N+1):
        t *= x/k
        v += t
    rem = t*x/(N+1)/(1-x/(N+2))
    return v, v+rem


def lo(x):
    return exp_bounds(x)[0]


def hi(x):
    return exp_bounds(x)[1]


def atan_bounds(x):
    v = sum(((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(30)), Q(0))
    return v, v+x**61/61


a,b = atan_bounds(Q(1,5)); c,d = atan_bounds(Q(1,239))
assert q('3.14') < 16*a-4*d < 16*b-4*c < Q(22,7)
pi_l, pi_h = q('3.14'), Q(22,7)
assert sum((Q((-1)**k*2**(2*k),factorial(2*k)) for k in range(6)),Q(0)) > -q('.42')
assert sum((Q((-1)**k*2**(2*k+1),factorial(2*k+1)) for k in range(4)),Q(0)) > q('.9')
assert q('2.2361')**2 > 5
assert (5-q('2.2361'))/8 > q('.5877')**2

smax = q('.0002'); bmin=q('4.496'); bmax=q('4.5'); xmax=q('.9')
assert hi(smax) < q('1.00021')
assert hi(bmax) < q('90.1')
assert hi(bmax+smax) < q('90.2')
assert hi(xmax) < q('2.46')
assert hi(xmax+smax) < q('2.47')
assert (2*pi_h)**2 < 40

# Blaschke potential lower bound, including discretization of the grid.
assert 1-(pi_h/(2*11250))**2/2 > q('.99999')
assert hi(-pi_l*(2*pi_l-2)/bmax) < q('.051')
assert 4*bmin/pi_h*q('.5877')*q('.99999')/(1+q('.051')**2) > q('3.35')
assert 2*pi_h**2/bmin < q('4.395')
assert 2*pi_l/bmax > q('1.39')
assert q('3.35')*lo(-q('4.395')) > q('.041')

# First-order periodic harmonic majorant.
assert q('1.00021')*(q('.8')+q('.2')*q('90.1')+q('.42')*q('2.46')) < 21

# First-order nonperiodic harmonic majorant: sinh ratios, second moments,
# and Cauchy-Schwarz for |v sin v| on the right boundary.
def sinh_lo(x):
    return (lo(x)-hi(-x))/2


def sinh_hi(x):
    return (hi(x)-lo(-x))/2


assert sinh_hi(xmax)/sinh_lo(bmin) < q('.023')
assert sinh_hi(2*xmax)/sinh_lo(2*bmin) < q('.001')
assert (bmax*bmax-(bmax/5)**2)/3 == q('6.48')
assert (bmax*bmax-(4*bmax/5)**2)/3 == q('2.43')
assert q('.967')**2 > q('.2')*(40+q('6.48'))*(q('.2')+q('.001'))/2
assert q('6.52')**2 > 40+q('2.43')
assert q('1.00021')*(bmax*q('90.1')*(q('.2')+q('.42')*q('.023')) + q('90.1')*q('.967') + q('.8')*q('6.52')) < 180

# Uniform maximum of (21+159t) exp(-1.39t), t in [0,1].
assert 159/q('1.39') < 115
assert -1+q('1.39')*21/159 < -q('.816')
assert 115*hi(-q('.816')) < 51

# Higher periodic orders: H_r + H_{r-l} <= .21 exp(rb).
assert q('.2')+q('.8')*hi(-2*bmin)+hi(-q('1.6')*bmin) < q('.201')
assert q('.8')*hi(-2*bmin)+q('.2')*hi(-bmin)+hi(xmax-2*bmin) < q('.003')
assert q('.201')+q('.003') < q('.21')

# Higher nonperiodic orders and geometric tails.
assert q('6.82')**2 > 40+q('6.48')
assert q('.2')*(2*bmax+q('6.82')) + q('.8')*q('6.52')*hi(-2*bmin) < q('3.17')
assert q('90.2')/1600 < q('.057')
assert q('.21')*q('.057')**2/(2*(1-q('.057'))) < q('.00037')
assert q('3.17')*q('.057')**2/(2*(1-q('.057'))) < q('.0055')
assert q('.00037')+q('.0055') < q('.006')
assert q('.041')-Q(51,1600)-q('.006') > q('.003')

# Forbidden complex-index gain.  The bounds on all higher orders are
# scaled by a exp(x) eta, where eta=2/A and u=a A exp(x+s).
assert q('2.47')/1600 < q('.002')
assert (2*pi_l-2)*q('.45')-q('1.00021') > q('.925')
assert (2-q('.002'))/(1-q('.002'))**2 < 3
# The geometric derivative bound is increasing on [0,.002].
assert 2/(1-q('.002'))**2 < 3
assert 1/(1-q('.002')) < 2
assert 3*xmax+4*pi_h < 16
assert q('.925')-22*q('.002')*q('1.00021') > q('.5')

# Small-prefactor regime and both final contradictions.
assert q('90.2')/(1-q('90.2')*q('.01')*smax) < q('90.3')
assert 40+xmax*(bmax-xmax) < 49
assert 28*q('90.3')*q('.01')*smax < q('.011')/2
assert 217*64*q('90.3') < 1300000
assert lo(6) > 400
assert lo(15) > 2600000
assert 4-q('.0011')/smax < 0
assert 13-q('.0146')/smax < 0
print('PASS: all exact scalar constants; d=1,2 and all A>=1, s(1+log A)<=1/5000.')
