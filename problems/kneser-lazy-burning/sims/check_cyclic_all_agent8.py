#!/usr/bin/env python3
"""Finite diagnostics for the analytic all-parameter cyclic seed proof.

Checks actual partitions and all decreasing-measure/halving witnesses in the
relabelled cycle, not closure inference from the claimed time bounds.
"""
from collections import Counter
from itertools import combinations
from math import comb
from random import Random
import argparse


def diagnostics(r, k, sample=None, rng=None):
    q, m = r-1, r*k-1
    universe = set(range(m))
    interval = {i: {(r*(i+j)) % m for j in range(k)} for i in range(m)}
    seedsets = {frozenset(s) for s in interval.values()}

    def coefficients(a):
        return [sum((t-h) % m in a for h in range(r))-1 for t in range(m)]

    def measure(a):
        c = coefficients(a)
        n = c.count(-1)
        p = sum(max(x,0) for x in c)
        return n, p, c

    def empty_starts(a):
        return {s for s in universe if all((s+j)%m not in a for j in range(r))}

    def split(c, seam, has_z):
        d = c[seam:]+c[:seam]
        w = [set(d[i::q]) for i in range(q)]
        assert set.union(*w) == set(c) and sum(map(len,w)) == len(c)
        assert list(map(len,w)) == ([k]*q if has_z else [k]*(q-1)+[k-1])
        return w, d

    def histogram(d, e):
        out = [0]*q
        for i,x in enumerate(d):
            if x in e: out[i%q]+=1
        return out

    def verify_coloring(c, seam, has_z, e):
        w,d=split(c,seam,has_z)
        h=histogram(d,e)
        np=[measure(x)[:2] for x in w]
        for n,p in np: assert n>=0 and p>=0
        if has_z:
            assert all(p == d for (_,p),d in zip(np,h))
        else:
            boundary=(c[seam]-c[(seam-1)%len(c)])%m>1
            assert all(p<=d+(1 if boundary else 2) for (_,p),d in zip(np[:-1],h[:-1]))
            assert np[-1][1] <= h[-1]
        return w,h,np

    def subsets(size):
        if sample is None or sample >= comb(m,size):
            return (set(s) for s in combinations(range(m),size))
        return (set(rng.sample(range(m),size)) for _ in range(sample))

    counts=Counter()
    for a in subsets(k-1):
        n,p,co=measure(a)
        assert sum(co)==-q and p==n-q
        c=sorted(universe-a); e=empty_starts(a)
        w,h,np=verify_coloring(c,0,True,e)
        assert sum(h)==n and all(nn<=p and nn<=k-1 for nn,_ in np)
        counts['z']+=1

    for a in subsets(k):
        n,p,co=measure(a)
        assert sum(co)==1 and p==n+1
        # Incidence identity in original labels, transformed to current labels.
        reconstruct=Counter()
        for t,coeff in enumerate(co):
            if coeff:
                for x in interval[(k*t)%m]: reconstruct[x]+=coeff
        assert all(reconstruct[x]==int(x in a) for x in universe)
        c=sorted(universe-a); e=empty_starts(a)
        boundary=[s for s in range(len(c)) if (c[s]-c[(s-1)%len(c)])%m>1]
        assert boundary and len(e)==n
        w,h,np=verify_coloring(c,boundary[0],False,e)
        assert max(h)<=k-1 and all(nn<=k-1 for nn,_ in np[:-1]) and np[-1][1]<=k-1
        if n==0:
            assert frozenset(a) in seedsets
        elif n==1:
            positive=[i for i,x in enumerate(co) if x>0]
            assert len(positive)==2 and all(co[i]==1 for i in positive)
            t=next((x for x in positive if (x+1)%m in positive),None)
            if t is not None:
                i=(k*t)%m;j=(k*(t+1))%m;w0=(k*co.index(-1))%m
                assert not interval[i]&interval[j]
                assert not a&interval[w0] and a|interval[w0]==interval[i]|interval[j]
                counts['N1A']+=1
            else:
                s=next(iter(e)); seam=c.index((s+1)%m)
                w,h,np=verify_coloring(c,seam,False,e)
                assert np[-1][1]==0
                for b,(nn,pp) in zip(w[:-1],np[:-1]):
                    assert nn<=1
                    if nn==1:
                        cp=coefficients(b);pos=[i for i,x in enumerate(cp) if x>0]
                        assert len(pos)==2 and all(cp[i]==1 for i in pos)
                        assert any((i+1)%m in pos for i in pos)
                counts['N1B']+=1
        else:
            seam=next(s for s in boundary if max(histogram(c[s:]+c[:s],e))<=(n+1)//2)
            w,h,np=verify_coloring(c,seam,False,e)
            assert all(nn<=(n+1)//2 for nn,_ in np[:-1]) and np[-1][1]<=(n+1)//2
            counts['halving']+=1
        counts['rim']+=1
    return counts


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--large',action='store_true');args=ap.parse_args()
    rng=Random(9021)
    cases=[(r,k,None) for r in range(3,8) for k in range(2,5) if comb(r*k,k)<10000]
    cases += [(3,5,None),(3,6,None),(4,5,1000),(5,5,1000),(7,8,1000),(12,7,500)]
    if args.large: cases += [(3,7,None),(4,6,None),(15,15,2000),(30,10,2000)]
    total=Counter()
    for r,k,s in cases:
        count=diagnostics(r,k,s,rng); total.update(count)
        print(r,k,'exhaustive' if s is None else f'{s} samples/class',dict(count),flush=True)
    print('TOTAL',dict(total),flush=True)

if __name__=='__main__':main()
