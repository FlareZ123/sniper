#!/usr/bin/env python3
"""Exact diagnostics for short, near-mean divisor-gap rounding.

The general criterion is q/v <= 2**(-J), with q an unreduced numerator
relative to P. The asymptotic manuscript proves this criterion for its
low-residual instances; here we test the integer construction directly.
"""
from collections import Counter
from fractions import Fraction
from math import gcd, prod
import random


def prime_powers(B):
    out = []
    for p in range(2, B+1):
        if any(p % d == 0 for d in range(2, int(p**.5)+1)):
            continue
        y = p
        while y*p <= B:
            y *= p
        out.append((p, y))
    return out


def reserve(B, J=None):
    H = (B-1).bit_length()
    J = J or 3*H+3
    assert J >= 3*H+3
    S = J*(J+1)//2
    v0 = 1 << S
    P0 = (1 << (S+H))*prod((1 << i)+1 for i in range(1,J+1))*prod((1 << i)-1 for i in range(J,S+1))
    pp = prime_powers(B)
    for p,y in pp:
        if P0 % p == 0:
            while P0 % y:
                P0 *= p
    M, c = 1, 0
    steps = []
    for p,ymax in pp:
        if P0 % p == 0:
            continue
        y = p
        while y <= ymax:
            h = (y-1).bit_length()-1
            n,d = 1 << h, 1
            for i in range(1,J+1):
                if n*((1 << i)+1) < y*d*(1 << i):
                    n *= (1 << i)+1
                    d *= 1 << i
            x,rem = divmod(v0*n,d)
            assert rem == 0 and P0 % x == 0 and x % p
            assert 0 < y*v0-x and (y*v0-x)*((1 << J)+1) <= y*v0
            X = (M*p//y)*x
            g = p*M*v0-X
            assert (p*M*P0) % X == 0 and gcd(g,p) == 1
            steps.append((p,g,c))
            c = p*c+(p-1)*g
            M *= p
            y *= p
    v, P = M*v0, M*P0
    assert all(P % y == 0 for p,y in pp)
    assert c*(1 << J) <= B*B*v
    return J,S,v0,M,v,P,c,steps


def construct(B, data, q, t):
    J,S,v0,M,v,P,c,steps = data
    assert 1 <= q and q*(1 << J) <= v
    assert t >= 2*B*B+S+1
    d = c+(t*v-c)%q
    assert d*(1 << J) <= (B*B+1)*v
    D=d
    mul=1
    gaps=Counter()
    for p,g,cprev in reversed(steps):
        coeff=D*pow(g,-1,p)%p
        D=(D-coeff*g)//p
        assert D >= cprev
        gaps[mul*g]+=coeff
        mul*=p
    assert mul == M
    seed=1 << (S-J)
    count,rem=divmod(D,seed)
    gaps[M*seed]+=count
    for i in range(S-J):
        if rem >> i & 1:
            gaps[M*(1 << i)]+=1
    n=sum(gaps.values())
    assert n <= 2*B*B+S+1 <= t
    assert sum(g*w for g,w in gaps.items()) == d
    assert all(g*(1 << J) <= v and P % (v-g) == 0 for g,w in gaps.items() if w)
    D,rem=divmod(t*v-d,q)
    assert rem == 0 and D>0
    den=Counter({(P//v)*D:t-n})
    for g,w in gaps.items():
        if w:
            den[(P//(v-g))*D]+=w
    den=+den
    assert sum(den.values())==t
    assert sum((Fraction(w,z) for z,w in den.items()),Fraction())==Fraction(q,P)
    for z in den:
        # z >= (t - (B^2+1)/2^J) P/q
        assert z*q*(1 << J) >= (t*(1 << J)-B*B-1)*P
        # z <= tP/(q*(1-2^-J))
        assert z*q*((1 << J)-1) <= t*P*(1 << J)
    return n,len(den)


def main():
    rng=random.Random(340035)
    rows=0; max_used=0; max_types=0
    for B in (2,3,5,7,10,16,24,32,49,64,80,100,128,160,200):
        for extra in (0,3):
            data=reserve(B,3*(B-1).bit_length()+3+extra)
            J,S,v0,M,v,P,c,steps=data
            qmax=v>>J
            for q in (1,2,qmax,max(1,qmax//2),rng.randint(1,qmax),rng.randint(1,qmax)):
                for t in (2*B*B+S+1, 2*B*B+S+1+rng.randrange(1,10000)):
                    used,types=construct(B,data,q,t)
                    rows+=1; max_used=max(max_used,used);max_types=max(max_types,types)
    print(f'PASS {rows} exact weighted reciprocal constructions; maximum outliers {max_used}; maximum distinct denominators {max_types}')

if __name__=='__main__':
    main()
