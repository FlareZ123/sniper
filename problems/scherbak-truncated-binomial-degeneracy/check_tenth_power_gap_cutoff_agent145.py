#!/usr/bin/env python3
"""Uniform rational margins for the sharpened tenth-power cutoff."""
from fractions import Fraction as F
from math import comb
count=0

def positive(name, terms):
    global count
    p={}
    for coeff,n,t in terms:
        p[n+t]=p.get(n+t,F(0))+F(coeff)*F(1000)**t
    shift=max(0,-min(p));out=[F(0)]*(max(p)+shift+1)
    for k,c in p.items():
        for j in range(k+shift+1):
            out[j]+=c*comb(k+shift,j)*3**(k+shift-j)
    assert out[0]>0 and all(c>=0 for c in out),(name,out)
    count+=1
    print('PASS',name)

# T=1000N, delta=T^-2, alpha<=10^-9 T^-10.
# For most estimates use alpha<=T^-10 and sqrt(alpha)<=T^-5.
positive('product error',[(F(1,100),0,0),(-2,2,-10)])
positive('phase lattice',[(1,0,0),(-10,2,-2),(-50,4,-5)])
positive('phase localization',[(1,0,-2),(-100,2,-5)])
positive('exclude unity 1',[(F(1,4),2,0),(-8,5,-10)])
positive('unity linear Taylor remainder',[(1,0,0),(-576,3,-5)])
positive('unity quadratic and second-order parameter remainder',[(F(1,24),2,0),(-144,10,-10),(-12,7,-10)])
positive('unity distance from one',[(4,-1,0),(-2,0,-5),(-F(1,2),0,-2)])
positive('exterior epsilon',[(F(1,2),0,0),(-8,4,-10)])
positive('exterior E/M',[(1,0,0),(-32,4,-10)])
positive('exterior quadratic error',[(1,0,0),(-1024,4,-10)])
positive('small-u absorb E squared',[(1,0,0),(-2048,4,-8)])
positive('small-u cubic lower margin',[(1,0,0),(-772,4,-6)])
positive('small-u large-X lower margin',[(1,0,0),(-38600,4,-8)])
positive('large-u upper margin',[(F(1,200),0,0),(-300,6,-10)])
positive('rho <= 9/8',[(F(1,8),0,0),(-2,0,-5)])
positive('weighted variation with strong prefactor',[(F(1,2),0,-2),(-F(12,10000),1,-5),(-F(1296*2**26,10000),3,-5)])
positive('bulk product expansion',[(F(1,100),0,0),(-4,0,-4)])
positive('complementary head term',[(F(1,1000),0,0),(-F(2**36,10**54),0,-1)])
assert F(2**22,10**9)<F(1,200)
assert F(1,200)+F(2,1000)<F(1,81)
assert F(4)+F(4,3)+F(6)<12
assert F(3,4)+F(1,3)<2
assert F(1,10**9)<F(1,10**8)
count+=5
print('PASS exact final constants')
print('PASS total tenth-power scalar checks',count)
