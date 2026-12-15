#!/usr/bin/env python3
"""Finite regressions for minority-weighted mixed resonance (A31).
Not a formalization of the measure, compactness or Poisson arguments.
"""
from fractions import Fraction as F
from itertools import product
from math import cos, exp, pi
from cmath import exp as cexp
import random

rng = random.Random(3106610)
def circular(x):
    return abs((x + pi) % (2*pi) - pi)

def mean(xs):
    return sum(xs) / len(xs)

# Integrated minority quadratic tail and projective interior-distance bound.
n_tail = n_threshold = 0
for n in range(2, 11):
    for _ in range(180):
        h = [F(rng.randrange(-4, 5), 4) for _ in range(n)]
        if sum(h) < 0:
            h = [-x for x in h]
        v = 1 - mean(h)
        pair = mean([abs(a-b) for a,b in product(h, repeat=2)])
        assert 0 <= v <= 1 and pair <= 2*v and pair*pair <= 4*v*v
        n_tail += 1
        for k in range(1,n):
            row = [-1]*k+[1]*(n-k)
            d = min(mean([abs(x-c*y) for x,y in zip(h,row)]) for c in (-1,1))
            assert v >= 2*min(F(k,n),F(n-k,n))-d
            assert d == 1-abs(mean([x*y for x,y in zip(h,row)]))
            n_threshold += 1

# Test rank-one signs against the four-option gap bound.
signs = list(product((-1,1), repeat=2))
def mixed(h):
    return circular(h[0]+h[3]-h[1]-h[2])
def q_from_gap(d):
    return (1-(1-cos(d/2))/8)**0.5
def max_rankone(h):
    return max(abs(sum(cexp(1j*h[2*a+b])*u[a]*v[b]
                       for a,b in product(range(2),repeat=2))/4)
               for u,v in product(signs,repeat=2))
n_rank = 0
for _ in range(2000):
    h = [rng.uniform(-20,20) for _ in range(4)]
    d = mixed(h)
    q = q_from_gap(d)
    assert max_rankone(h) <= q+1e-12
    for u,v in product(signs,repeat=2):
        hh = [h[2*a+b]+(pi if u[a]*v[b] == -1 else 0)
              for a,b in product(range(2),repeat=2)]
        assert abs(mixed(hh)-d) <= 1e-12
        n_rank += 1

# Exact residual expansion and numerical all-hidden bound.
# One target tuple is (measure, sign, list of rank-one rows).
n_interaction = 0
for k in range(2,6):
    for _ in range(140):
        core = [[rng.uniform(-4,4) for _ in range(4)] for i in range(k)]
        targets = []
        for j in range(rng.randrange(1,8)):
            touched = sorted(rng.sample(range(k),rng.randrange(k+1)))
            rows = {i:(rng.choice(signs),rng.choice(signs)) for i in touched}
            targets.append((F(rng.randrange(1,8),50),rng.choice((-1,1)),rows))
        high = [(F(rng.randrange(1,8),50),rng.choice((-1,1)),
                 {i:(rng.choice(signs),rng.choice(signs)) for i in range(k)})
                for _ in range(rng.randrange(0,4))]
        J = sum(w*len(rows) for w,f,rows in targets if len(rows)>=2)
        variation = sum(w*(1+len(rows)+len(rows)-1)
                        for w,f,rows in targets if len(rows)>=2)
        assert variation == 2*J
        high_variation = sum(w for w,f,rows in high)
        loc = [h[:] for h in core]
        const = sum(w*f for w,f,rows in targets)
        def z(row, x):
            u,v = row
            return u[x//2]*v[x%2]
        for w,f,rows in targets:
            for i,row in rows.items():
                for x in range(4):
                    loc[i][x] += float(w*f*(z(row,x)-1))
        char = 0j
        for X in product(range(4),repeat=k):
            direct = sum(core[i][X[i]] for i in range(k))
            psi = F(0)
            for w,f,rows in targets:
                zs = [z(row,X[i]) for i,row in rows.items()]
                prodz=1
                for zz in zs: prodz *= zz
                direct += float(w*f*prodz)
                if len(rows)>=2:
                    psi += w*f*(prodz-sum(zs)+len(zs)-1)
            for w,f,rows in high:
                prodz=1
                for i,row in rows.items(): prodz *= z(row,X[i])
                direct += float(w*f*prodz)
                psi += w*f*prodz
            assert abs(direct-(float(const)+sum(loc[i][X[i]] for i in range(k))+float(psi)))<1e-10
            char += cexp(1j*direct)
        qprod=1
        for h in loc: qprod *= max_rankone(h)
        assert abs(char)/(4**k) <= qprod*exp(float(variation+high_variation))+1e-10
        n_interaction += 1

# Exact Bernoulli touch factorial moment and variance-integrand arithmetic.
n_touch = 0
for k in range(1,9):
    for _ in range(70):
        ps=[F(rng.randrange(8),7) for _ in range(k)]
        t=sum(ps)
        ek2=F(0); ej=F(0); ef=F(0)
        for bits in product((0,1),repeat=k):
            p=F(1)
            for b,u in zip(bits,ps): p *= u if b else 1-u
            n=sum(bits)
            ek2 += p*n*n
            ej += p*n*(n>=2)
            ef += p*n*(n-1)
        assert ej<=ef<=t*t and ek2<=t+t*t
        for n in range(k+1):
            assert abs((n+1)*(n+1>=2)-n*(n>=2))<=2
        n_touch+=1

# Discrete dyadic cutoff selection from the first moment only.
# Each y of weight w contributes sum_{j:2**j<w} 2**j < 2w.
# Thus among n cutoffs one has B*mu{w>B} <= 2*first_moment/n.
n_cutoff = 0
for _ in range(1200):
    rows = [(F(rng.randrange(1,13),7),F(rng.randrange(0,20000),10))
            for _ in range(rng.randrange(1,30))]
    M = sum(mu*w for mu,w in rows)
    cuts = [F(2)**j for j in range(1,14)]
    tails = [B*sum(mu for mu,w in rows if w>B) for B in cuts]
    assert sum(tails)<=2*M
    assert min(tails)<=2*M/len(cuts)
    B = cuts[tails.index(min(tails))]
    assert sum(mu*w*w for mu,w in rows if w<=B)<=B*M
    n_cutoff += 1
print(f"PASS cutoff={n_cutoff} tail={n_tail} threshold={n_threshold} rank-one={n_rank} interaction={n_interaction} touch={n_touch}")

