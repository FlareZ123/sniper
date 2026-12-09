#!/usr/bin/env python3
"""Exact canonical base-p ratio schemas; no exponent cutoff in minimum-pair audit.
Heights are the conjugate partition. Python standard library only.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import gcd
import argparse

CASES = [(2, 11185151, 1406975), (3, 58561, 45925), (7, 2101, 337)]
EXPECTED = {
    2: ((9, 1, 1, 1, 1, 1, 1, 1), (10, 3, 1, 1, 1)),
    3: ((4, 4), (7, 1)),
    7: ((1, 1), (2,)),
}

def valuation(n, p):
    assert n > 0
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k

def ceil_log(p, n):
    k, x = 0, 1
    while x < n:
        x *= p
        k += 1
    return k

def psi(heights, p):
    # Direct element-order count, independent of digit construction.
    s, v = 0, 1
    for j, h in enumerate(heights, 1):
        v += p**j * (p**(s+h) - p**s)
        s += h
    return v

def digits(n, p):
    out = []
    while n:
        n, r = divmod(n, p)
        out.append(r)
    return out

def decode(n, p):
    w = digits(n, p)
    if not w or w[0] != 1:
        return None
    heights, h = [], 0
    for x in w[1:]:
        if x == p-1:
            h += 1
        elif x == 0 and h:
            heights.append(h)
            h = 0
        else:
            return None
    if not h:
        return None
    heights.append(h)
    if any(a < b for a, b in zip(heights, heights[1:])):
        return None
    return tuple(heights)

def gaps(p, a, b):
    d = 0
    while b*p**d*p < a*(p+1):
        if a*p < b*p**d*(p+1):
            yield d
        d += 1

def rank_supported(p, a, b, orient):
    """Condition excluding a pump in the first output run (always odd p)."""
    k = valuation(a-b, p)
    cx, cy = (b, a) if orient == 'A' else (a, b)
    for h in range(1, k):
        den = p**(h+1)-1
        num = cx*(p**h-1)-cy*den
        if num % (den*(p-1)) == 0:
            return False
    return True

def schemas(p, a, b, orient, d, limits=None):
    """Return all terminal schemas: (weight constant, blocks, final height).
    A block (h,n,period,weight) denotes n+period*t full runs, t>=0;
    it contributes weight*t to the difference of the two order exponents.
    The final run has no following separator. Equal order means total weight 0.
    """
    assert a > b > 0 and gcd(a,b) == 1
    assert gcd(a*b, p*(p-1)) == 1 and (a-b) % (p-1) == 0
    k = valuation(a-b,p)
    assert k >= 2
    cx, cy = (b, a) if orient == 'A' else (a, b)
    if limits is None:
        assert rank_supported(p,a,b,orient)
        K,B = k-1,(k+1)*(ceil_log(p,a+b)+k+2)+d
    else:
        K,B = limits
        assert K>=1 and B>=1
    outpad = d if orient == 'A' else 0
    inpad = d if orient == 'B' else 0
    zmax = max(1,outpad)
    initial = ((cx-cy)//p,B,0,0)
    inv = pow(cy,-1,p)
    assert (cx-cy)%p == 0
    states, calls, terminal, cycles = set(), Counter(), [], Counter()

    @lru_cache(None)
    def digit(s,x):
        r,H,u,z = s
        y = (r+cx*x)*inv % p
        if y not in (0,p-1):
            return None
        r = (r+cx*x-cy*y)//p
        assert -cy < r < cx and r%(p-1) == 0
        if y == p-1:
            if z >= 2 or u >= H:
                return None
            u += 1
            z = 0
        else:
            if u:
                H,u,z = u,0,1
            elif z and z < zmax:
                z += 1
            else:
                return None
        s = (r,H,u,z)
        states.add(s)
        return s, int(x == p-1)-int(y == p-1)

    @lru_cache(None)
    def word(s,h,full):
        weight = 0
        for x in [p-1]*h + ([0] if full else []):
            t = digit(s,x)
            if t is None:
                return None
            s,dw = t
            weight += dw
        return s,weight

    def final(s,h):
        t = word(s,h,False)
        if t is None:
            return None
        s,w = t
        for _ in range(inpad):
            t = digit(s,0)
            if t is None:
                return None
            s,dw = t
            w += dw
        if s[0] != 0 or s[3] != outpad or (not outpad and not s[2]):
            return None
        return w

    def options(s,h):
        ls,seen,w = [(s,0)],{s:0},0
        while True:
            t = word(s,h,True)
            if t is None:
                for i,(r,W) in enumerate(ls):
                    yield r,W,i,0,0
                return
            s,dw = t
            w += dw
            if s in seen:
                i = seen[s]
                period,cw = len(ls)-i,w-ls[i][1]
                cycles[(h,period,cw)] += 1
                for n,(r,W) in enumerate(ls):
                    yield r,W,n,period if n>=i else 0,cw if n>=i else 0
                return
            seen[s] = len(ls)
            ls.append((s,w))

    def dfs(s,h,w,blocks):
        calls[h] += 1
        for r,W,n,period,cw in options(s,h):
            new = blocks + ((h,n,period,cw),)
            t = final(r,h)
            if t is not None:
                terminal.append((w+W+t,new,h))
            if h > 1:
                dfs(r,h-1,w+W,new)
    dfs(initial,K,0,())
    stats = (B,sum(calls.values()),len(states),sum(cycles.values()),len(terminal))
    return terminal,stats

def materialize(p,a,b,orient,blocks,h,ts):
    x = tuple(v for (v,n,period,_),t in zip(blocks,ts) for _ in range(n+period*t))+(h,)
    X = psi(x,p)
    cx,cy = (b,a) if orient=='A' else (a,b)
    Y,r = divmod(cx*X,cy)
    assert r == 0
    y = decode(Y,p)
    assert y and sum(x)==sum(y) and psi(y,p)==Y
    return (x,y) if orient=='A' else (y,x)

def finite_slice(p,a,b,orient,terminal,N):
    result=set()
    for w,blocks,h in terminal:
        e0=h+sum(v*n for v,n,_,_ in blocks)
        if e0 > N:
            continue
        ranges=[range((N-e0)//(v*per)+1) if per else range(1) for v,_,per,_ in blocks]
        for ts in product(*ranges):
            if e0+sum(v*per*t for (v,_,per,_),t in zip(blocks,ts)) > N:
                continue
            if w+sum(cw*t for (_,_,_,cw),t in zip(blocks,ts))==0:
                result.add(materialize(p,a,b,orient,blocks,h,ts))
    return result

def minimum_audit():
    product_ratio=Fraction(1)
    for p,a,b in CASES:
        found=set()
        for d in gaps(p,a,b):
            for orient in ('A','B'):
                terminal,stats=schemas(p,a,b,orient,d)
                print(p,orient,d,'B/calls/states/cycles/terminal=',stats)
                # No reachable cycle in any tested orbit: this is unbounded-exponent exhaustive.
                assert stats[3]==0
                for w,blocks,h in terminal:
                    assert all(per==0 for _,_,per,_ in blocks)
                    if w==0:
                        found.add(materialize(p,a,b,orient,blocks,h,[0]*len(blocks)))
        assert found=={EXPECTED[p]},(p,found)
        product_ratio*=Fraction(b,a) if p==2 else Fraction(a,b)
        print('unique',p,EXPECTED[p],flush=True)
    assert product_ratio==1
    print('PASS: all three fixed local ratios are unique at every exponent')

def partitions(n,m=None):
    if n==0:
        yield ()
        return
    if m is None:
        m=n
    for h in range(min(n,m),0,-1):
        for s in partitions(n-h,h):
            yield (h,)+s

def regression(N):
    checked=skipped=0
    for p in (2,3,5,7):
        expect=defaultdict(set)
        for e in range(2,N+1):
            ps=sorted((psi(h,p),h) for h in partitions(e))
            for i,(A,x) in enumerate(ps):
                assert decode(A,p)==x
                for B,y in ps[:i]:
                    expect[Fraction(A,B)].add((x,y))
        for ratio,expected in expect.items():
            a,b=ratio.numerator,ratio.denominator
            if not all(rank_supported(p,a,b,o) for o in ('A','B')):
                skipped+=1
                continue
            found=set()
            for d in gaps(p,a,b):
                for o in ('A','B'):
                    terminal,_=schemas(p,a,b,o,d)
                    found |= finite_slice(p,a,b,o,terminal,N)
            assert found==expected,(p,ratio,found,expected)
            checked+=1
        print('regression prime',p,'checked total',checked,'unsupported total',skipped,flush=True)
    print('PASS finite slices',checked,'ratios; conditional base-two skips',skipped)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--regression',type=int,default=0)
    args=ap.parse_args()
    minimum_audit()
    if args.regression:
        regression(args.regression)
