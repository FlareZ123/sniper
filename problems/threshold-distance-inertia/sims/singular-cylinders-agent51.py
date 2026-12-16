#!/usr/bin/env python3
"""Exact unbounded threshold signature classification; None means infinity."""
from fractions import Fraction as F
from functools import lru_cache
import argparse
import json
from pathlib import Path


@lru_cache(maxsize=200000)
def segment_inertia(d):
    p, c = 0, F(0)
    for a in d:
        if c is None:  # eliminate zero-pivot pair, correction resets to zero
            p += 1
            c = F(0)
            continue
        y = a+c
        p += y > 0
        c = -2/y if y else None
    return p, int(c is None)


def diag(m):
    return tuple(a-2*(i in (0,len(m)-1)) if a is not None else None
                 for i,a in enumerate(m))


def inertia(m):
    return segment_inertia(diag(m))


def kernel_zeros(m):
    prev, cur = 0, 1
    zeros = []
    for i,a in enumerate(diag(m)):
        if cur == 0:
            zeros.append(i)
        prev, cur = cur, a*cur-2*prev
    assert cur == 0
    return tuple(zeros)


@lru_cache(maxsize=200000)
def box_max_nonneg(u):
    p, all_sing, seg = 0, True, []
    for a in diag(u)+(None,):
        if a is None:
            if seg:
                x,z = segment_inertia(tuple(seg))
                p += x
                all_sing = all_sing and bool(z)
                seg = []
        else:
            seg.append(a)
    I = [i for i,a in enumerate(u) if a is None]
    eps = all_sing and u[0] is not None and u[-1] is not None and all(
        j-i>1 for i,j in zip(I,I[1:]))
    return len(I)+p+int(eps)


def dom(x,y):
    return all(b is None or (a is not None and a<=b) for a,b in zip(x,y))


def minimize(u,t):
    M = 1
    while True:
        x = tuple(M if a is None else a for a in u)
        if sum(inertia(x)) >= t:
            break
        M *= 2
    x = list(x)
    for i,a in enumerate(x):
        lo,hi = 1,a
        while lo<hi:
            mid = (lo+hi)//2
            x[i] = mid
            if sum(inertia(tuple(x))) >= t:
                hi = mid
            else:
                lo = mid+1
        x[i] = lo
    m = tuple(x)
    assert sum(inertia(m)) >= t
    assert all(sum(inertia(m[:i]+(a-1,)+m[i+1:])) < t
               for i,a in enumerate(m) if a>1)
    return m


def enumerate_anchors(L,t):
    assert L>=2 and 1<=t<=L
    boxes, mins, seen = [(None,)*L], [], set()
    while boxes:
        u = boxes.pop()
        assert box_max_nonneg(u)>=t
        m = minimize(u,t)
        assert m not in seen
        seen.add(m)
        mins.append(m)
        new = []
        for b in boxes+[u]:
            if not dom(m,b):
                new.append(b)
                continue
            for i,a in enumerate(m):
                if a>1:
                    v = b[:i]+(a-1,)+b[i+1:]
                    if box_max_nonneg(v)>=t:
                        new.append(v)
        new = sorted(set(new),key=lambda b:(sum(a is None for a in b),
                                           sum(a or 0 for a in b)),reverse=True)
        boxes = []
        for b in new:
            if not any(dom(b,c) for c in boxes):
                boxes.append(b)
    anchors = []
    for m in mins:
        p,z = inertia(m)
        if z and p==t-1:
            Z = kernel_zeros(m)
            assert all(m[i]==1 for i in Z)
            anchors.append((m,Z))
    return mins,anchors


def positive_minima(L,t):
    mins,anchors = enumerate_anchors(L,t)
    promoted = set()
    for m in mins:
        p,z = inertia(m)
        if p>=t:
            promoted.add(m)
        else:
            assert p==t-1 and z==1
            zeros = set(kernel_zeros(m))
            for i in range(L):
                if i not in zeros:
                    v = m[:i]+(m[i]+1,)+m[i+1:]
                    assert inertia(v)[0]>=t
                    promoted.add(v)
    minimal = []
    for m in sorted(promoted,key=lambda x:(sum(x),x)):
        if not any(dom(x,m) for x in minimal):
            minimal.append(m)
    return sorted(minimal),len(mins),len(anchors),len(promoted)


def profile(h,p):
    mins,a = enumerate_anchors(2*h,h+p)
    free = [(m,z) for m,z in a if z]
    iso = [m for m,z in a if not z]
    onset = min((sum(m) for m,z in free),default=None)
    finite = sorted(set(sum(m) for m in iso if onset is None or sum(m)<onset))
    return len(mins),len(a),len(free),onset,finite,max(map(sum,iso),default=None)


def compositions(n,L):
    if L==1:
        if n>=1:
            yield (n,)
        return
    for a in range(1,n-L+2):
        for m in compositions(n-a,L-1):
            yield (a,)+m


def diagnostic(nmax):
    tested = singular = equality = 0
    for n in range(2,nmax+1):
        for L in range(2,n+1,2):
            h = L//2
            for m in compositions(n,L):
                tested += 1
                ps,z = inertia(m)
                if not z:
                    continue
                singular += 1
                p = ps-h+1
                Z = kernel_zeros(m)
                k = len(Z)
                assert k<=h-p and 3*k<=2*h
                assert n>=6*p+1+k
                if n==6*p+1+k:
                    equality += 1
                    assert k==h-p
                a = tuple(1 if i in Z else x for i,x in enumerate(m))
                assert inertia(a)==(ps,z) and kernel_zeros(a)==Z
                assert all(sum(inertia(a[:i]+(x-1,)+a[i+1:]))<ps+1
                           for i,x in enumerate(a) if x>1)
    print('diagnostic',nmax,'compositions',tested,'singular',singular,'equalities',equality)


if __name__=='__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--check',type=Path,help='original certificate JSON')
    ap.add_argument('--profile',nargs=2,type=int,metavar=('H','P'))
    ap.add_argument('--diagnostic',type=int)
    args = ap.parse_args()
    if args.check:
        cert = json.loads(args.check.read_text())
        for h in (2,3,4):
            m,a,b,c = positive_minima(2*h,h+1)
            assert m == sorted(map(tuple,cert[str(h)]['minimal']))
            print('match',h,len(m),'nonneg',a,'singular',b,'promoted',c,
                  'maximum',max(max(x) for x in m))
    if args.profile:
        print('profile',*args.profile,profile(*args.profile))
    if args.diagnostic:
        diagnostic(args.diagnostic)
