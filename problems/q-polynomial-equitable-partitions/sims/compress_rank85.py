#!/usr/bin/env python3
"""Independent exact rank-word test for the retained-rank theorem.
No Z3 or numeric-prime restriction. Cells are (p-rank, thin-mask).
The proof, not this finite test, covers arbitrary a and all first supports.
"""
from itertools import product
from collections import deque
from random import Random
import argparse

def thin_sums(u, v):
    # The xor bits must survive; any subset of the common bits survives.
    x, common = u ^ v, u & v
    s = common
    while True:
        yield x | s
        if not s: break
        s = (s - 1) & common

def rank_sums(x, y):
    return range(x+1) if x == y else (max(x,y),)

def sums(u, v):
    j, m = u; k, n = v
    return product(rank_sums(j,k), thin_sums(m,n))

def distances(a, bits, first):
    # BFS on the exact orbit addition graph; no retained-rank assumptions.
    dist = {(0,0):0}
    q = deque([(0,0)])
    while q:
        u=q.popleft()
        for v in first:
            for m in sums(u,v):
                if m not in dist:
                    dist[m] = dist[u]+1
                    q.append(m)
    return dist

def retain(a, bits, first):
    ranks={0,a}
    rows=[set() for _ in range(a+1)]
    for j,m in first: rows[j].add(m)
    for m in range(1<<bits):
        js=[j for j in range(a+1) if m in rows[j]]
        if js: ranks.add(min(js))
    last={}
    for j in range(1,a+1):
        for u in rows[j]:
            for v in rows[j]:
                for h in thin_sums(u,v): last[h]=j
    ranks.update(last.values())
    return ranks

def check(a,bits,first,extra=()):
    # Additional ranks represent arbitrary residue/grade witnesses.
    ranks=sorted(retain(a,bits,first)|set(extra))
    mp={j:i for i,j in enumerate(ranks)}
    fc={(mp[j],m) for j,m in first if j in mp}
    old=distances(a,bits,first); new=distances(len(ranks)-1,bits,fc)
    for i,j in enumerate(ranks):
        for m in range(1<<bits):
            assert new.get((i,m))==old.get((j,m)),(a,bits,first,ranks,j,m,old.get((j,m)),new.get((i,m)))
    return len(ranks),len(new)

def main():
    p=argparse.ArgumentParser();p.add_argument('--random',type=int,default=200);p.add_argument('--seed',type=int,default=850061);args=p.parse_args()
    count=cells=0
    for a,bits in ((1,1),(2,1),(3,1),(2,2),(4,1)):
        universe=[(j,m) for j in range(a+1) for m in range(1<<bits) if (j,m)!=(0,0)]
        for s in range(1<<len(universe)):
            first={v for i,v in enumerate(universe) if s>>i&1}
            # Even disconnected sheets and missing unit witnesses are tested.
            k,c=check(a,bits,first);count+=1;cells+=c
            # Extra witnesses may include ANY rank, not just extrema.
            for j in range(1,a):
                k,c=check(a,bits,first,(j,));count+=1;cells+=c
        print('exhaustive',a,bits,'supports',1<<len(universe),flush=True)
    rng=Random(args.seed)
    for _ in range(args.random):
        a=rng.randrange(4,21);bits=rng.randrange(1,4)
        universe=[(j,m) for j in range(a+1) for m in range(1<<bits) if (j,m)!=(0,0)]
        first=set(rng.sample(universe,rng.randrange(len(universe)+1)))
        extra=rng.sample(range(1,a),rng.randrange(a))
        k,c=check(a,bits,first,extra);count+=1;cells+=c
    print('PASS',count,'compressed comparisons;',cells,'reachable cells; seed',args.seed)

if __name__=='__main__':main()
