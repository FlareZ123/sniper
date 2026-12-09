#!/usr/bin/env python3
"""Exact weighted List-3 counting by guarded interval pivots; self-test with --test."""
from collections import defaultdict
from itertools import product
import random
import sys


def prepare(adj):
    n = len(adj)
    reach = [max({i} | set(adj[i])) for i in range(n)]
    plans = {}
    cost = {}
    for size in range(1, n+1):
        for a in range(n-size+1):
            b = a+size-1
            v = frozenset(i for i in range(a,b+1) if reach[i] <= b)
            if not v:
                plans[a,b] = ('empty',)
                cost[a,b] = 0
                continue
            best = None
            def offer(value, plan):
                nonlocal best
                if best is None or value < best[0]:
                    best = value, plan
            for j in range(a,b):
                if all(reach[i] <= j for i in v if i <= j):
                    offer(1+cost.get((a,j),0)+cost.get((j+1,b),0), ('cut',j))
            for j in sorted(v):
                x = frozenset(i for i in v if i < j <= reach[i])
                if not x <= adj[j]:
                    continue
                rest = v-x-{j}
                seen = {}
                groups = defaultdict(list)
                odd = False
                for i in sorted(x):
                    if i in seen: continue
                    seen[i] = 0
                    stack = [i]
                    sides = [[],[]]
                    while stack:
                        u = stack.pop()
                        sides[seen[u]].append(u)
                        for w in adj[u] & x:
                            if w not in seen:
                                seen[w] = 1-seen[u]
                                stack.append(w)
                            elif seen[w] == seen[u]: odd = True
                    fp = [tuple(sorted(set().union(*(adj[u] for u in side)) & rest))
                          for side in sides]
                    if fp[0] > fp[1]:
                        fp.reverse(); sides.reverse()
                    groups[tuple(fp)].append(tuple(tuple(s) for s in sides))
                if odd:
                    offer(1, ('zero',)); continue
                branch = 3
                for (p,q), comps in groups.items():
                    if p != q: branch *= 2 if len(comps)==1 else 3
                value = branch*(1+cost.get((a,j-1),0)+cost.get((j+1,b),0))
                offer(value, ('pivot',j, tuple(groups.items()), tuple(adj[j] & rest)))
            assert best is not None # first vertex of v is a guard
            cost[a,b], plans[a,b] = best
    return plans, cost.get((0,n-1),0)


def count(adj, weights, prepared=None):
    # weights[i][c] is zero for forbidden colors and a nonnegative integer otherwise.
    n = len(adj)
    plans, bound = prepare(adj) if prepared is None else prepared
    def solve(a,b,w):
        if a>b: return 1
        plan = plans[a,b]
        if plan[0] == 'empty': return 1
        if plan[0] == 'zero': return 0
        if plan[0] == 'cut':
            j=plan[1]
            return solve(a,j,w)*solve(j+1,b,w)
        _,j,groups,npj = plan
        total=0
        for c in range(3):
            if not w[j][c]: continue
            d,e=[i for i in range(3) if i!=c]
            ww=[list(z) for z in w]
            for u in npj: ww[u][c]=0
            # Each option: a product of separator weights and two sets of bans.
            options=[]
            for (p,q),comps in groups:
                p0=p1=allw=1
                for s,t in comps:
                    z0=z1=1
                    for u in s: z0*=w[u][d]; z1*=w[u][e]
                    for u in t: z0*=w[u][e]; z1*=w[u][d]
                    p0*=z0; p1*=z1; allw*=z0+z1
                if p==q: opts=[(allw,p,p)]
                else:
                    pq=tuple(set(p)|set(q))
                    opts=[(p0,p,q),(p1,q,p),(allw-p0-p1,pq,pq)]
                options.append([z for z in opts if z[0]])
            for choice in product(*options):
                z=w[j][c]
                www=[row[:] for row in ww]
                for weight,fd,fe in choice:
                    z*=weight
                    for u in fd: www[u][d]=0
                    for u in fe: www[u][e]=0
                total+=z*solve(a,j-1,www)*solve(j+1,b,www)
        return total
    return solve(0,n-1,weights),bound


def brute(adj,w):
    n=len(adj)
    cs=[-1]*n
    def rec(i):
        if i==n: return 1
        z=0
        for c in range(3):
            if w[i][c] and all(cs[j]!=c for j in adj[i] if j<i):
                cs[i]=c; z+=w[i][c]*rec(i+1)
        cs[i]=-1
        return z
    return rec(0)


def graph_from_edges(n,edges):
    adj=[set() for _ in range(n)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    return adj


def lgraph(h,e):
    return graph_from_edges(len(h),((i,j) for i in range(len(h)) for j in range(i+1,e[i]+1) if h[i]<h[j]))


def family(m):
    # H_1,...,H_m,H',U_m,...,U_1,P,W_1,...,W_m
    p=2*m+1
    h=list(range(-1,-m-2,-1))+[2*i for i in range(m,0,-1)]+[2*m+2]+[2*i+1 for i in range(1,m+1)]
    ends=[p]*m+[p+m]+[p+i for i in range(m,0,-1)]+[p]+[p+i for i in range(1,m+1)]
    adj=lgraph(h,ends)
    expected=[]
    for i in range(m+1):
        expected += [(i,j) for j in range(m+1,p+1)]
    expected += [(m,p+i) for i in range(1,m+1)]
    expected += [(p-i,p) for i in range(1,m+1)]
    expected += [(p-i,p+i) for i in range(1,m+1)]
    assert adj==graph_from_edges(3*m+2,expected)
    return adj


def test():
    rng=random.Random(8404042)
    cases=0
    for n in range(1,9):
        for trial in range(200):
            if trial%2:
                h=list(range(n)); rng.shuffle(h)
                adj=lgraph(h,[rng.randrange(i,n) for i in range(n)])
            else:
                adj=graph_from_edges(n,((i,j) for i in range(n) for j in range(i+1,n) if rng.random()<0.4))
            w=[[rng.randrange(4) for _ in range(3)] for i in range(n)]
            assert count(adj,w)[0]==brute(adj,w),(adj,w)
            cases+=1
    # Equal-footprint stars and repeated unequal footprints: exercise all orientations.
    for m in range(1,8):
        for t in range(30):
            adj=graph_from_edges(2*m+3,[(i,m*2) for i in range(2*m)]+[(2*i,2*i+1) for i in range(m)]+[(2*i,2*m+1) for i in range(m)]+[(2*i+1,2*m+2) for i in range(m)])
            w=[[rng.randrange(3) for _ in range(3)] for _ in adj]
            assert count(adj,w)[0]==brute(adj,w)
            cases+=1
    # On the separation family there are exactly six colorings.
    for m in range(2,22):
        adj=family(m)
        actual,bound=count(adj,[[1]*3 for _ in adj])
        assert actual==6,(m,actual)
        assert bound<=6*(2*m+2),(m,bound)
    print(f'PASS {cases} exact weighted comparisons; 20 separation instances')

if __name__=='__main__':
    if '--test' in sys.argv: test()
