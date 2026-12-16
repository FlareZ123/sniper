#!/usr/bin/env python3
"""Finite diagnostics for the canonical-reserve theorem. Standard Python only.
This code is not a substitute for the marked-refinement proof.
"""
from itertools import product, accumulate
from random import Random
import argparse

def expand(c):
    return [c[i] + (c[i - 1] if i else 0) for i in range(len(c))]

def take(c, w):
    """Descending exact coin selection, modifying histogram c."""
    for i in range(len(c)-1,-1,-1):
        x = min(c[i], w >> i)
        c[i] -= x
        w -= x << i
    return w == 0

def lower_mass(c):
    return tuple(accumulate(x << i for i, x in enumerate(c)))

def reserve_stock(W, path):
    """Greedy outside a fixed path; return full free stock or None."""
    K = len(W)
    c = [0]*(K+1)
    r = 0
    for w, a in zip(W, path):
        c = expand(c)
        c[r+1-a] += 1
        r += a
        if not take(c,w):
            return None
    c[r] += 1
    return tuple(c)

def scalar(W):
    R = 1
    D = 0
    for k,w in enumerate(W,1):
        assert w % 2 == 0 and 0 <= w < 3*R
        R = 3*R-w
        D = max(D, k-(R.bit_length()-1))
    return D

def interval_reserve(W):
    K = len(W)
    R = 1
    h = 0
    c = [1]+[0]*K
    for w in W:
        c = expand(c)
        R = 3*R-w
        h = min(h+1,(R+1).bit_length()-2)
        assert h >= 0
        for i in range(h+1):
            assert c[i] >= 1
            c[i] -= 1
        assert take(c,w)
        for i in range(h+1):
            c[i] += 1
        highest = max(i for i,x in enumerate(c) if x)
        assert all(c[i] for i in range(highest+1))
        assert sum(x<<i for i,x in enumerate(c)) == R
    return tuple(c)

def check(W, exhaustive_paths=True, rng=None):
    K = len(W)
    canonical = [reserve_stock(W, (0,)*d+(1,)*(K-d)) for d in range(K+1)]
    feasible = [d for d,s in enumerate(canonical) if s is not None]
    assert feasible and feasible == list(range(feasible[0],K+1))
    D = scalar(W)
    assert D <= feasible[0] <= min(K,D+1)
    c = interval_reserve(W)
    maxrank = max(i for i,x in enumerate(c) if x)
    assert K-maxrank <= min(K,D+1)
    paths = product((0,1), repeat=K) if exhaustive_paths else (
        tuple(rng.randrange(2) for _ in range(K)) for _ in range(24))
    for p in paths:
        s = reserve_stock(W,p)
        if s is None:
            continue
        t = canonical[p.count(0)]
        assert t is not None
        assert all(a>=b for a,b in zip(lower_mass(t),lower_mass(s)))
    return D,feasible[0]

def profiles(K, R=1, W=()):
    if len(W)==K:
        yield W
    else:
        for w in range(0,3*R,2):
            yield from profiles(K,3*R-w,W+(w,))

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--depth',type=int,default=5)
    p.add_argument('--random',type=int,default=1000)
    args=p.parse_args()
    count=0
    gap=None
    for K in range(1,args.depth+1):
        n=0
        for W in profiles(K):
            D,d=check(W)
            if d>D and gap is None:
                gap=(W,D,d)
            count+=1;n+=1
        print(f'depth {K}: {n} profiles PASS',flush=True)
    print('first strict scalar gap:',gap,flush=True)
    W=(0,4,4,8)
    assert reserve_stock(W,(1,1,1,0)) is not None
    assert reserve_stock(W,(1,1,0,1)) is None
    assert reserve_stock(W,(0,1,1,1)) is not None
    rng=Random(1004203)
    for _ in range(args.random):
        K=rng.randint(6,30);R=1;W=[]
        for k in range(K):
            w=2*rng.randrange((3*R+1)//2)
            W.append(w);R=3*R-w
        check(tuple(W),False,rng)
    print(f'{count} exhaustive profiles and {args.random} seeded long profiles PASS')

if __name__=='__main__':main()
