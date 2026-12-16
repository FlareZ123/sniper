#!/usr/bin/env python3
"""Exact rA-sA via congruence-residue unions of integer intervals.
No iteration over r-fold or s-fold compositions and no floating point.
The pivot is max(A)-min(A); for k>=2 the prefix dimension is k-2.
"""
from collections import defaultdict
from math import gcd
from random import Random
from dataclasses import dataclass
from typing import Dict, List, Tuple

Interval = Tuple[int, int]


def prefix_states(weights, r, s):
    """Yield (dot-product, used positive, used negative, nonzero prefix)."""
    def walk(i, p, n, val, nz):
        if i == len(weights):
            yield val, p, n, nz
            return
        for x in range(n-s, r-p+1):
            yield from walk(i+1, p+max(x, 0), n+max(-x, 0),
                            val+x*weights[i], nz or x != 0)
    yield from walk(0, 0, 0, 0, False)


def merge(intervals):
    out = []
    for lo, hi in sorted(intervals):
        if out and lo <= out[-1][1]+1:
            out[-1] = out[-1][0], max(out[-1][1], hi)
        else:
            out.append((lo, hi))
    return out


@dataclass
class ResidueIntervals:
    shift: int
    gcd_gap: int
    pivot: int
    fibers: Dict[int, List[Interval]]
    nonzero_relation: bool

    def cardinality(self):
        return sum(hi-lo+1 for intervals in self.fibers.values() for lo, hi in intervals)

    def contains(self, t):
        v = t-self.shift
        if v % self.gcd_gap:
            return False
        quot, residue = divmod(v//self.gcd_gap, self.pivot)
        return any(lo <= quot <= hi for lo, hi in self.fibers.get(residue, ()))

    def materialize(self):
        return {self.shift+self.gcd_gap*(residue+self.pivot*j)
                for residue, intervals in self.fibers.items()
                for lo, hi in intervals for j in range(lo, hi+1)}


def residue_intervals(A, r, s):
    A = tuple(sorted(set(A)))
    if len(A)<2 or r<0 or s<0:
        raise ValueError('need >=2 distinct integers and nonnegative fold counts')
    base=A[0]
    gaps=tuple(a-base for a in A[1:])
    d=gcd(*gaps)
    p=tuple(a//d for a in gaps)
    L=p[-1]
    fibers=defaultdict(list)
    nzrel=False
    for val,P,N,nz in prefix_states(p[:-1],r,s):
        lo=N-s
        hi=r-P
        q,residue=divmod(val,L)
        fibers[residue].append((q+lo,q+hi))
        if nz and residue==0 and lo<=-q<=hi:
            nzrel=True
    return ResidueIntervals((r-s)*base,d,L,{z:merge(a) for z,a in fibers.items()},nzrel)


def fold(A,h):
    out={0}
    for _ in range(h):
        out={x+a for x in out for a in A}
    return out


def compositions(h,k):
    if k==1:
        yield (h,)
    else:
        for a in range(h+1):
            for tail in compositions(h-a,k-1):
                yield (a,)+tail


def main():
    rng=Random(9026121106)
    comparisons=0
    nonzero=0
    membership=0
    for k in range(2,8):
        for _ in range(80):
            A=tuple(sorted(rng.sample(range(-25,40),k)))
            if rng.randrange(3)==0:
                A=tuple(3*a+7 for a in A)  # nonprimitive gaps and translation
            r=rng.randrange(0,7)
            s=rng.randrange(0,7)
            I=residue_intervals(A,r,s)
            truth={x-y for x in fold(A,r) for y in fold(A,s)}
            assert I.materialize()==truth,(A,r,s)
            assert I.cardinality()==len(truth),(A,r,s)
            for t in range(min(truth)-1,max(truth)+2):
                assert I.contains(t)==(t in truth),(A,r,s,t)
                membership+=1
            comparisons+=1
            h=rng.randrange(1,7)
            I=residue_intervals(A,h,h)
            vals=[sum(a*c for a,c in zip(A,x)) for x in compositions(h,k)]
            assert I.nonzero_relation==(len(vals)!=len(set(vals))),(A,h)
            nonzero+=1
    print(f'PASS {comparisons} mixed-sumset comparisons, {membership} membership checks, {nonzero} non-B_h comparisons')
    # Critical-size deterministic illustration; output interval-union count only.
    A=(3,10703,28729,91277)
    h=300
    print('critical illustration A=',A,'h=',h,'|hA|=',residue_intervals(A,h,0).cardinality(),
          '|hA-hA|=',residue_intervals(A,h,h).cardinality())

if __name__=='__main__':
    main()
