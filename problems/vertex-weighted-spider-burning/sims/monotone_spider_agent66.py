#!/usr/bin/env python3
"""Literal-cover diagnostic for the monotone-radius spider theorem.
No external libraries. A center is (radius, arm index, depth); (-1,0) is head.
"""
from collections import Counter
from functools import lru_cache
import random


def construct(arms, counts):
    arms = list(arms)
    a = list(counts)
    assert a and all(x > 0 for x in a) and all(x >= y for x,y in zip(a,a[1:]))
    assert 1 + sum(arms) <= sum((2*r+1)*v for r,v in enumerate(a))
    balls = []
    while True:
        R = len(a)-1
        if not any(arms):
            balls.append((R,-1,0))
            return balls
        s = next(r for r in range(R+1) if r == R or a[r] > a[r+1])
        i = next((i for i,L in enumerate(arms) if L >= 2*s+1),None)
        if i is not None:
            balls.append((s,i,arms[i]-s))
            arms[i] -= 2*s+1
            a[s] -= 1
            if not a[-1]: a.pop()
            assert a
            continue
        # All arms are short relative to the smallest layer height.
        tails = sorted(((L-R,i) for i,L in enumerate(arms) if L > R),reverse=True)
        radii = [r for r in range(R,-1,-1) for _ in range(a[r])][1:]
        t = len(tails)
        assert t <= len(radii)
        deficit = sum(max(0,L-2*r-1) for (L,i),r in zip(tails,radii))
        if t+deficit > len(radii):
            assert a == [1]*(R+1) and R >= 2
            assert sorted(L for L in arms if L) == [R+2]*R
            ids = [i for i,L in enumerate(arms) if L]
            j = ids[0]
            balls.extend([(R,j,1),(0,j,R+2)])
            balls.extend((r,i,R+1) for i,r in zip(ids[1:],range(R-1,0,-1)))
            return balls
        balls.append((R,-1,0))
        unused = iter(radii[t:])
        for (L,i),r in zip(tails,radii):
            if L <= 2*r+1:
                balls.append((r,i,R+(L+1)//2))
            else:
                balls.append((r,i,arms[i]-r))
                balls.extend((next(unused),i,d) for d in range(R+1,arms[i]-2*r))
        return balls


def verify(arms, counts, balls):
    use = Counter(r for r,i,d in balls)
    assert all(0 <= r < len(counts) and v <= counts[r] for r,v in use.items())
    assert all((i == -1 and d == 0) or (0 <= i < len(arms) and 1 <= d <= arms[i])
               for r,i,d in balls)
    # A head-crossing ball covers the same prefix of every other arm. Merge
    # literal integer-depth intervals on each arm; this is not the tail test.
    cross = max((r-d for r,i,d in balls),default=-1)
    assert cross >= 0
    intervals = [[] for _ in arms]
    for r,i,d in balls:
        if i != -1:
            intervals[i].append((max(1,d-r),min(arms[i],d+r)))
    for L,items in zip(arms,intervals):
        end = min(cross,L)
        for lo,hi in sorted(items):
            if lo > end+1: break
            end = max(end,hi)
        assert end >= L,(arms,counts,balls,L,end)


@lru_cache(None)
def partitions(n, upper):
    if n == 0:return ((),)
    return tuple((p,)+tail for p in range(1,min(n,upper)+1)
                 for tail in partitions(n-p,p))


def profiles(cap):
    # Enumerate multiplicities by positive staircase layers of heights k.
    # The capacity cost of one layer is (k+1)^2.
    def go(rem, upper, heights):
        if heights:
            yield tuple(sum(k>=r for k in heights) for r in range(heights[0]+1))
        for k in range(min(upper,int(rem**.5)-1),-1,-1):
            yield from go(rem-(k+1)**2,k,heights+(k,))
    yield from go(cap,int(cap**.5)-1,())


def main():
    checked = 0
    for a in profiles(24):
        C = sum((2*r+1)*v for r,v in enumerate(a))
        for n in range(1,C+1):
            for arms in partitions(n-1,n-1):
                verify(arms,a,construct(arms,a))
                checked += 1
    print('exhaustive literal covers:',checked,flush=True)
    rng = random.Random(6612026)
    # Draw varied profiles and spiders; intentionally include high-radius,
    # short-arm instances and many exact-capacity examples.
    for trial in range(6000):
        R = rng.randrange(0,51)
        heights = [R]+[rng.randrange(R+1) for _ in range(rng.randrange(0,12))]
        a = tuple(sum(k>=r for k in heights) for r in range(R+1))
        C = sum((2*r+1)*v for r,v in enumerate(a))
        n = C if trial%3==0 else rng.randint(1,C)
        remaining = n-1
        arms = []
        maxpart = max(1, rng.choice([R+2,2*R+1,4*R+1,remaining]))
        while remaining:
            L = rng.randint(1,min(maxpart,remaining))
            arms.append(L)
            remaining -= L
        verify(arms,a,construct(arms,a))
    print('random literal covers: 6000, seed 6612026',flush=True)

if __name__ == '__main__':main()
