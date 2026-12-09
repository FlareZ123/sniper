#!/usr/bin/env python3
"""Exact rational certificate for the five-state graph fort bound."""
from fractions import Fraction as Q
from itertools import product

R = 5
A, lam, r = Q(19288, 10000), Q(673, 625), Q(3951, 4000)
a0, a1, c0, c1 = map(lambda z: Q(z, 10000), (19772, 19528, 10363, 10125))
q = 1 + 1 / lam
assert q <= A
assert all(x >= 1 for x in (A, a0, a1, c0, c1))
assert a1 <= r*a0 and A <= r*a1 and c1 <= r*c0 and 1 <= r*c1
assert c0+r**R <= a0 and c1+r**R <= a1 and 1+r**(R+1) <= A

def row_sum(d, light, s):
    if s == 1:
        return q**d - 1 + d*(lam**(R-1)-1/lam)
    return (q**d - light/lam
            + light*(light-1)//2*(lam**(2*R-2)-lam**-2)
            + light*(d-light)*(lam**(R-2)-lam**-2))

bounds = [(0, 'all', c0), (0, 'diag', a0/A), (1, 'all', c1), (1, 'diag', a1/A)]
checks = 0
for s, typ, b in bounds:
    for d in range(0 if typ=='all' else 1, 20):
        a = d if typ=='all' else d-1
        assert row_sum(d,a,s) <= A**d*b**R, (s,typ,d)
        checks += 1
assert lam**(2*R-2) < 2 and lam**(R-1) < 2 and lam**(R-2) < 2
assert Q(21,20)**2 < A
assert 1+Q(400)/A**20 <= min(b**R for _,_,b in bounds)
replay=0
for d in range(1,10):
    for light in (d,d-1):
        weights=(1,)*light+(2,)*(d-light)
        for s in (0,1):
            z=Q(0)
            for x in product((0,1),repeat=d):
                total=s+sum(w*t for w,t in zip(weights,x))
                if total==1: continue
                witnesses=sum(t and total-w==1 for w,t in zip(weights,x))
                z+=lam**(R*witnesses-sum(x))
            assert z==row_sum(d,light,s), (d,light,s,z,row_sum(d,light,s))
            replay+=1
assert a0 == Q(4943,2500) and a0*a0>2 and a0*(a0-1)>1
print(f'PASS: exact branches, {checks} finite row bounds, analytic tail, {replay} direct row enumerations; base {a0} = {float(a0)}')
