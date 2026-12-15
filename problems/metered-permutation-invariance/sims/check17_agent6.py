#!/usr/bin/env python3
"""Check the n=17 finite and permanent count certificate using exact rationals.

Usage: python3 check17_agent6.py lower-pool60.log upper-pool55.log
"""
from fractions import Fraction as F
import re
import sys


def trace(path, t, sign):
    p = None
    h = last = 0
    scale = cycle_scale = 1
    dots, cycles = {}, {}
    for line in open(path):
        x = dict(re.findall(r'(\w+)=([^\s]+)', line))
        if line.startswith('PARAM '):
            assert p is None
            p = {k:int(v) for k,v in x.items()}
            assert (p['n'], p['t'], p['sign'], p['cap']) == (17,t,sign,715718656)
        elif line.startswith('dot '):
            m, v, d = int(x['m']), int(x['value']), int(x['denom'])
            assert t+h <= m < t+h+4 and m not in dots
            assert v>0 and d==p['cap'] and int(x['scale'])==scale
            dots[m] = F(v*scale,d)
        elif line.startswith('h='):
            b,div,nh=int(x['b']),int(x['div']),int(x['h'])
            assert 1<=b<=4 and nh==h+b and div>0
            assert 0<int(x['min'])<=int(x['max'])<=p['cap']
            h=nh; scale*=div; cycle_scale*=div
        elif line.startswith('cycle '):
            assert int(x['h'])==h and h-last==t and int(x['divprod'])==cycle_scale
            cycles[h]=F(x['ratio'])*cycle_scale
            assert cycles[h]>0
            cycle_scale=1; last=h
    assert p is not None
    return dots,cycles


def verify(lo,hi):
    l,lc=trace(lo,10,1)
    u,uc=trace(hi,11,-1)
    lam,C=F(77,5),F(5,2)
    assert lc[60]==F(267739721774000,353)>lam**10
    assert uc[55]<lam**11
    assert all(l[m]>u[m] for m in range(24,60))
    assert all(l[m]>C*lam**m for m in range(60,70))
    assert all(u[m]<C*lam**m for m in range(55,66))
    ratio,m=min((l[m]/u[m],m) for m in range(24,60))
    print('FINITE_PASS 36 m=24..59 weakest_m=',m,'ratio=',ratio,sep='')
    print('PERMANENT_PASS lower_cycle=',lc[60],' upper_cycle=',uc[55],sep='')
    print('LOWER_NORMALIZED_MIN',min(l[m]/lam**m for m in range(60,70)))
    print('UPPER_NORMALIZED_MAX',max(u[m]/lam**m for m in range(55,66)))
    print('ALL_LENGTH_PASS (using the reviewed short-containment result for m<=23)')
    return l,u,lc[60],uc[55]

if __name__=='__main__':
    verify(*sys.argv[1:])
