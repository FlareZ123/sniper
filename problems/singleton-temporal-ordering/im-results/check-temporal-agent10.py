#!/usr/bin/env python3
"""Exact checks for weighted-core subset DP and the forced-path gadget.
No external packages. The proof, not finite tests, establishes the theorems.
"""
from itertools import permutations, product, combinations
from functools import lru_cache
from random import Random
from math import inf


def subset_dp(adj, budget, root=0, input_bound=None):
    """Return feasibility, and per-node exact minimum output tables.
    budget[v] is K-w_v. Entries x=1..cap are hypothetical parent loads.
    The root table is computed too, for testing it as an attached branch.
    """
    cap = max(1, max(budget)) if input_bound is None else input_bound
    tables = {}
    def visit(v, parent):
        children = [u for u in adj[v] if u != parent]
        for u in children:
            visit(u, v)
        d = len(children)
        full = (1 << d)-1
        def g(i, s):
            if s == inf or not 1 <= s <= cap:
                return inf
            return s + tables[children[i]][s]
        pref = [inf] * (full+1)
        latest = [0] * (full+1)
        pref[0] = 1
        latest[0] = max(0, budget[v]+1)
        for mask in range(1, full+1):
            for i in range(d):
                bit = 1 << i
                if not mask & bit:
                    continue
                rem = mask ^ bit
                pref[mask] = min(pref[mask], g(i, pref[rem]))
                # Largest input giving a finite transition <= latest[rem].
                lo, hi = 0, min(cap, max(0, latest[rem]-1))
                while lo < hi:
                    mid = (lo+hi+1)//2
                    if g(i, mid) <= latest[rem]:
                        lo = mid
                    else:
                        hi = mid-1
                latest[mask] = max(latest[mask], lo)
        tab = [inf] * (cap+1)
        for mask in range(full+1):
            s = pref[mask]
            if s == inf:
                continue
            t = min(cap, latest[full ^ mask]-s)
            for x in range(1, t+1):
                tab[x] = min(tab[x], s)
        assert all(tab[x] <= tab[x+1] for x in range(1, cap))
        tables[v] = tab
        return pref[full] <= budget[v]+1
    return visit(root, -1), tables


def adjacency(n, edges):
    adj = [[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)
    return adj


def brute_weighted(adj, budget):
    """Independent enumeration of all incident orders; recursive loads."""
    n = len(adj)
    for orders in product(*(list(permutations(a)) for a in adj)):
        @lru_cache(None)
        def b(v,u):
            order = orders[v]
            return 1+sum(b(z,v) for z in order[:order.index(u)])
        if all(sum(b(u,v) for u in adj[v]) <= budget[v] for v in range(n)):
            return True
    return False


def brute_reach(n, edges, directed=False):
    reach = [set([v]) for v in range(n)]
    for u,v in edges:
        for R in reach:
            if u in R:
                R.add(v)
            elif not directed and v in R:
                R.add(u)
    return reach


def check_slot_certificate(n, edges, directed):
    """Fixed-order reach and constructive wiring equivalence sanity check.
    This checks the witness construction, not exhaustive partition-DP search.
    """
    outgoing = [[] for _ in range(n)]
    states = [(v,-1) for v in range(n)]
    for e,(u,v) in enumerate(edges):
        outgoing[u].append((v,e)); states.append((v,e))
        if not directed:
            outgoing[v].append((u,e)); states.append((u,e))
    transitions = {s: [t for t in outgoing[s[0]] if t[1]>s[1]] for s in states}
    @lru_cache(None)
    def R(s):
        return {s[0]}.union(*(R(t) for t in transitions[s]))
    true_reach = brute_reach(n, edges, directed)
    assert all(R((v,-1)) == true_reach[v] for v in range(n))
    k = max(map(len, true_reach), default=0)
    slots = {s: sorted(R(s))+[s[0]]*(k-len(R(s))) for s in states}
    parent = {}
    def find(a):
        parent.setdefault(a,a)
        while a != parent[a]:
            a = parent[a]
        return a
    def union(a,b):
        parent[find(a)] = find(b)
    for s in states:
        union(('m',s[0]), (s,slots[s].index(s[0])))
        for t in transitions[s]:
            for j,label in enumerate(slots[t]):
                union((t,j),(s,slots[s].index(label)))
    assert len({find(('m',v)) for v in range(n)}) == n
    # Every genuinely reachable marker has a component represented at the source.
    for v in range(n):
        components = {find(((v,-1),j)) for j in range(k)}
        assert all(find(('m',u)) in components for u in true_reach[v])


def forced_path_gadget(jobs, B):
    N = len(jobs); M = N+1
    a = [M*p for p,d,D in jobs]
    T = [max(0,1+M*(d-p)+B) for p,d,D in jobs]
    H = [1+M*(D-p)+B for p,d,D in jobs]
    budget = [sum(a)+B]; adj = [[]]
    def add(p, b):
        v = len(adj); adj.append([p]); adj[p].append(v); budget.append(b)
        return v
    branch = []
    for A,t,h in zip(a,T,H):
        v = add(0,A+h); branch.append(v)
        add(v,A+t) # optional core leaf
        last = v
        for length in range(A-1,0,-1):
            last = add(last,length)
    return adj,budget,branch,a,T,H


def schedule_feasible(jobs,B):
    for perm in permutations(jobs):
        S=q=0
        for p,d,D in perm:
            S+=p; q+=S>d
            if S>D or q>B:
                break
        else:
            return True
    return False


def run():
    rng = Random(934015)
    weighted=0
    for n in range(1,8):
        for _ in range(80):
            adj = adjacency(n, [(v,rng.randrange(v)) for v in range(1,n)])
            budget = [rng.randrange(n+2) for _ in range(n)]
            got,_ = subset_dp(adj,budget)
            assert got == brute_weighted(adj,budget), (adj,budget,got)
            weighted += 1
    # Check actual pendant-leaf normalization and exact optimum on all small
    # labeled trees generated by Pruefer sequences, plus random size-7 trees.
    from heapq import heapify, heappop, heappush
    def tree_from_prufer(code):
        n=len(code)+2; deg=[1]*n
        for v in code: deg[v]+=1
        heap=[v for v in range(n) if deg[v]==1]; heapify(heap); edges=[]
        for v in code:
            u=heappop(heap); edges.append((u,v));deg[v]-=1
            if deg[v]==1:heappush(heap,v)
        edges.append(tuple(heap));return edges
    unweighted=orders=0
    for n in range(2,7):
        codes = product(range(n),repeat=n-2) if n<=5 else [tuple(rng.randrange(n) for _ in range(n-2)) for _ in range(70)]
        for code in codes:
            E=tree_from_prufer(code); adj=adjacency(n,E)
            optimum=n
            for perm in permutations(E):
                optimum=min(optimum,max(map(len,brute_reach(n,perm))))
                orders+=1
            core=[v for v in range(n) if len(adj[v])>1]
            if not core:
                assert optimum==2
            else:
                idx={v:i for i,v in enumerate(core)}
                A=[[idx[u] for u in adj[v] if u in idx] for v in core]
                W=[1+sum(u not in idx for u in adj[v]) for v in core]
                pred=next(k for k in range(1,n+1) if min(k-w for w in W)>=0 and subset_dp(A,[k-w for w in W])[0])
                assert pred==optimum,(E,pred,optimum)
                if max(map(len,A))<=2:
                    L=max(w+len(a) for w,a in zip(W,A))
                    assert L<=optimum<=L+2
            unweighted+=1
    # Exact forced path behavior for every input in the test range.
    paths=0
    for ell in range(1,30):
        A=adjacency(ell,[(i,i+1) for i in range(ell-1)])
        _,F=subset_dp(A,list(range(ell,0,-1)),input_bound=ell+5)
        assert F[0][1]==ell and all(x==inf for x in F[0][2:]); paths+=1
    cases=responses=0
    for N in range(1,5):
        for _ in range(60):
            jobs=[]
            for j in range(N):
                p=rng.randrange(1,4); D=rng.randrange(p,3*N+2); d=rng.randrange(D+1)
                jobs.append((p,d,D))
            B=rng.randrange(N+1)
            adj,budget,branch,a,T,H=forced_path_gadget(jobs,B)
            got,F=subset_dp(adj,budget)
            assert got==schedule_feasible(jobs,B),(jobs,B,got)
            for v,A,t,h in zip(branch,a,T,H):
                for x in range(1,len(F[v])):
                    exp=inf if x>h else A if x<=t else A+1
                    assert F[v][x]==exp,(jobs,v,x,F[v][x],exp)
                    responses+=1
            cases+=1
    slot_cases=0
    for directed in (False,True):
        for n in range(1,4):
            universe=[(u,v) for u in range(n) for v in range(n) if u!=v and (directed or u<v)]
            for mask in range(1<<len(universe)):
                E=[e for i,e in enumerate(universe) if mask>>i&1]
                for order in permutations(E):
                    check_slot_certificate(n,order,directed); slot_cases+=1
    print(f'PASS weighted cores={weighted}; actual trees={unweighted}, edge orders={orders}; forced paths={paths}; scheduling instances={cases}, branch responses={responses}; slot certificates={slot_cases}')

if __name__=='__main__': run()
