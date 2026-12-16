#!/usr/bin/env python3
"""Independent exact small-instance check of the port-clique-minor theorem.
All internal edges have multiplicity M, and tested k <= M. Thus only
union-of-bags cuts can be cheap; the oracle enumerates their orientations
and actual vertex-deletion components, without a tree-decomposition argument.
"""
from itertools import combinations
from functools import lru_cache
from random import Random
import json


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length()-1
        x ^= y


def components(adj, mask):
    while mask:
        reached = frontier = mask & -mask
        while frontier:
            neighbours = 0
            for u in bits(frontier):
                neighbours |= adj[u]
            frontier = neighbours & mask & ~reached
            reached |= frontier
        yield reached
        mask ^= reached


def line_width(edges):
    m = len(edges)
    if not m:
        return 0
    adj = tuple(sum(1 << j for j,e in enumerate(edges) if i != j and set(e) & set(f)) for i,f in enumerate(edges))
    # Exact independent elimination recurrence: fill the neighbours of the
    # eliminated vertex, then minimize the maximum degree at elimination.
    @lru_cache(None)
    def solve(a, rem):
        if not rem:
            return 0
        best = rem.bit_count()-1
        for i in bits(rem):
            nbr = a[i] & rem
            d = nbr.bit_count()
            if d >= best:
                continue
            b = list(a)
            b[i] = 0
            for j in bits(nbr):
                b[j] = (b[j] | nbr) & ~(1 << j) & ~(1 << i)
            best = min(best, max(d, solve(tuple(b), rem ^ (1 << i))))
        return best
    return 1+solve(adj, (1<<m)-1)


def make(n, edges, subdiv=False, rng=None):
    bags = [[] for _ in range(n)]
    actual = []
    owners = []
    def vertex(i):
        v = len(owners); owners.append(i); bags[i].append(v); return v
    for u,v in edges:
        a,b = vertex(u),vertex(v)
        actual.append((a,b))
    for i,bag in enumerate(bags):
        if not bag:
            vertex(i)
        original = list(bag)
        pairs = list(combinations(original,2))
        for a,b in pairs:
            if subdiv and (a,b) == pairs[0]:
                c = vertex(i)
                actual.extend([(a,c),(c,b)])
            else:
                actual.append((a,b))
    adj = [0]*len(owners)
    for a,b in actual:
        adj[a] |= 1<<b; adj[b] |= 1<<a
    return adj,owners,bags


def oracle(n, edges, adj, owners, k):
    N = len(adj)
    if N < k: return False
    allq=(1<<n)-1
    cuts=[]
    # All union-of-bags cuts, including disconnected shores. Root at 0.
    for s in range(1, allq):
        if s & 1 and sum(bool(s & (1<<u)) != bool(s & (1<<v)) for u,v in edges) < k:
            cuts.append(s)
    # Enumerate orientation possibilities as a single bitset. Test the
    # component criterion for every size-(k-1) actual vertex deletion.
    count=1<<len(cuts)
    possible=(1<<count)-1
    select=[]
    for i in range(len(cuts)):
        run=1<<i
        # orientation index bit i = 1 chooses the root-containing shore.
        select.append(sum(((1<<run)-1)<<j for j in range(run,count,2*run)))
    @lru_cache(None)
    def permits(qmask):
        p=(1<<count)-1
        for i,s in enumerate(cuts):
            if qmask & ~s == 0: p &= select[i]
            elif qmask & s == 0: p &= ~select[i]
        return p
    allv=(1<<N)-1
    seen=set()
    for hs in combinations(range(N), k-1):
        rem=allv ^ sum(1<<v for v in hs)
        qparts=[]
        for c in components(adj,rem):
            qmask=0
            for v in bits(c): qmask |= 1<<owners[v]
            qparts.append(qmask)
        profile=tuple(sorted(set(qparts)))
        if profile in seen: continue
        seen.add(profile)
        ok=0
        for s in profile: ok |= permits(s)
        possible &= ok
        if not possible: return False
    return bool(possible)


def connected(n,edges):
    a=[0]*n
    for u,v in edges: a[u]|=1<<v; a[v]|=1<<u
    return len(list(components(a,(1<<n)-1)))==1


def main():
    rng=Random(43)
    graphs=[]
    for n in range(2,5):
        pairs=list(combinations(range(n),2))
        for m in range(1,1<<len(pairs)):
            e=[pairs[i] for i in bits(m)]
            if connected(n,e): graphs.append((n,e))
    for _ in range(45):
        n=5
        e=[(rng.randrange(v),v) for v in range(1,n)]
        for _ in range(rng.randrange(4)):
            e.append(tuple(sorted(rng.sample(range(n),2))))
        graphs.append((n,e))
    stats={'quotients':len(graphs),'instances':0,'threshold_checks':0,'nonclique_models':0,'global_linewidth_strictly_dominates_bags':0,'yes':0,'no':0}
    for n,edges in graphs:
        w=line_width(edges)
        for subdiv in (False,True):
            adj,owners,bags=make(n,edges,subdiv)
            b=max(map(len,bags)); target=max(w,b)
            if len(adj)>21: continue
            stats['instances']+=1
            stats['nonclique_models']+=subdiv
            stats['global_linewidth_strictly_dominates_bags']+=w>b
            for k in sorted({max(1,target-1),target,target+1}):
                got=oracle(n,edges,adj,owners,k)
                want=k<=target
                assert got==want,(n,edges,subdiv,k,w,b,got,want)
                stats['threshold_checks']+=1
                stats['yes' if got else 'no']+=1
    # K4 has line width 5; every bag has a nonclique rooted K3 model of size 4.
    e=list(combinations(range(4),2)); a,o,b=make(4,e,True)
    assert line_width(e)==5 and max(map(len,b))==4
    assert oracle(4,e,a,o,5) and not oracle(4,e,a,o,6)
    print(json.dumps(stats,sort_keys=True))

if __name__=='__main__': main()
