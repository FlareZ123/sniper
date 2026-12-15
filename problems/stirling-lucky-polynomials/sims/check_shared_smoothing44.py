#!/usr/bin/env python3
"""Exact checks for the shared neutral-block and central-curvature arguments.

The geometric replay is rational and tests the actual continuous gap model and
coincident-arrival comparator independently. Scalar tests are finite; the
all-order density and Fourier estimates are analytic in the manuscript.
"""
from bisect import bisect_left
from fractions import Fraction as F
from itertools import product
from math import comb
import random


def true_step(points, highs, u, split):
    i = bisect_left(points, u)
    assert i == len(points) or points[i] != u
    left = points[i-1] if i else F(0)
    right = points[i] if i < len(points) else F(1)
    a = left + (right-left)*split[0]
    b = a + (right-left)*split[1]
    assert left < a < b < right
    lucky = int(not highs or u < highs[0])
    return tuple(sorted(points+(a,b))), tuple(sorted(highs+(a,b))[1:]), lucky


def comparator_step(highs, u):
    assert u not in highs
    return tuple(sorted(highs+(u,u))[1:]), int(not highs or u < highs[0])


def replay(state, inputs):
    points, highs, cmp = state
    l, k = [], []
    for u, split in inputs:
        points, highs, i = true_step(points, highs, u, split)
        cmp, j = comparator_step(cmp, u)
        l.append(i)
        k.append(j)
    return (points, highs, cmp), tuple(l), tuple(k)


def split_vector(rng):
    w = [rng.randrange(1, 10) for _ in range(3)]
    return tuple(F(x, sum(w)) for x in w)


def pick_open(rng, lo, hi, forbidden):
    while True:
        u = lo + (hi-lo)*F(rng.randrange(1,1000003),1000003)
        if u not in forbidden:
            return u


def good_block(rng, state, delta):
    points, highs, cmp = state
    gamma = delta/8
    ends = (F(0),)+points+(F(1),)
    assert max(b-a for a,b in zip(ends,ends[1:])) <= gamma
    assert highs[0] > delta and cmp[0] > delta
    low = pick_open(rng, delta/8, 3*delta/8, points+cmp)
    high = pick_open(rng, 5*delta/8, 7*delta/8, points+cmp)
    pair = ((low,split_vector(rng)), (high,split_vector(rng)))
    prefix_state, _, _ = replay(state, pair)
    extra = []
    for _ in range(2):
        u = pick_open(rng, F(1,2), F(1), prefix_state[0]+prefix_state[2])
        event = (u,split_vector(rng))
        extra.append(event)
        prefix_state, _, _ = replay(prefix_state, (event,))
    return pair + tuple(extra)


def check_geometry():
    rng = random.Random(20261215)
    delta = F(1,16)
    cases = 0
    for _ in range(96):
        m = rng.randrange(64,100)
        points = tuple(F(i,2*m+1) for i in range(1,2*m+1))
        highs = tuple(sorted(rng.sample([x for x in points if x>delta],m)))
        cmp = tuple(sorted(delta+(1-delta)*F(rng.randrange(1,2001),2002) for _ in range(m)))
        initial = (points, highs, cmp)
        state = initial
        blocks = []
        for _ in range(3):
            block = good_block(rng,state,delta)
            forward, l0, k0 = replay(state,block)
            swapped, l1, k1 = replay(state,(block[1],block[0])+block[2:])
            assert forward == swapped
            assert l0 == k0 == (1,0,0,0)
            assert l1 == k1 == (1,1,0,0)
            blocks.append(block)
            state = forward
            cases += 1
        suffix = []
        suffix_state = state
        for _ in range(5):
            u = pick_open(rng,F(0),F(1),suffix_state[0]+suffix_state[2])
            ev = (u,split_vector(rng))
            suffix.append(ev)
            suffix_state,_,_ = replay(suffix_state,(ev,))
        end0,l0,k0 = replay(initial,tuple(e for b in blocks for e in b)+tuple(suffix))
        for orientations in product((0,1), repeat=3):
            events = tuple(e for b,o in zip(blocks,orientations) for e in ((b[1],b[0])+b[2:] if o else b))
            end,l,k = replay(initial,events+tuple(suffix))
            assert end == end0
            assert sum(l)-sum(l0) == sum(k)-sum(k0) == sum(orientations)
            assert sum(a!=b for a,b in zip(l,k)) == sum(a!=b for a,b in zip(l0,k0))
            cases += 1
    print('rational shared-block and orbit replays:', cases)


def check_binomial():
    cases = 0
    for g in range(1,41):
        for p in (F(1,5),F(1,2),F(4,5)):
            b = {j: F(comb(g,j))*p**j*(1-p)**(g-j) for j in range(g+1)}
            assert sum(b.values()) == 1
            b0 = lambda j: b.get(j,F(0))
            assert sum(abs(b0(j+1)-b0(j)) for j in range(-1,g+1))/2 == max(b.values())
            for r in range(3):
                d = lambda j,r=r: sum(F((-1)**(r-i)*comb(r,i))*b0(j+i) for i in range(r+1))
                dmax = max(abs(d(j+1)-d(j)) for j in range(-r-1,g+1))
                for shift in range(-3,4):
                    for j in range(-r-3,g+4):
                        assert abs(d(j+shift)-d(j)) <= abs(shift)*dmax
                        cases += 1
    for g in range(1,8):
        for q in (F(1,3),F(1),F(5,2)):
            weights = [q**sum(b) for b in product((0,1),repeat=g)]
            assert sum(weights) == (1+q)**g
            for j in range(g+1):
                assert sum(w for w,b in zip(weights,product((0,1),repeat=g)) if sum(b)==j)/(1+q)**g == F(comb(g,j))*q**j/(1+q)**g
    print('exact binomial shift comparisons:', cases)


def check_scalar():
    a = F(1,3)
    lower = 2*sum((a**(2*j+1)/(2*j+1) for j in range(3)),F(0))
    upper = lower+2*a**7/(7*(1-a*a))
    assert F(69,100) < lower < upper < F(7,10)
    assert F(3,10) < 1-upper < 1-lower < F(31,100)
    assert F(7,100) < 3*lower-2 < 3*upper-2 < F(1,10)
    assert 2-2*upper-upper*upper > F(11,100)
    assert F(1,64)-lower/16 < -F(1,40)
    assert F(9,1024) < F(1,64)
    assert F(3,4) > F(5,6)**2 # P(max V<=3/4)>1/2 by union bound
    # Normalized curvature after division by g(0)>=1.
    bounds = [(F(9,10), F(11,10))]*3 + [(F(-1,10), F(1,10))]*2 + [(F(-11), F(-99,10)), (F(0),F(6))]
    margin = min(bm*bp-a0*cc-d*am*ap for a0,am,ap,bm,bp,cc,d in product(*bounds))
    assert margin == F(41,25)>0
    assert F(9,10)*F(99,10)-F(1,100)-6*F(11,10)**2 == margin
    assert (F(3,10)-F(1,100))*F(69,100)>F(1,6)
    cases = 0
    for n in range(3,71):
        for k in range(2,n):
            c0,cm,cp=comb(n-1,k-1),comb(n-1,k-2),comb(n-1,k)
            ratio=F(c0*c0,cm*cp)
            assert ratio==1+F(n,(k-1)*(n-k))
            for a,b,c in ((1,1,1),(2,3,5),(5,3,2),(3,7,4)):
                assert b*b-a*c==(b-a)*(c-b)-b*(a-2*b+c)
                assert (F(b*b,c0*c0)-F(a*c,cm*cp))*c0*c0==b*b-ratio*a*c
                for q in (F(1,3),F(1),F(3,2)):
                    assert (q*b)**2-ratio*a*q*q*c==q*q*(b*b-ratio*a*c)
                cases += 1
    print('log(2) enclosure:', lower,upper,'; ULC margin',margin,'; normalization cases',cases)


if __name__=='__main__':
    check_geometry()
    check_binomial()
    check_scalar()
    print('PASS: exact finite geometric and scalar diagnostics; analytic estimates are separate')
