#!/usr/bin/env python3
"""Direct exact regression for two-sided forced-guard compensation.
Uses only the exact residual gamma solver from bipartite-fixed-budget-check-agent29.py;
the expected interface value is separately computed by exhaustive type subsets.
"""
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
import random

spec = spec_from_file_location('direct_gamma', Path(__file__).with_name('bipartite-fixed-budget-check-agent29.py'))
mod = module_from_spec(spec)
spec.loader.exec_module(mod)
exact_gamma = mod.exact_gamma


def build(choices, demand_counts, K, p=None):
    p = K+1 if p is None else p
    assert p >= K+1
    adj = []
    def new(count):
        start = len(adj)
        adj.extend([0]*count)
        return list(range(start,start+count))
    def link(A,B):
        for u in A:
            for v in B:
                adj[u] |= 1<<v
                adj[v] |= 1<<u
    types = [new(copies) for copies,_ in choices]
    demands = [new(c) for c in demand_counts]
    M = sum(map(len,types)); N=sum(map(len,demands))
    q = M+N+2*p+3
    left,right = new(q),new(q)
    link([v for vs in types for v in vs],right)
    for vs,(_,inc) in zip(types,choices):
        for j in inc: link(vs,demands[j])
    blocks=[]
    for own,other in [(left,right),(right,left)]:
        for g in own:
            d,a = new(p),new(p)
            link([g],d)
            link(a,d)
            link(a,other)
            blocks.append((g,d,a))
    return adj, types, demands, blocks, q


def expected(choices,types,demands,deleted,q):
    avail=[i for i,vs in enumerate(types) if any(v not in deleted for v in vs)]
    r=[sum(v not in deleted for v in vs) for vs in demands]
    best=sum(r)
    for mask in range(1<<len(avail)):
        cov=set()
        for j,i in enumerate(avail):
            if mask>>j&1: cov.update(choices[i][1])
        best=min(best,mask.bit_count()+sum(c for j,c in enumerate(r) if j not in cov))
    return 2*q+best


def run():
    rng=random.Random(29)
    checked=0
    for K in (1,2,3,4,5):
        for mode in ('protected','fragile'):
            p=K+2
            choices=[(p,{0,1}),(p,{1,2}),(1 if mode=='fragile' else p,{0,2})]
            counts=[K+1,K+2,K+1]
            adj,types,demands,blocks,q=build(choices,counts,K,p)
            n=len(adj); full=(1<<n)-1
            cases={()}
            # Both orientations, including deletion of guard and its own replacements.
            for b,d,a in (blocks[0],blocks[q]):
                for r in range(1,K+1):
                    for extra in range(r):
                        S=(b,*d[:extra],*a[:r-1-extra]);cases.add(tuple(sorted(S)))
                cases.add(tuple(d[:K])); cases.add(tuple(a[:K]))
            for r in range(1,K+1):
                cases.add(tuple(sorted(b for b,_,_ in blocks[:r])))
                cases.add(tuple(sorted(b for b,_,_ in blocks[::q][:r])))
            if mode=='fragile':
                cases.add(tuple(types[2]))
            for r in range(1,K+1):
                for _ in range(12): cases.add(tuple(sorted(rng.sample(range(n),r))))
            for S in sorted(cases):
                deleted=set(S)
                got=exact_gamma(adj,full^sum(1<<v for v in S))
                want=expected(choices,types,demands,deleted,q)
                assert got==want,(K,mode,S,got,want)
            checked+=len(cases)
            print(f'PASS K={K} p={p} {mode} n={n} cases={len(cases)}',flush=True)
    print(f'PASS {checked} exact residual cases across 10 graphs',flush=True)


if __name__=='__main__': run()
