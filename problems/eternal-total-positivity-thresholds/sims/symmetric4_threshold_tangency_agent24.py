#!/usr/bin/env python3
"""High precision diagnostic only; the compact-family proof is analytic."""
import mpmath as mp
mp.mp.dps = 90
q = mp.mpf(4)/5
a = (1-q)/2
b0 = (3*q-2)**2/24
t0 = 3*q/2
x = [1,2,3,4]
for eps in map(mp.mpf, ['0.001','0.0001','0.00001']):
    def det(b,t):
        return mp.det(mp.matrix([[(1+eps*i*j+a*(eps*i*j)**2+b*(eps*i*j)**3)**t for j in x] for i in x]))/eps**6
    b,t = mp.findroot(lambda b,t:(det(b,t),mp.diff(lambda z:det(b,z),t)),(b0,t0))
    print('eps',eps,'b',mp.nstr(b,18),'t',mp.nstr(t,18),'norm curvature',mp.nstr(mp.diff(lambda z:det(b,z),t,2),12))
