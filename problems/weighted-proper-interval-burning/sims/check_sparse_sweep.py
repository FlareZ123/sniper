#!/usr/bin/env python3
"""Independent exact small-path diagnostics for A11's two new bounds."""
from bisect import bisect_right
from collections import Counter
from itertools import product
from math import isqrt
import random
from check_fixed_two_delay import literal_cover


def capacity(a, H):
    return sum(2*(r//a)+1 for r in range(H))


def verify(w, balls):
    hit = set()
    for r, c in balls:
        hit.add(c)
        z = r
        for i in range(c, 0, -1):
            z -= w[i]
            if z < 0: break
            hit.add(i-1)
        z = r
        for i in range(c, len(w)-1):
            z -= w[i]
            if z < 0: break
            hit.add(i+1)
    assert len({r for r,c in balls}) == len(balls)
    return len(hit) == len(w)


def sweep(w, radii, a):
    assert min(w) >= a > 0
    charges = Counter()
    p = 0
    balls = []
    for r in radii:
        if p == len(w): break
        c = p
        rem = r
        while c+1 < len(w) and w[c+1] <= rem:
            c += 1
            rem -= w[c]
        j = c+1
        rem = r
        while j < len(w) and w[j-1] <= rem:
            rem -= w[j-1]
            j += 1
        balls.append((r,c))
        if j < len(w):
            left = list(range(p+1,c+2))
            right = list(range(c,j))
            assert sum(w[i] for i in left) > r
            assert sum(w[i] for i in right) > r
            charges.update(left)
            charges.update(right)
            assert j-p >= 2*(r//a)+1-sum((w[i]-a+a-1)//a for i in left+right)
        p = j
    assert max(charges.values(),default=0) <= 2
    assert (p==len(w)) == verify(w,balls)
    return p == len(w)


def expand(w):
    pref = [0]
    for x in w: pref.append(pref[-1]+x)
    S = pref[-1]
    L = isqrt(S-1)+1
    p = 0
    balls = []
    for r in range(L):
        if p >= S: break
        q = min(p+2*r+1,S)
        c = bisect_right(pref,(p+q-1)//2)-1
        balls.append((r+max(w)-1,c))
        p = q
    assert verify(w,balls)
    return L+max(w)-1


def main():
    rng=random.Random(11124049)
    cases=0
    for n in range(1,12):
        for w in product((1,2),repeat=n):
            B=next(b for b in range(1,n+1) if literal_cover(w,b))
            assert sum(w) <= B*B+2*B
            assert expand(w)<=B+2
            H=B+1
            if n<=capacity(1,H)-2*w.count(2):
                assert sweep(w,list(range(H)),1)
                assert sweep(w,list(reversed(range(H))),1)
            cases+=1
    random_cases=0
    for _ in range(4000):
        a=rng.randrange(1,6)
        b=rng.randrange(a,a+10)
        w=tuple(rng.randrange(a,b+1) for _ in range(rng.randrange(1,90)))
        H=rng.randrange(1,40)
        rs=list(range(H));rng.shuffle(rs)
        ok=sweep(w,rs,a)
        if len(w)<=capacity(a,H)-2*sum((x-1)//a for x in w):
            assert ok
        if len(w)<=12:
            B=next(k for k in range(1,len(w)+1) if literal_cover(w,k))
            assert sum(w)<=B*B+(2*b-a-1)*B
            assert expand(w)<=B+b-1+(2*b-a)//2
        random_cases+=1
    sharp_cases=0
    for H in range(3,60):
        for _ in range(20):
            rs=list(range(H));rng.shuffle(rs)
            w=[]
            for r in rs:
                if r<2:w.extend([1]*(2*r+1))
                else:w.extend([1]*(r-1)+[2]+[1]*(r-1))
            w.append(1)
            assert len(w)==H*H-2*(H-2)+1
            assert not sweep(tuple(w),rs,1)
            sharp_cases+=1
    print('PASS',cases,'binary optima;',random_cases,'general sweeps;',sharp_cases,'sharp prescribed-order obstructions')

if __name__=='__main__':main()
