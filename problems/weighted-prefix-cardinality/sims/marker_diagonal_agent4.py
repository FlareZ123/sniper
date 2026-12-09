"""Deterministic exact diagnostics and constructor for A4 marker-diagonal theorem.
Run: python marker_diagonal_agent4.py --samples 300 --intervals 15000
No external libraries. Tests are finite diagnostics, not the proof.
"""
from collections import Counter, deque
from math import comb
from random import Random
import argparse


def ud(code):
    seen, work = set(), deque()
    def push(t):
        if not t:
            return False
        if t not in seen:
            seen.add(t)
            work.append(t)
        return True
    if len(set(code)) != len(code) or '' in code:
        return False
    for i, w in enumerate(code):
        for v in code[i+1:]:
            if w.startswith(v) and not push(w[len(v):]):
                return False
            if v.startswith(w) and not push(v[len(w):]):
                return False
    while work:
        t = work.popleft()
        for w in code:
            if t.startswith(w) and not push(t[len(w):]):
                return False
            if w.startswith(t) and not push(w[len(t):]):
                return False
    return True


def profile(w):
    return w.count('a'), w.count('b')


def suffix_count(a, b):
    return comb(a+b, a) if a >= 0 and b >= 0 else 0


class PrefixAllocator:
    """Find one available node with specified profile by exact cylinder counts.
    Starting with fixed leaves, then processing requests by increasing length.
    Does not enumerate exponentially many candidate words.
    """
    def __init__(self, fixed):
        self.leaves = [(w, *profile(w)) for w in fixed]
        assert all(not w.startswith(v) for i,(w,_,_) in enumerate(self.leaves)
                   for j,(v,_,_) in enumerate(self.leaves) if i != j)

    def available(self, p, a, b, pa, pb):
        n = suffix_count(a-pa, b-pb)
        if not n:
            return 0
        for w, wa, wb in self.leaves:
            if p.startswith(w):
                return 0
            if w.startswith(p):
                n -= suffix_count(a-wa, b-wb)
        assert n >= 0
        return n

    def add(self, a, b):
        if self.available('', a, b, 0, 0) <= 0:
            raise ValueError(f'insufficient stock at {(a,b)}')
        p, pa, pb = '', 0, 0
        while pa+pb < a+b:
            if pa < a and self.available(p+'a', a, b, pa+1, pb):
                p += 'a'
                pa += 1
            else:
                assert pb < b and self.available(p+'b', a, b, pa, pb+1)
                p += 'b'
                pb += 1
        self.leaves.append((p, a, b))
        return p


def construct(code, fixed):
    """Exact per-word matching, retaining the supplied fixed prefix dictionary."""
    assert set(fixed) <= set(code)
    alloc = PrefixAllocator(fixed)
    assignment = {w:w for w in fixed}
    for w in sorted(set(code)-set(fixed), key=lambda w:(len(w),w)):
        assignment[w] = alloc.add(*profile(w))
    words = list(assignment.values())
    assert len(set(words)) == len(code)
    assert all(profile(w) == profile(v) for w,v in assignment.items())
    assert all(not v.startswith(w) for i,w in enumerate(words)
               for j,v in enumerate(words) if i != j)
    return assignment


def interval_injection(r,m,l,u,columns,N):
    """The actual slot injection of manuscript section 3; returns diagnostics."""
    assert 1 <= r <= l <= u < m and len(columns) == r
    H = max(0,min(u,N)-l+1)
    q,t = divmod(u-l+1,r)
    slots = []
    for i,column in enumerate(columns):
        retained = sorted(s for s,k in column if s+i+k*m <= N)
        assert all(l <= s and s+r-1 <= u for s in retained)
        assert all(s+r <= p for s,p in zip(retained,retained[1:]))
        h = (N-i)%m
        cell = N >= i and l <= h <= u and N-i >= h
        hit = cell and any(s <= h < s+r for s in retained)
        extra = int(cell and not hit)
        n = len(retained)
        if N < u:
            slots.extend(i+r*j for j in range(n+extra))
        else:
            slots.extend(i+r*j for j in range(n))
            if extra:
                slots.append(i+r*n if n<q else r*q+(h-l)%r)
    assert len(slots) == len(set(slots))
    assert all(0 <= s < H for s in slots)
    return len(slots)


def randomized_intervals(rng, count):
    saturated = 0
    for _ in range(count):
        r = rng.randrange(1,12)
        m = rng.randrange(r+1,8*r+2)
        l = rng.randrange(r,m)
        u = rng.randrange(l,m)
        columns = []
        for i in range(r):
            starts = list(range(l,u-r+2))
            rng.shuffle(starts)
            col = []
            for s in starts:
                if all(s+r <= p or p+r <= s for p,k in col) and rng.random()<0.8:
                    col.append((s,rng.randrange(4)))
            columns.append(col)
        N = rng.randrange(0,6*m+1)
        n=interval_injection(r,m,l,u,columns,N)
        saturated += n == max(0,min(u,N)-l+1)
    print(f'PASS interval injections={count} saturated={saturated}', flush=True)


def candidate(r,m,rng,mode):
    b = rng.choices([1,2,3,4,5],[25,40,22,10,3])[0]
    j = rng.randrange(b+1)
    if j == b and m < 2*r:
        j = rng.randrange(b)
    ar = [rng.randrange(r) for _ in range(b+1)]
    if mode != 'one-long':
        for i in range(b+1):
            if mode == 'tokenized' or i < j:
                ar[i] += m*rng.choices([0,1,2,3],[65,20,10,5])[0]
        if mode == 'tokenized' and j < b:
            ar[-1] -= ar[-1]%m  # complete D* terminal suffix
    h = rng.randrange(r,m if j<b else m-r+1)
    ar[j] = h+m*rng.choices([0,1,2,3,4,5],[35,25,15,12,8,5])[0]
    return 'b'.join('a'*a for a in ar)


def random_codes(rng,count):
    accepted=large=terminal=multi=0
    modes=('one-long','tokenized','short-right')
    for z in range(count):
        mode=modes[z%len(modes)]
        r=rng.randrange(2,7);m=rng.randrange(r+1,5*r+1)
        fixed=['a'*i+'b' for i in range(r)]+['a'*m]
        code=fixed[:]
        for _ in range(90):
            w=candidate(r,m,rng,mode)
            if w not in code and ud(code+[w]):
                code.append(w);accepted+=1
                runs=[len(s) for s in w.split('b')]
                large+=max(runs)>=m
                terminal+=runs[-1]%m>=r
                multi+=sum(h>=r for h in runs)>1
        assert ud(code)
        construct(code,fixed)
        if (z+1)%100==0:
            print(f'constructed {z+1} codes',flush=True)
    print(f'PASS codes={count} added={accepted} >=marker={large} terminal={terminal} multi-long={multi}',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--samples',type=int,default=300)
    parser.add_argument('--intervals',type=int,default=15000)
    args=parser.parse_args()
    rng=Random(41272026120715)
    randomized_intervals(rng,args.intervals)
    random_codes(rng,args.samples)
