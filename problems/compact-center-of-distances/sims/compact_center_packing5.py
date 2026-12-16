#!/usr/bin/env python3
"""Exact rational diagnostics for Agent 5 compact-center packing.

The infinite compact construction and Lebesgue measure bound are analytic.
This program independently computes literal centers for finite interval inputs,
including singleton components and isolated central distances.
"""
from fractions import Fraction as Q
from itertools import combinations
import random


def merge_closed(xs):
    out = []
    for a,b in sorted(xs):
        assert a <= b
        if out and a <= out[-1][1]:
            out[-1] = (out[-1][0], max(out[-1][1],b))
        else:
            out.append((a,b))
    return out


def length(xs):
    return sum((b-a for a,b in merge_closed(xs)), Q(0))


def center(K):
    """All noncentral intervals via six strict affine inequalities."""
    K = merge_closed(K)
    n = len(K)
    assert n
    # holes: (left endpoint, right endpoint); None is the relevant infinity.
    H = [(None,K[0][0])] + [(K[i][1],K[i+1][0]) for i in range(n-1)] + [(K[-1][1],None)]
    bad = []
    for j,k in combinations(range(n+1),2):
        u,v = H[j]
        w,z = H[k]
        for l,r in K[j:k]:
            lo = max(Q(0),l-v,w-r,(w-v)/2)
            ups = []
            if z is not None:
                ups.append(z-l)
            if u is not None:
                ups.append(r-u)
            if u is not None and z is not None:
                ups.append((z-u)/2)
            hi = min(ups) if ups else None
            if hi is None or lo < hi:
                bad.append((lo,hi))
    # Strict overlap, not touching: a shared endpoint remains central.
    bad.sort(key=lambda t:t[0])
    merged=[]
    for a,b in bad:
        if merged and merged[-1][1] is None:
            break
        if merged and a < merged[-1][1]:
            olda,oldb=merged[-1]
            merged[-1]=(olda,None if b is None else max(oldb,b))
        else:
            merged.append((a,b))
    out=[]
    last=Q(0)
    for a,b in merged:
        assert last <= a
        out.append((last,a))
        if b is None:
            return out
        last=b
    raise AssertionError('missing unbounded noncentral component')


def select_free(forbidden,B):
    last=Q(0)
    for a,b in merge_closed(forbidden):
        if b<0:
            continue
        if a>B:
            break
        a=max(a,Q(0))
        b=min(b,B)
        if last<a:
            return (last+a)/2
        last=max(last,b)
    if last<B:
        return (last+B)/2
    raise AssertionError('placement interval covered')


def complement_holes(L,R,holes):
    out=[]
    p=L
    for a,b in sorted(holes):
        assert p <= a < b <= R
        out.append((p,a))
        p=b
    out.append((p,R))
    return out


def construct(C):
    C=merge_closed(C)
    assert C[0][0]==0
    M=C[-1][1]
    if M==0:
        return [(Q(0),Q(0))]
    gaps=sorted([(C[i][1],C[i+1][0]) for i in range(len(C)-1)], key=lambda t:t[0]-t[1])
    F=merge_closed([(2*a,2*b) for a,b in C]+[(-2*b,-2*a) for a,b in C])
    S=sum((length([(a-(r-l),b+(r-l)) for a,b in F]) for l,r in gaps),Q(0))
    B=4*S+4*M+1
    old=[]
    holes=[]
    for l,r in gaps:
        g=r-l
        m=(l+r)/2
        forbidden=[]
        for x,p,h in old: # prior anchor, positive gap midpoint, width
            assert h>=g
            for u in (x-p,x+p):
                forbidden.append((u-h/2,u+h/2)) # new anchor outside old hole
                for v in (-m,m):
                    forbidden.extend((u+a-h-v,u+b+h-v) for a,b in F)
            for v in (-m,m):
                forbidden.append((x-v-g/2,x-v+g/2))
        x=select_free(forbidden,B)
        old.append((x,m,g))
        holes.extend([(x-r,x-l),(x+l,x+r)])
    L=-3*M-1
    R=B+3*M+1
    K0=complement_holes(L,R,holes)
    K0=[(a-L,b-L) for a,b in K0]
    D=max(R-L,2*M)
    A=3*D+M
    K=K0+[(k*A,k*A+2*M) for k in (1,3,7)]
    return K


def clip(K,T):
    return [(a,min(b,T)) for a,b in K if a<=T]


def lower_example(h):
    eps=Q(1,16)
    p=[Q(2**i) for i in range(h)]
    T=Q(2**h)
    B=4*T
    K=complement_holes(-B,B,[(x-eps,x+eps) for x in p])
    bad=sorted(((b-a)/2-eps,(b-a)/2+eps) for a,b in combinations(p,2))
    expected=[]
    last=Q(0)
    for a,b in bad:
        assert last<a
        expected.append((last,a))
        last=b
    expected.append((last,T))
    actual=clip(center(K),T)
    assert actual==expected,(h,actual,expected)
    return len(actual)


def main():
    rng=random.Random(341205)
    ncases=0
    for n in range(1,13):
        for _ in range(20):
            points=sorted(set([0]+[rng.randrange(1,65) for _ in range(2*n)]))
            C=[(Q(points[0]),Q(0))]
            for j in range(1,len(points),2):
                a=Q(points[j]); b=Q(points[j+1]) if j+1<len(points) and rng.randrange(3) else a
                C.append((a,b))
            # Include positive initial intervals in some tests.
            if len(C)>1 and rng.randrange(2):
                C[0]=(Q(0),C[1][0]/2)
            C=merge_closed(C)
            K=construct(C)
            assert center(K)==C,(C,center(K))
            ncases+=1
    for h in range(15):
        assert lower_example(h)==h*(h-1)//2+1
    print(f'PASS: {ncases} finite target realizations and 15 sharp-order interval examples (exact Fraction).')

if __name__=='__main__':
    main()
