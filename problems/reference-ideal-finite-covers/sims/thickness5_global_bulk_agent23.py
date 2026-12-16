#!/usr/bin/env python3
"""Exact diagnostics for the N=5 fixed-proportion ordinary sphere theorem."""
from itertools import product
from fractions import Fraction as Q
import random

# Weights multiplied by 15; atom locations are squared phase indices.
weights = (15, -10, -2)
locations = (0, 1, 4)

def pos(x):
    return max(0, x)

def profile(a, s):
    """Scaled integer/rational S_k, exact even at knots."""
    k = len(a)
    terms = [(0, 1)]
    for ai in a:
        terms = [(p + ai*x, q*w) for p,q in terms
                 for x,w in zip(locations,weights)]
    return sum(w*pos(s-p)**(k-1) for p,w in terms)

def derivative(a,b,c,s):
    """Direct directional derivative, scaled by 15^3, at rank 3."""
    return 2*sum(wi*wj*wl*(xj-xi)*pos(s-a*xi-b*xj-c*xl)
                 for (xi,wi),(xj,wj),(xl,wl) in product(zip(locations,weights),repeat=3))

def run():
    count=0
    for a in range(13):
        for b in range(a+1, 17):
            for c in range(a, 21):
                # Piecewise-linear derivative; all endpoints and midpoints.
                knots=sorted({a*i+b*j+c*l for i,j,l in product(locations,repeat=3)} | {4*(a+b+c)+1})
                for s in knots + [Q(x+y,2) for x,y in zip(knots,knots[1:])]:
                    value=derivative(a,b,c,s)
                    assert (value>0)==(s>a) and value>=0, (a,b,c,s,value)
                    count+=1
    print('Exact derivative checks:',count)
    rng=random.Random(2315)
    count=0
    for k in range(3,8):
        for _ in range(250):
            a=[rng.randrange(0,21) for _ in range(k)]
            if not sum(a):
                continue
            # Multiply widths and radius by k, so mean width is integer.
            b=[sum(a)]*k
            a=[x*k for x in a]
            s=rng.randrange(0,4*sum(a)+k+1)
            delta=profile(b,s)-profile(a,s)
            expected=(max(a)>min(a) and s>min(a))
            assert delta>=0 and (delta>0)==expected, (k,a,s,delta)
            count+=1
    print('Exact global-profile checks:',count)

if __name__=='__main__':
    run()
