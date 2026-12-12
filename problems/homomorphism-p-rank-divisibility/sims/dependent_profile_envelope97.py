#!/usr/bin/env python3
"""Exact finite action-profile envelopes for binary sign support rank <= 4.

Input maps (odd prime, character bitmask) to source primary cyclic heights.
No external libraries. Enumerates only positive equivariant epimorphism labels,
not all subspaces of target sign torus. All arithmetic exact.
"""
from collections import defaultdict
from itertools import product
from functools import lru_cache
from math import comb
import argparse
import json


def v2(x):
    if x <= 0:
        raise ValueError('valuation requires positive integer')
    return (x & -x).bit_length() - 1


def rref(vectors):
    """Unique binary reduced basis, in descending pivot order."""
    b = {}
    for x in vectors:
        while x:
            p = x.bit_length() - 1
            if p in b:
                x ^= b[p]
            else:
                for q in list(b):
                    if b[q] >> p & 1:
                        b[q] ^= x
                b[p] = x
                break
    # The insertion order need not have eliminated lower old pivots in a new
    # vector. Finish reduction from low to high.
    for p in sorted(b):
        for q in b:
            if q > p and (b[q] >> p & 1):
                b[q] ^= b[p]
    return tuple(b[p] for p in sorted(b, reverse=True))


def in_span(x, basis):
    for a in basis:
        if x >> (a.bit_length()-1) & 1:
            x ^= a
    return x == 0


@lru_cache(None)
def epi(ell, source_heights, target_heights):
    """Surjections of primary abelian groups: exact nested row count."""
    total = sum(min(g,h) for g in source_heights for h in target_heights)
    M = [sum(g >= h for g in source_heights) for h in target_heights]
    if any(m <= i for i,m in enumerate(M)):
        return 0
    z = ell ** (total - sum(M))
    for i,m in enumerate(M):
        z *= ell**m - ell**i
    return z


def quotient_shapes(source):
    """All partitions componentwise dominated by source descending heights."""
    source = tuple(sorted(source, reverse=True))
    def walk(i, cap, prefix):
        yield tuple(prefix)
        if i < len(source):
            for h in range(1, min(cap, source[i])+1):
                yield from walk(i+1, h, prefix+[h])
    yield from walk(0, source[0] if source else 0, [])


def source_moment_basis(source):
    v = []
    for ell in sorted({p for p,f in source}):
        if ell % 4 != 3:
            continue
        for h in range(1, 1 + max((max(g) for (p,f),g in source.items() if p==ell),default=0)):
            x=0
            for (p,f),g in source.items():
                if p == ell and sum(a>=h for a in g)%2:
                    x ^= f
            v.append(x)
    return rref(v)


def exact_profiles(source, d, max_assignments=20_000_000):
    source = {key: tuple(sorted(g,reverse=True)) for key,g in source.items() if g}
    support = rref(f for p,f in source if f)
    if len(support)>4 or any(f<0 or f >= 1<<d for p,f in source):
        raise ValueError('requires sign support rank <=4 and valid characters')
    n,c=1<<d,comb(d,2)
    primes=sorted({p for p,f in source})
    shapes=[list(quotient_shapes([g for (p,f),gs in source.items() if p==ell for g in gs])) for ell in primes]
    # The normalized pair (b,Q) denotes min(r,r-floor((r+Q)/n)+b).
    lo=(c,0); hi=(c,0); lo_record=None; hi_record=None
    count=0; shapes_seen=0; profiles_seen=0
    def normalize(b,Q):
        q,s=divmod(Q,n)
        return b-q,s
    def key(pair): return pair[0],-pair[1]
    for shape in product(*shapes):
        slots=tuple((ell,h) for ell,gs in zip(primes,shape) for h in gs)
        k=len(slots)
        if k<3:continue
        choices=[tuple(f for (p,f),gs in source.items() if p==ell and max(gs)>=h) for ell,h in slots]
        if any(not a for a in choices):continue
        shapes_seen+=1
        totals=defaultdict(int)
        labels={}
        for fs in product(*choices):
            count+=1
            if count>max_assignments:
                raise RuntimeError('exact assignment budget exceeded; no classification asserted')
            # Columns are vectors in the coordinate sign torus. Positive labels
            # necessarily lie in the original support, even when d is larger.
            A=rref(sum(((f>>i)&1)<<t for t,f in enumerate(fs)) for i in range(d))
            j=len(A)
            if j<3:continue
            groups=defaultdict(list)
            for (ell,h),f in zip(slots,fs):groups[ell,f].append(h)
            e=1
            for (ell,f),gs in groups.items():
                e*=epi(ell,source[ell,f],tuple(sorted(gs,reverse=True)))
                if not e:break
            if e:
                totals[A]+=e; labels[A]=fs
        for A,e in totals.items():
            j=len(A);m=k-j
            fs=labels[A]
            b=c-comb(j,2)+v2(e)-m
            paired=any(slots[i]==slots[t] and fs[i]!=fs[t] and in_span((1<<i)|(1<<t),A)
                       for i in range(k) for t in range(i))
            Q=(1<<(d-j+2))+j-4 if paired else (1<<(d-j+1))+j-2
            pair=normalize(b,Q-m)
            rec=dict(slots=slots,rank=j,k=k,surplus=m,b=b,Q=Q,shift=Q-m,
                     paired=paired,normalized=pair,E=e,E_v2=v2(e),A_basis=A,example_labels=fs)
            profiles_seen+=1
            if key(pair)<key(lo):lo,lo_record=pair,rec
            if k==j and key(pair)<key(hi):hi,hi_record=pair,rec
    return dict(d=d,support_rank=len(support),moment_rank=len(source_moment_basis(source)),
                lower=lo,upper=hi,exact=lo==hi,lower_witness_profile=lo_record,
                upper_witness_profile=hi_record,assignments=count,quotient_shapes=shapes_seen,
                positive_action_profiles=profiles_seen)


def examples():
    return {
        'three_distinct_tags':{(3,1):(1,),(7,2):(1,),(11,4):(1,)},
        'rank3_moment2_trivial_symmetry':{(3,1):(1,),(7,2):(1,),(11,4):(1,),
            (11,5):(1,),(19,5):(1,),(19,6):(1,)},
        'rank4_moment4':{(3,1):(1,),(7,2):(1,),(11,4):(1,),(19,8):(1,)},
        'asymmetric_rank4_moment3':{**{(3,f):(1,) for f in (1,3,5,7)},
            (11,2):(1,),(19,4):(1,),(43,8):(1,)},
        'four_independent_two_equal_prime':{(3,1):(1,),(3,2):(1,),
            (7,4):(1,),(11,8):(1,)},
        'nonuniform_rank3_full_moments':{(3,1):(1,),(3,2):(2,),(3,4):(3,)},
        'rank3_even_symmetry':{(3,1):(1,2),(3,2):(1,2),(7,4):(1,)},
        'rank4_dependent_weighted':{(3,1):(1,),(3,2):(1,),(3,3):(1,),
            (7,4):(1,),(11,8):(1,)},
    }


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--d',type=int,default=4)
    ap.add_argument('--example',default='all');ap.add_argument('--max-assignments',type=int,default=20000000)
    args=ap.parse_args()
    for name,N in examples().items():
        if args.example not in ('all',name):continue
        if max(f for _,f in N)>=1<<args.d:continue
        print(name,json.dumps(exact_profiles(N,args.d,args.max_assignments),sort_keys=True),flush=True)
