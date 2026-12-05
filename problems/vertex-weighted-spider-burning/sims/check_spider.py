#!/usr/bin/env python3
"""Construct the repeated-radius spider cover; check literal distances.
No external libraries. Deterministic exhaustive small instances and random large ones.
"""
from bisect import bisect_left

from random import Random


def capacity(B, W):
    q, s = divmod(B, W)
    return W*q*q + s*(2*q+1)


def cover(arms, W, B):
    """Return (source round, arm index, depth) triples; arm=-1 denotes head."""
    assert W >= 1 and B >= 1 and 1 + sum(arms) <= capacity(B, W)
    a = list(arms)
    out = []
    # Peel terminal segments, consuming the largest radius each time.
    i = 1
    while i <= B:
        R = (B-i)//W
        if not any(a):
            out.append((i, -1, 0))
            return out
        k = max(range(len(a)), key=a.__getitem__)
        if a[k] < 2*R+1:
            break
        out.append((i, k, a[k]-R))
        a[k] -= 2*R+1
        i += 1
    assert i <= B
    R = (B-i)//W
    t = sorted((k for k in range(len(a)) if a[k] > R), key=a.__getitem__, reverse=True)
    # Classical exceptional configuration after peeling.
    if W == 1 and len(t) == B-i and all(a[k] == R+2 for k in t):
        assert R >= 2 and sum(a) == R*(R+2)
        k = t[0]
        out.append((i, k, 1))
        for j, k2 in enumerate(t[1:], i+1):
            assert (B-j)//W >= 1
            out.append((j, k2, R+1))
        out.append((B, k, R+2))
        return out
    out.append((i, -1, 0))
    missing = []
    for j,k in enumerate(t, i+1):
        assert j <= B
        r = (B-j)//W
        ell = a[k]-R
        assert ell <= 2*r+2
        # Cover the terminal min(ell, 2r+1) vertices.
        out.append((j, k, max(R+1, a[k]-r)))
        if ell == 2*r+2:
            missing.append(k)
    assert i+len(t)+len(missing) <= B
    for j,k in enumerate(missing, i+len(t)+1):
        out.append((j, k, R+1))
    return out


def check(arms, W, B):
    """Check every original vertex against the chosen ordinary balls."""
    c = cover(arms, W, B)
    assert len({i for i,_,_ in c}) == len(c)
    assert all(1 <= i <= B and ((k == -1 and d == 0) or (0 <= k < len(arms) and 1 <= d <= arms[k])) for i,k,d in c)
    assert any(d <= (B-i)//W for i,k,d in c), (arms,W,B,c,'head')
    for k,L in enumerate(arms):
        # Merge literal covered depth intervals on each arm.
        intervals = []
        for i,k2,d in c:
            r = (B-i)//W
            if k == k2:
                lo,hi = max(1,d-r), min(L,d+r)
            else:
                lo,hi = 1,min(L,r-d)
            if lo <= hi:
                intervals.append((lo,hi))
        z=0
        for lo,hi in sorted(intervals):
            assert lo <= z+1, (arms,W,B,c,k,z,lo,hi)
            z=max(z,hi)
        assert z==L, (arms,W,B,c,k,z,L)


def partitions(n, least=1):
    if n == 0:
        yield ()
    else:
        for a in range(least, n+1):
            for b in partitions(n-a, a):
                yield (a,)+b


def main():
    nchecked=0
    for n in range(1,21):
        for W in range(1,n+1):
            B=bisect_left(range(1,n+1),n,key=lambda b:capacity(b,W))+1
            assert capacity(B,W)>=n and (B==1 or capacity(B-1,W)<n)
            for arms in partitions(n-1):
                check(arms,W,B)
                nchecked+=1
    print('exhaustive',nchecked)
    rng=Random(261202839)
    for _ in range(6000):
        B=rng.randint(1,80)
        W=rng.randint(1,35)
        N=capacity(B,W)-1
        n=rng.randrange(N+1)
        k=rng.randint(1,min(n+1,45))
        cuts=[0]+sorted(rng.randrange(n+1) for _ in range(k-1))+[n]
        arms=tuple(b-a for a,b in zip(cuts,cuts[1:]) if b>a)
        check(arms,W,B)
    print('random',6000)


if __name__ == '__main__':
    main()
