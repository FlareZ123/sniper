#!/usr/bin/env python3
"""Diagnostic for clique-core XP/ETH boundary.

Uses a generic exact minority-shore/deletion solver for symmetric clique-module
instances, rather than evaluating the predicted Clique reduction formula.
The generic solver is cross-checked against the separate exhaustive scramble
oracle on explicit small graphs. The reduction tests use compressed modules
so polynomially large cliques need not be materialized.
"""
from itertools import combinations
from collections import Counter
from dataclasses import dataclass
import argparse, json, random
from clique_majority_agent51 import oracle, subsets


@dataclass(frozen=True)
class Module:
    w: int
    mask: int        # neighbors among explicit core vertices
    others: bool     # adjacent to every interchangeable core vertex?
    count: int


@dataclass(frozen=True)
class Graph:
    explicit: int
    other: int
    modules: tuple

    @property
    def c(self):
        return self.explicit + self.other

    @property
    def n(self):
        return self.c + sum(x.w*x.count for x in self.modules)


def traces(g, k):
    for mask in range(1 << g.explicit):
        size = mask.bit_count()
        for a in range(min(g.other, g.c//2-size)+1):
            q = size+a
            if q*(g.c-q) < k:
                yield mask, a


def local_table(g, w, mask, others):
    # Compute independently by summing crossing edges for each possible
    # number of vertices of this clique module placed in the shore.
    degree = w.mask.bit_count() + (g.other if w.others else 0)
    t = (w.mask & mask).bit_count() + (others if w.others else 0)
    f = [x*(w.w-x) + x*(degree-t) + (w.w-x)*t for x in range(w.w+1)]
    return [min(f[x:]) for x in range(w.w+1)]


def conv(a, b, cap, inf):
    return [min([inf]+[a[j]+b[i-j] for j in range(i+1)
                       if j<len(a) and i-j<len(b)])
            for i in range(min(cap+1,len(a)+len(b)-1))]


def power(a, times, cap, inf):
    result=[0]
    while times:
        if times&1:
            result=conv(result,a,cap,inf)
        times//=2
        if times:
            a=conv(a,a,cap,inf)
    return result


def decide(g, k):
    if k <= 1:
        return True
    if k > g.n:
        return False
    if k <= g.c-1:
        return True
    assert max([0]+[w.w for w in g.modules]) <= (g.c+1)//2
    ms=g.modules
    table=[]
    forbidden=[0]*len(ms)
    for mask,a in traces(g,k):
        q=mask.bit_count()+a
        vals=[local_table(g,w,mask,a) for w in ms]
        base=q*(g.c-q)+sum(w.count*v[0] for w,v in zip(ms,vals))
        if base>=k:
            continue
        table.append((mask,a,base,vals))
        for i,v in enumerate(vals):
            for z,cost in enumerate(v):
                if base+cost-v[0]<k:
                    forbidden[i]=max(forbidden[i],z)
    # A deletion must leave each clique module with at most its maximum
    # forbidden cardinality, whether or not its surviving part meets R.
    h0=g.c+sum(w.count*(w.w-u) for w,u in zip(ms,forbidden))
    if h0<k:
        return False
    inf=10**100
    for mask,a,base,vals in table:
        for R in subsets(mask):
            for ra in range(a+1):
                r=R.bit_count()+ra
                if not r:
                    continue
                cap=k-1-h0+r
                if cap<0:
                    continue
                lim=k-1-base
                dp=[0]
                for w,u,v in zip(ms,forbidden,vals):
                    if not (R&w.mask or (w.others and ra)):
                        continue
                    # Retaining u-j vertices consumes this minimum cut
                    # capacity beyond the unrestricted module minimum.
                    local=[v[u-j]-v[0] for j in range(min(u,cap)+1)]
                    dp=conv(dp,power(local,w.count,cap,inf),cap,inf)
                    if min(dp)>lim:
                        break
                else:
                    if min(dp)<=lim:
                        return False
    return True


def expand(g):
    adj=[0]*g.n
    def edge(i,j):
        adj[i]|=1<<j; adj[j]|=1<<i
    for i,j in combinations(range(g.c),2): edge(i,j)
    pos=g.c
    for w in g.modules:
        neighbors=[i for i in range(g.explicit) if w.mask>>i&1]
        if w.others: neighbors.extend(range(g.explicit,g.c))
        for _ in range(w.count):
            for i,j in combinations(range(pos,pos+w.w),2): edge(i,j)
            for i in range(pos,pos+w.w):
                for j in neighbors: edge(i,j)
            pos+=w.w
    assert pos==g.n
    return adj


def reduction(m, edges, s, compact=False):
    assert 2<=s<=m
    m=max(m,s+2) # pad by isolated candidate vertices
    b=s+1
    # c=10m^3 is the simple uniform formula in the proof. A much smaller
    # c satisfying the exact same inequalities suffices for diagnostics.
    def params(c):
        d=c-m; k=1+s*(c-s)+b*s*(m-s); N=k-c+s-1
        return d,k,N
    def valid(c):
        d,k,N=params(c)
        return (b <= (c+1)//2 and c>=2*(s+1) and d>=1 and N>=2
                and k-1>=c and k+1<=b*d
                and s*(d+1)<k-1 and 2*b<k-1
                and (s+1)*(c-s-1)>=k+1
                and d-s>b*s*(m-s)
                and (s-1)*(c-s+1)+b*(s-1)*(m-1)<k+1
                and b+d<c and b+2<c)
    c=10*m**3
    assert valid(c)
    if compact:
        c=next(x for x in range(2*(s+1),c+1) if valid(x))
    d,k,N=params(c)
    deg=[0]*m
    groups=Counter()
    for i,j in edges:
        assert 0<=i<j<m
        groups[(b,(1<<i)|(1<<j),False)]+=1
        deg[i]+=1; deg[j]+=1
    for i in range(m):
        if m-1-deg[i]:
            groups[(b,(1<<i)|(1<<m),False)]+=m-1-deg[i]
    groups[(b,1<<m,True)]+=N
    g=Graph(m+1,d-1,tuple(Module(*w,count) for w,count in groups.items()))
    return g,k


def is_clique(m, edges, s):
    es=set(edges)
    return any(all((i,j) in es for i,j in combinations(Q,2))
               for Q in combinations(range(m),s))


def run(count):
    rng=random.Random(5120261203)
    stats=Counter()
    # General compressed solver independently checked on small graphs,
    # including nonuniform module sizes and interchangeable dummy cores.
    for _ in range(300):
        c=rng.randint(2,5); e=rng.randint(1,c); a=c-e
        n=c; groups=Counter()
        while n<10 and rng.random()<.82:
            w=rng.randint(1,min(10-n,(c+1)//2)); mask=rng.randrange(1<<e)
            other=bool(a and rng.randrange(2))
            if not (mask or other): mask=1<<rng.randrange(e)
            groups[(w,mask,other)]+=1; n+=w
        g=Graph(e,a,tuple(Module(*w,count) for w,count in groups.items()))
        adj=expand(g)
        for k in range(1,g.n+2):
            got=decide(g,k); want=oracle(adj,k)
            assert got==want,(g,k,got,want)
            stats['generic_thresholds']+=1
        stats['generic_graphs']+=1
    # All graphs through four vertices and randomized larger source graphs.
    cases=[]
    for m in range(2,5):
        pairs=list(combinations(range(m),2))
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            for s in range(2,m+1): cases.append((m,E,s))
    for _ in range(count):
        m=rng.randint(5,8); s=rng.randint(2,m)
        p=rng.choice([.2,.35,.5,.65,.8])
        E=[e for e in combinations(range(m),2) if rng.random()<p]
        cases.append((m,E,s))
    for i,(m,E,s) in enumerate(cases):
        g,k=reduction(m,E,s,compact=True)
        clique=is_clique(m,E,s)
        expected=[True,not clique,False]
        for l,want in zip((k-1,k,k+1),expected):
            got=decide(g,l)
            assert got==want,(m,E,s,l,k,got,want)
            stats['reduction_thresholds']+=1
        stats['clique_yes' if clique else 'clique_no']+=1
        stats['reduction_graphs']+=1
        stats['max_expanded_vertices']=max(stats['max_expanded_vertices'],g.n)
    print(json.dumps(stats,sort_keys=True))

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--random',type=int,default=200)
    run(p.parse_args().random)
