#!/usr/bin/env python3
"""Exact scalar margins in the uniform polynomial growing-gap proof.

Each Laurent polynomial in N is multiplied by a positive monomial and
substituted at N=3+U. A positive constant and nonnegative other coefficients
certify strict positivity for every integer (indeed real) N>=3.
"""
from fractions import Fraction as F
from math import comb, factorial

count = 0

def positive(name, terms):
    global count
    p = {}
    for coeff, n_exp, t_exp in terms:
        k = n_exp + t_exp
        p[k] = p.get(k, F(0)) + F(coeff)*F(1000)**t_exp
    shift = max(0, -min(p))
    out = [F(0)]*(max(p)+shift+1)
    for k,c in p.items():
        n = k+shift
        for j in range(n+1):
            out[j] += c*comb(n,j)*3**(n-j)
    assert out[0]>0 and all(c>=0 for c in out), (name,out)
    count += 1
    print('PASS', name)

# T=1000*N, delta=T^-2, eta0=T^-8, alpha<=T^-12/1000.
# We may use alpha<=T^-12 and sqrt(alpha)<=T^-6 except in the bulk tail.
# N^(3/2), N^(7/2) are replaced by N^2 and N^4 in the checks.
positive('coefficient error < 1/2', [(F(1,2),0,0),(-4,5,-12)])
positive('small product expansion', [(F(1,100),0,0),(-2,2,-12)])
positive('near-unit exponential bound', [(F(1,100),0,0),(-2,1,-2)])
positive('phase lattice determinant < 1', [(1,0,0),(-10,2,-2),(-50,4,-6)])
positive('near-unit angular residual <= delta', [(1,0,-2),(-100,2,-6)])
positive('near-unit localization in Taylor disk', [(F(1,100),-2,0),(-22,0,-2)])
assert F(1,100)*F(2,3)==F(2,300)
count += 1
print('PASS exact unit Taylor remainder')
positive('no limiting root at 1', [(F(1,4),2,0),(-8,5,-12)])
positive('bootstrap displacement <= T^-4', [(1,0,-4),(-12,2,-6)])
positive('unit cancellation remainder', [(F(1,12),2,0),(-2,6,-4),(-12,7,-12)])
positive('distance from w=1', [(4,-1,0),(-1,0,-4),(-F(1,2),0,-2)])
positive('exterior epsilon/L < 1/2', [(F(1,2),0,0),(-8,4,-12)])
positive('exterior E/M < 1', [(1,0,0),(-32,4,-12)])
positive('exterior quadratic error', [(1,0,0),(-1024,4,-12)])
positive('exterior G upper margin', [(F(1,1000),0,-6),(-300,6,-12)])
positive('small-u angular residual', [(F(1,400),0,-4),(-2,0,-8)])
positive('large-u angular residual', [(F(1,200),0,0),(-160,2,-4)])
positive('rho <= 9/8', [(F(1,8),0,0),(-2,0,-6)])
D=2**26
positive('interior variation < delta/2', [(F(1,2),0,-2),(-12,1,-6),(-1296*D,3,-6)])
positive('complementary product error small', [(F(1,100),0,0),(-4,0,-6)])
positive('complementary bulk tail < 1/1000', [(F(1,1000),0,0),(-F(2**22,1000),0,-2)])
positive('complementary head term < 1/1000', [(F(1,1000),0,0),(-2**36,0,-14)])
# Exponential far tail: 1000*17*256*N*T^4 < 2^(63+5N) < 2^(125N).
assert 1000*17*256 < 2**23 and 1000 < 2**10 and 63+5*3 < 125*3
count += 1
print('PASS complementary far tail exponent')
# Exact scalar angular, moment and Taylor bounds.
sin2low=F(2)-F(8,6)+F(32,120)-F(128,5040)
assert F(13,8)*F(5,6)>1 and F(65,24)*sin2low>2
assert F(13,8)>F(11,7)
assert F(22,7)**2 < 12
assert F(65,24) > F(22,7)**2/4
assert ((F(65,24)**2-1)/2)**2 > F(1001,100)
assert 21*factorial(8)*4**8 < 2**36
assert F(11,4)**8 < 3300
assert 8*5**3 < 1024 and 8*48**3 < 2**20
assert 3300*9*1024+17*2**20 < D
assert 49*1200**2 > F(100,3)*1201**2
assert 96*(24*4**5+4)<2**22
assert F(3,1000)<F(1,81)
count += 12
print('PASS exact angular, moment, Taylor and tail constants')
print('PASS total scalar checks',count)
