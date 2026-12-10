#!/usr/bin/env python3
"""Independent exact finite diagnostics for the cut-flux and high-hole bounds.
The unbounded comparison theorem uses the analytic proof, not enumeration.
"""
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random

rng = Random(4604208)

def park(occ, p):
    x = p
    while x in occ:
        x += 1
    return x

def flux(cars, x):
    return sum(p <= x < y for p, y in cars)

def runs(occ):
    for a in sorted(occ):
        if a-1 not in occ:
            b = a
            while b+1 in occ:
                b += 1
            yield a,b

def aux(old, new):
    occ = {y for _, y in old}
    res = old[:]
    for p in new:
        y = park(occ,p)
        res.append((p,y))
        occ.add(y)
    return res

def test_flux(old, new, n, rho):
    a = aux(old,new)
    M = max([n] + [y for _, y in a])
    J = max(flux(old,x) for x in range(M+1))
    F0 = max([F(0)] + [sum(l<=p<=r for p,_ in a)-rho*(r-l+1)
                  for l in range(1,n+1) for r in range(l,n+1)])
    assert max(flux(a,x) for x in range(M+1)) <= J+F0
    for l,r in runs({y for _,y in a}):
        assert flux(a,l-1) == flux(old,l-1)
        assert (1-rho)*(r-l+1) <= J+F0
        for x in range(l,r+1):
            assert flux(a,x)+x-l+1 == flux(a,l-1)+sum(l<=p<=x for p,_ in a)
    # The actual process may remove old/new occupants between common arrivals.
    # Each current actual outcome is no larger than the corresponding aux outcome.
    act = old[:]
    for i,p in enumerate(new):
        y = park({y for _,y in act},p)
        assert y <= a[len(old)+i][1]
        act.append((p,y))
        if act and rng.randrange(3):
            act.pop(rng.randrange(len(act)))
        # Active actual labels inject into the labelled auxiliary cars; compare flux.
        assert all(flux(act,x) <= flux(a,x) for x in range(M+1))

cases = 0
for n in range(2,7):
    for prefs in product(range(1,n+1),repeat=min(n,4)):
        cars = aux([],list(prefs))
        for H in range(n+1):
            c = flux(cars,H)
            deficit = max([0]+[sum(a<=p<=H for p in prefs)-(H-a+1)
                               for a in range(1,H+1)])
            assert c == deficit
        cases += 1
print('classical exact cut-flux cases:', cases)

for i in range(10000):
    n = rng.randrange(2,24)
    pos = rng.sample(range(1,n+1),rng.randrange(n+1))
    old = [(rng.randrange(1,y+1),y) for y in pos]
    new = [rng.randrange(1,n+1) for _ in range(rng.randrange(n+1))]
    test_flux(old,new,n,F(rng.randrange(1,10),10))
print('auxiliary flux and departure domination:', i+1)

cases = 0
for n in range(2,20):
    for q in range(1,n):
        for l in range(1,31):
            probs = [comb(l,k)*q**k*(n-q)**(l-k) for k in range(l+1)]
            cum = []
            for w in probs:
                cum.append(w+(cum[-1] if cum else 0))
            assert all(cum[k]**2 >= cum[k-1]*cum[k+1] for k in range(1,l))
            # Any one-unit balancing transfer increases the CDF product.
            assert all(cum[i]*cum[j] <= cum[i+1]*cum[j-1]
                       for i in range(l) for j in range(i+2,l+1))
            cases += 1
print('binomial log-concavity and balancing:',cases)
for l in range(1,81):
    probs = [comb(l,k) for k in range(l+1)]
    second = sum(w*(2*k-l)**2 for k,w in enumerate(probs))
    fourth = sum(w*(2*k-l)**4 for k,w in enumerate(probs))
    assert second == l*2**l
    assert fourth == (3*l*l-2*l)*2**l
print('centered binomial moments:',l)

for i in range(20000):
    n = rng.randrange(3,25)
    d = rng.randrange(1,n)
    q = n//2
    H = n-q
    queue = rng.sample(range(1,n+1),n-d)
    occ = set(queue)
    k = rng.randrange(1,n-d+2)
    prefs = [rng.randrange(1,n+1) for _ in range(k)]
    r = 0
    hp = 0
    for j,p in enumerate(prefs):
        x = park(occ,p)
        if x>n:
            break
        hp += p>H
        occ.add(x)
        if j<k-1:
            rel = queue[j]
            r += rel>H
            occ.remove(rel)
    else:
        assert hp <= d+r
print('literal high-hole budget cases:',i+1)

for B in range(2,8):
    for L in range(1,5):
        for Q in range(1,12):
            for m in range(1,5*(Q+B*L)+1):
                cyc, rem = divmod(m,Q+B*L)
                u = cyc*B*L+max(0,rem-Q)
                assert u*(Q+B*L) <= m*B*L
print('reset schedule prefix density: PASS')

# Exact rational constants in the analytic upper bound.
assert 63*F(9,20)**2 > F(7,2)**2
assert F(361,240000)/512 > F(1,400000)
assert F(6,1024**2) > F(1,400000)
assert F(1,1024) > F(1,400000)
assert F(2000000,400000)/2 == F(5,2)
# exp(5/2)>5 from the first three Taylor terms.
assert 1+F(5,2)+F(5,2)**2/2 > 5
print('all rational constants: PASS')
