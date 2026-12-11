#!/usr/bin/env python3
"""Exact degree-two-root, two-layer-prefix forest cap for bipartite gpn.
All arithmetic integer. See prefix-forest-agent27.md for proof/limitations.
No fixed color-class budgets: the cap is valid for both orientations.
"""
from functools import lru_cache
from itertools import product
import argparse

@lru_cache(None)
def partitions(m, k, hi=None):
    """All nonincreasing positive k-tuples of sum m, entries <= hi."""
    if k == 0:
        return ((),) if m == 0 else ()
    if m < k:
        return ()
    if hi is None:
        hi = m
    if m > hi*k:
        return ()
    lo = (m+k-1)//k
    return tuple((w,)+tail for w in range(lo, min(hi,m-k+1)+1)
                 for tail in partitions(m-w,k-1,w))


def pref(w):
    p=1
    z=[]
    for x in w:
        p*=x
        z.append(p)
    return tuple(z)


@lru_cache(None)
def tails(m,k):
    """Cumulative prefix-product vectors; no floating point or pruning."""
    out=[]
    for w in partitions(m,k):
        a=[0]
        for p in pref(w):
            a.append(a[-1]+p)
        out.append(tuple(a))
    return tuple(out)


def prefix_base(a,b,c):
    return 4+2*(a+b+c)+a*b


def single_coeff(h,D,past):
    # root endpoint + opposite L1; opposite L2 and earlier opposite suffix
    # endpoints are supplied separately by the caller.
    return tuple(1+(j<=D-1)+sum(x for i,x in past if i+j<=D)
                 for j in range(h,D+1))


@lru_cache(None)
def one_chain(m,h,D,extra):
    """Maximum weighted cumulative products over all tail width profiles.
    extra[d-1] = total eligible opposite endpoint mass at depth d.
    Both root endpoint and diameter filter are explicit.
    """
    k=D-h+1
    if m<k:
        return -1
    return max(v[-1]+sum(x*v[max(0,min(k,D-d-h+1))]
                        for d,x in enumerate(extra,1)) for v in tails(m,k))


@lru_cache(None)
def tail_plain(m,k):
    return max(v[-1] for v in tails(m,k))


def cap(n,D,a,b,c):
    """Root x has two neighbors; layer 2 has a,b,c supports 1,2,12.
    Exact maximum of the diameter-filtered support-forest relaxation.
    """
    assert D>=4 and a>=0 and b>=0 and c>=0 and a+b+c>0
    B=n-3-a-b-c
    if B<D-2:
        return -1
    root=prefix_base(a,b,c)
    # Single branch from the first suffix layer: all mixed or both-side
    # supports have no compatible prefix endpoints; single-side supports do.
    best=(a+b+2*c)*tail_plain(B,D-2)
    if a:
        best=max(best,a*one_chain(B,3,D,(1,b)))
    if b:
        best=max(best,b*one_chain(B,3,D,(1,a)))
    if not a or not b:
        return root+best
    # Two branches survive e early layers, then one branch begins at h.
    # h can be 3 (e=0), but then the above options already cover it.
    for h in range(4,D//2+2):
        e=h-3
        L=D-h+1
        for m1 in range(e,B-e-L+1):
            for m2 in range(e,B-m1-L+1):
                rem=B-m1-m2
                u=tail_plain(rem,L)
                for w1 in partitions(m1,e):
                    P=pref(w1); sp=sum(P); p=P[-1]
                    for w2 in partitions(m2,e):
                        Q=pref(w2); sq=sum(Q); q=Q[-1]
                        old=2*a*sp+2*b*sq+a*b*(sp+sq+sp*sq)
                        # Merge both, or let precisely one die. In all three
                        # cases the single surviving label stays constant.
                        best=max(best,old+(a*p+b*q)*u)
                        best=max(best,old+a*p*one_chain(rem,h,D,(1,b)+tuple(b*x for x in Q)))
                        best=max(best,old+b*q*one_chain(rem,h,D,(1,a)+tuple(a*x for x in P)))
    return root+best


def K(n):
    k=(n-(6,10,8)[n%3])//3
    return ((121,529,253)[n%3]*3**k+66*k+(-9,31,11)[n%3])//4


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,nargs='+',default=list(range(35,40)))
    ap.add_argument('--D',type=int,nargs='+',default=[13,14])
    ap.add_argument('--max-layer2',type=int,default=5)
    args=ap.parse_args()
    for n,D in product(args.n,args.D):
        gap=K(n)-K(n-1)
        print('ORDER',n,'DIAM',D,'GAP',gap,flush=True)
        for b in range(1,min(args.max_layer2,n-D-1)+1):
            rows=[]
            for a in range(b+1):
                for bb in range(a,b-a+1): # canonical swap of the two L1 neighbors
                    c=b-a-bb
                    J=cap(n,D,a,bb,c)
                    rows.append((J,a,bb,c))
                    print('PREFIX',a,bb,c,'CAP',J,'EXCLUDED',int(J<gap),flush=True)
            print('LAYER2',b,'CASES',len(rows),'EXCLUDED',sum(x[0]<gap for x in rows),
                  'MAX',max(x[0] for x in rows),flush=True)
        # Bounded cache: history-dependent tail coefficients grow with n.
        one_chain.cache_clear()

if __name__=='__main__':
    main()
