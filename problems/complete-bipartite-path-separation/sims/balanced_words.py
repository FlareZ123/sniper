#!/usr/bin/env python3
"""Constructive one-path-gap bounds for complete bipartite vertex separation.

No dependency for construction; optional --milp-check uses SciPy/HiGHS.
All masks encode subsets of coordinate set range(k).
"""
from itertools import combinations
from math import comb
import argparse
import random


def layers(k, covered=False, minw=None, maxw=None):
    lo = int(covered) if minw is None else max(int(covered), minw)
    hi = k if maxw is None else min(k, maxw)
    return {j: comb(k, j) for j in range(lo, hi + 1)}


def extremal_counts(k, m, covered=False, high=False, minw=None, maxw=None):
    cap = layers(k, covered, minw, maxw)
    if m > sum(cap.values()) or m < 0:
        raise ValueError('infeasible family size')
    out = {j: 0 for j in cap}
    for j in sorted(cap, reverse=high):
        out[j] = min(m, cap[j])
        m -= out[j]
    return out


def weight(count):
    return sum(j*c for j, c in count.items())


def bounds(k, m, covered=False, minw=None, maxw=None):
    return tuple(weight(extremal_counts(k, m, covered, high, minw, maxw))
                 for high in (False, True))


def degrees(k, F):
    return [sum((w >> i) & 1 for w in F) for i in range(k)]


def family(k, m, W, covered=False, minw=None, maxw=None):
    """m distinct words, total weight W, coordinate degrees differing <=1."""
    cap = layers(k, covered, minw, maxw)
    counts = extremal_counts(k, m, covered, False, minw, maxw)
    cur = weight(counts)
    high = weight(extremal_counts(k, m, covered, True, minw, maxw))
    if not cur <= W <= high:
        raise ValueError('infeasible total weight')
    while cur < W:
        j = next(j for j in cap if j+1 in cap and counts[j] and counts[j+1] < cap[j+1])
        counts[j] -= 1
        counts[j+1] += 1
        cur += 1
    F = set()
    for j, c in counts.items():
        if c:
            for i, S in enumerate(combinations(range(k), j)):
                F.add(sum(1 << x for x in S))
                if i+1 == c:
                    break
    d = degrees(k, F)
    while max(d, default=0) - min(d, default=0) >= 2:
        i = max(range(k), key=d.__getitem__)
        j = min(range(k), key=d.__getitem__)
        flip = (1 << i) | (1 << j)
        s = next(s for s in F if (s >> i) & 1 and not (s >> j) & 1 and (s ^ flip) not in F)
        F.remove(s)
        F.add(s ^ flip)
        d[i] -= 1
        d[j] += 1
    order = sorted(range(k), key=lambda i: -d[i])
    F = {sum(((s >> i)&1) << j for j, i in enumerate(order)) for s in F}
    assert len(F) == m and sum(s.bit_count() for s in F) == W
    d = degrees(k, F)
    assert d == sorted(d, reverse=True) and max(d, default=0)-min(d, default=0) <= 1
    return F


def lower(a, b, covered=False):
    assert 1 <= a <= b
    for k in range(1, a+b+1):
        if a+b > (1 << k)-int(covered):
            continue
        L = bounds(k, b, covered)[0]
        H = bounds(k, a, covered)[1]
        if L <= H+k:
            return k
    raise AssertionError('singletons always suffice')


def verify(k, A, B, a, b, covered=False):
    assert len(A)==a and len(B)==b and not (A&B)
    assert all(0 <= s < 1<<k for s in A|B)
    assert not covered or 0 not in A|B
    da, db = degrees(k, A), degrees(k, B)
    assert all(abs(x-y)<=1 for x,y in zip(da,db))
    paths=[]
    # Vertex labels are unique words. Alternate A and B in each coordinate.
    for i in range(k):
        X=sorted(s for s in A if (s>>i)&1)
        Y=sorted(s for s in B if (s>>i)&1)
        if len(X)<len(Y):
            X,Y=Y,X
        P=[]
        for j,s in enumerate(X):
            P.append(s)
            if j<len(Y): P.append(Y[j])
        if P:
            assert all((u in A)!=(v in A) for u,v in zip(P,P[1:]))
            paths.append(P)
    assert len({tuple((s in P) for P in paths) for s in A|B})==a+b
    assert not covered or all(any(s in P for P in paths) for s in A|B)
    return paths


def exact_cut(k, a, b, covered=False):
    """Sufficient criterion via disjoint weight intervals, with two orientations."""
    for t in range(int(covered)+1,k+1):
        for flip in (False,True):
            x,y=(b,a) if flip else (a,b)
            try:
                Lx,Hx=bounds(k,x,covered,minw=t)
                Ly,Hy=bounds(k,y,covered,maxw=t-1)
            except ValueError:
                continue
            if Lx>Hy+k or Ly>Hx+k:
                continue
            Wx=max(Lx,min(Hx,Ly))
            Wy=max(Ly,min(Hy,Wx))
            assert abs(Wx-Wy)<=k
            X=family(k,x,Wx,covered,minw=t)
            Y=family(k,y,Wy,covered,maxw=t-1)
            A,B=(Y,X) if flip else (X,Y)
            verify(k,A,B,a,b,covered)
            return A,B
    return None


def saturated(k,a,b,covered=False):
    assert a+b==(1<<k)-int(covered) and k>=2
    T=k*(1<<(k-2))
    L,H=bounds(k,a,covered)
    assert L<=T
    if H<T:
        return None
    A=family(k,a,T,covered)
    B=set(range(int(covered),1<<k))-A
    verify(k,A,B,a,b,covered)
    return A,B


def balanced_pair(k,a,b,covered=False):
    """a=b or b=a+1, at information bound (except K_1,1 weak k=1 handled)."""
    assert b in (a,a+1)
    prefixes=list(range(int(covered),int(covered)+a))
    assert max(prefixes)<1<<(k-1)
    A=set();B=set()
    for i,p in enumerate(prefixes):
        x,y=2*p,2*p+1
        if i%2==0:A.add(y);B.add(x)
        else:A.add(x);B.add(y)
    if b>a:
        # If odd a, B currently has one fewer final-bit one. Any spare
        # word is allowed. If even a, its contribution is <=1 anyway.
        unused=next(w for w in range(int(covered),1<<k) if w not in A|B)
        B.add(unused)
    verify(k,A,B,a,b,covered)
    return A,B


def unbalanced_k(a,b,covered=False):
    return (2*b+a-3+2*int(covered)+a+1)//(a+2)


def construct(a,b,covered=False):
    k=lower(a,b,covered)
    if b<=a+1:
        A,B=balanced_pair(k,a,b,covered)
        return k,A,B,'balanced'
    if k>=2 and a+b==(1<<k)-int(covered):
        z=saturated(k,a,b,covered)
        if z is not None:
            return k,*z,'saturated'
    z=exact_cut(k,a,b,covered)
    if z is not None:
        return k,*z,'layer-cut'
    x=bounds(k,a,covered)[1]
    y=max(x,bounds(k,b,covered)[0])
    assert y<=bounds(k,b,covered)[1] and 0<=y-x<=k
    A=family(k,a,x,covered)
    B=family(k,b,y,covered)
    common=sorted(A&B)
    if not common:
        verify(k,A,B,a,b,covered)
        return k,A,B,'disjoint'
    for j,w in enumerate(common):
        F=A if j%2==0 else B
        F.remove(w);F.add(w|(1<<k))
    verify(k+1,A,B,a,b,covered)
    return k+1,A,B,'one-extra'


def selftest():
    rng=random.Random(20261201)
    tested=0;counts={}
    for covered in (False,True):
        for a in range(1,16):
            for b in range(a,85):
                k,A,B,tag=construct(a,b,covered)
                q=lower(a,b,covered)
                assert q<=k<=q+1
                verify(k,A,B,a,b,covered)
                ku=unbalanced_k(a,b,covered)
                if ku>=max(a+1,4): assert k==ku, (a,b,covered,k,ku,tag)
                counts[tag]=counts.get(tag,0)+1
                tested+=1
        for k in range(2,10):
            n=(1<<k)-int(covered)
            for a in range(1,n//2+1):
                b=n-a
                z=saturated(k,a,b,covered)
                assert (z is not None)==(bounds(k,a,covered)[1]>=k*(1<<(k-2)))
                tested+=1
        for _ in range(100):
            a=rng.randrange(1,31);b=rng.randrange(a,401)
            k,A,B,tag=construct(a,b,covered)
            verify(k,A,B,a,b,covered)
            ku=unbalanced_k(a,b,covered)
            if ku>=max(a+1,4): assert k==ku
            tested+=1
    print('constructive checks',tested,'construction cases',counts)


def milp_check():
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    checked=0;gaps=[]
    for covered in (False,True):
        for k in range(1,5):
            W=list(range(int(covered),1<<k));n=len(W)
            bits=np.array([[(w>>i)&1 for w in W] for i in range(k)])
            A=np.vstack([np.r_[np.ones(n),np.zeros(n)],np.r_[np.zeros(n),np.ones(n)],np.column_stack([-bits,bits]),np.column_stack([np.eye(n),np.eye(n)])])
            for a in range(1,n//2+1):
                for b in range(a,n-a+1):
                    # exact feasibility of k words; no optimization objective
                    lo=np.r_[a,b,-np.ones(k),np.zeros(n)]
                    hi=np.r_[a,b,np.ones(k),np.ones(n)]
                    res=milp(c=np.zeros(2*n),integrality=np.ones(2*n),bounds=Bounds(0,1),constraints=LinearConstraint(A,lo,hi))
                    assert res.status in (0,2)
                    q=lower(a,b,covered)
                    if res.status==0: assert q<=k
                    if k>=q+1: assert res.status==0
                    if k==q and res.status==2: gaps.append((a,b,k,covered))
                    if a+b==n and k>=2:
                        assert (res.status==0)==(saturated(k,a,b,covered) is not None)
                    checked+=1
    print('MILP checks',checked,'genuine one-bit gaps',gaps)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--milp-check',action='store_true');args=ap.parse_args()
    selftest()
    if args.milp_check:milp_check()
