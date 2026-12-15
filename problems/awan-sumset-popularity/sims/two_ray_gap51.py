#!/usr/bin/env python3
"""Exact diagnostics for the mixed-sign gap theorem. Finite tests only."""
from collections import Counter
from fractions import Fraction
from itertools import product, combinations
from math import gcd
import random


def rows(s, t, x1, x2, x3, y1, y2, u):
    return ((s-x2, -s+x1+x3, -x1, x2, -x3),
            (-y1, -y2, t, -u, -t+y1+y2+u))


def minors(d, e):
    return tuple(d[i]*e[j]-d[j]*e[i] for i, j in combinations(range(5), 2))


def bad(d, e, p):
    return all(v % p == 0 for v in minors(d, e))


def weight(d):
    return sum(max(v, 0) for v in d)


def params(g):
    I = range((g+49)//50, g//40+1)
    J = range((g+99)//100, g//80+1)
    K = range((g+99)//100, g//50+1)
    return product(I, J, I, K, K)


def target(v):
    x1, x2, x3, y1, y2 = v
    Z, Y = x1+x3-x2, y1+y2
    return Fraction(x2*Y+Z*y1, Y), Fraction(x1*Y, Z)


def passes(v, K):
    x1, x2, x3, y1, y2 = v
    return max(gcd(x1+x3-x2, y1+y2), gcd(y1,y2), gcd(x1,x3-x2)) <= K


def residue(f, p):
    return f.numerator*pow(f.denominator, -1, p) % p


# Uniform residue count, independently checking all ten literal minors.
small = 0
for p in (2, 3, 5):
    for s, t in product(range(p), repeat=2):
        n = sum(bad(*rows(s,t,*v),p) for v in product(range(p), repeat=6))
        want = (p-1)*p*p + (t == 0)*(p*p-(s == 0))*p + (s == 0)*p**3
        assert n == want and n <= 3*p**3, (p,s,t,n,want)
        small += p**6
print('literal modular matrices:',small)

# Large-prime rational profile injectivity and bounded multiplicity.
# 2^61-1 is prime and exceeds 4*g^3 for every tested g.
p = 2**61-1
profiles = 0
for g in (400, 800, 1200, 1600):
    assert p > 4*g**3
    cc = {k:Counter() for k in (1,2,4,8)}
    mod_to_q = {}
    for v in params(g):
        x1,x2,x3,y1,y2 = v
        Z,Y = x1+x3-x2,y1+y2
        assert 0<Z<g and 0<Y<g and sum(v)<g
        S,T = target(v)
        s,t = residue(S,p),residue(T,p)
        u = x2*Y*pow(Z,-1,p)%p
        d,e = rows(s,t,*v,u)
        assert bad(d,e,p) and not bad(*rows(s,t,*v,u+1),p)
        key = s,t
        assert mod_to_q.setdefault(key,(S,T)) == (S,T)
        for k,c in cc.items():
            if passes(v,k): c[(S,T)] += 1
        # All-weight geometry at a common admissible height.
        s,t = 2*g, 3*g
        h = s+t-g
        d,e = rows(s,t,*v,t//3)
        assert sum(d)==sum(e)==0 and weight(d)==s and weight(e)==t
        assert weight(tuple(a+b for a,b in zip(d,e)))>h
        assert weight(tuple(a-b for a,b in zip(d,e)))>h
        assert 2*abs(minors(d,e)[1]) >= s*t
        profiles += 1
    for k,c in cc.items():
        # For given a,b,d at most 1+length(y interval)/b <= 1+2*K;
        # a,b,d each have at most K choices.
        assert max(c.values(),default=0)<=k**3*(1+2*k)
    print('g',g,'profiles',len(mod_to_q),'max multiplicities',[(k,max(c.values(),default=0)) for k,c in cc.items()])

# General CRT rank-one prescriptions, including all sign and zero patterns.
rng=random.Random(6611)
crt=0
for _ in range(30000):
    g=rng.randrange(3,100)
    c=[rng.randint(-g,g) for _ in range(3)]
    b=[rng.randint(-g,g) for _ in range(2)]
    if sum(map(abs,c+b))>2*g-2: continue
    C,B=sum(c),sum(b)
    if not C or not B: continue
    p=1009
    assert p>2*g
    cp=sum(max(z,0) for z in c); cm=sum(max(-z,0) for z in c)
    bp=sum(max(z,0) for z in b); bm=sum(max(-z,0) for z in b)
    lam=-C*pow(B,-1,p)%p
    inv=pow(lam,-1,p)
    s=(cp+lam*b[0])%p; t=(bp+c[0]*inv)%p; u=-c[1]*inv%p
    d=(s-cp,-s+cm,*c); e=(*b,t-bp,-u,-t+bm+u)
    assert sum(d)==sum(e)==0 and bad(d,e,p)
    crt+=1
print('short-profile checks:',profiles,'CRT patterns:',crt,'PASS')
