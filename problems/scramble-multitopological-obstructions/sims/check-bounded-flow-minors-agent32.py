#!/usr/bin/env python3
"""Deterministic stress test of the small-flow witness construction.
No external dependencies. A unit occurrence is a distinct (label, edge-index).
The proof, not sampling, supplies the uniform bound.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random


def neighbors(paths):
    n = defaultdict(set)
    for P in paths:
        for u, v in zip(P, P[1:]):
            n[u].add(v)
            n[v].add(u)
    return n


def simplify(paths, protected):
    P = [list(p) for p in paths]
    while True:
        n = neighbors(P)
        z = next((v for v in n if v not in protected and len(n[v]) == 2), None)
        if z is None:
            return P
        P = [[v for v in p if v != z] for p in P]


def witness_groups(P, W):
    S = defaultdict(set)
    for j, p in enumerate(P):
        for v in p:
            S[v].add(j)
    n = neighbors(P)
    groups = defaultdict(set)
    for v in sorted(W):
        if not n[v] <= W:
            continue
        if len(S[v]) >= 3:
            groups[tuple(sorted(S[v])), min(S[v])].add((v,))
        else:
            u = next((u for u in sorted(n[v]) if S[u] != S[v]), None)
            assert u is not None, (v, S[v], n[v])
            A = S[u] | S[v]
            assert len(A) >= 3
            groups[tuple(sorted(A)), min(S[u] & S[v])].add(tuple(sorted((u, v))))
    return groups


def select(P, W, k):
    for (A, label), witnesses in sorted(witness_groups(P, W).items()):
        occupied = set()
        chosen = []
        for w in sorted(witnesses):
            if not occupied.intersection(w):
                chosen.append(w)
                occupied.update(w)
        if len(chosen) >= k:
            return A, chosen[:k]
    return None


def arcs(path):
    return list(zip(path, path[1:]))


def decompose_return(trails):
    """Cancel directed cycles by extracting paths between marked endpoints."""
    edges = Counter(e for p in trails for e in arcs(p))
    starts = Counter(p[0] for p in trails)
    ends = Counter(p[-1] for p in trails)
    output = []
    for s, m in sorted(starts.items()):
        for _ in range(m):
            prev = {s: None}
            queue = deque([s])
            t = None
            while queue:
                u = queue.popleft()
                if ends[u]:
                    t = u
                    break
                for (a, v), c in edges.items():
                    if a == u and c and v not in prev:
                        prev[v] = u
                        queue.append(v)
            assert t is not None
            path = [t]
            while path[-1] != s:
                path.append(prev[path[-1]])
            path.reverse()
            for e in arcs(path):
                edges[e] -= 1
            ends[t] -= 1
            output.append(path)
    # Remaining flow is a circulation. Remove any cycles from the union of paths
    # by finding a topological ordering after cycle cancellation, then redecompose.
    edges = Counter(e for p in output for e in arcs(p))
    while True:
        adj = defaultdict(list)
        for (u, v), c in edges.items():
            if c:
                adj[u].append(v)
        color = {}
        par = {}
        cycle = None
        def dfs(u):
            nonlocal cycle
            color[u] = 1
            for v in adj[u]:
                if not color.get(v):
                    par[v] = u
                    if dfs(v): return True
                elif color[v] == 1:
                    cycle = [(u, v)]
                    while u != v:
                        cycle.append((par[u], u))
                        u = par[u]
                    return True
            color[u] = 2
            return False
        for u in list(adj):
            if not color.get(u) and dfs(u): break
        if cycle is None: break
        d = min(edges[e] for e in cycle)
        for e in cycle: edges[e] -= d
    # Final decomposition of acyclic flow.
    ends = Counter(p[-1] for p in trails)
    ans = []
    for s,m in sorted(starts.items()):
        for _ in range(m):
            path = [s]
            while not ends[path[-1]]:
                u = path[-1]
                v = next(v for (a,v),c in edges.items() if a == u and c)
                edges[u,v] -= 1
                path.append(v)
            ends[path[-1]] -= 1
            ans.append(path)
    return ans


def maxflow_cut(edges, X, Y, target):
    cap = defaultdict(Counter)
    for u,v in edges:
        cap[u][v] += 1
        cap[v][u] += 1
    s, t = -100000, -100001
    for u in X: cap[s][u] += target
    for v in Y: cap[v][t] += target
    val = 0
    while val < target:
        prev = {s: None}
        queue = deque([s])
        while queue and t not in prev:
            u = queue.popleft()
            for v,c in cap[u].items():
                if c and v not in prev:
                    prev[v] = u
                    queue.append(v)
        if t not in prev: break
        d = target-val
        v=t
        while v!=s:
            u=prev[v]; d=min(d,cap[u][v]); v=u
        v=t
        while v!=s:
            u=prev[v]; cap[u][v]-=d; cap[v][u]+=d; v=u
        val+=d
    return val


def construct(P, W, A, E, p):
    s,t = P[0][0],P[0][-1]
    k = len(P)+p
    assert len(E)==k
    middle = [e for path in P for e in arcs(path) if set(e)<=W]
    bypass = [P[j] for j in range(len(P)) if j not in A]
    bypass += [[s,-i-1,t] for i in range(p)]
    r = len(bypass)
    assert r<=2 and r<=len(A)
    trails=[]
    # Return trails are directed from the last egg to the first.
    for j,Q in zip(A,bypass):
        path=P[j]
        u=max(v for v in E[-1] if v in path)
        v=min(v for v in E[0] if v in path)
        trail=path[path.index(u):]+list(reversed(Q))[1:]+path[1:path.index(v)+1]
        trails.append(trail)
    R = decompose_return(trails) if trails else []
    Rs = simplify(R,W)
    # A conservative lower bound on the actual occurrence union:
    # common original occurrences are counted once. Shortcuts sharing
    # endpoints with original marked edges may be undercounted.
    M = Counter(tuple(sorted(e)) for e in middle)
    B = Counter(tuple(sorted(e)) for path in Rs for e in arcs(path))
    F = M | B
    assert len({v for e in F for v in e})<=5*len(W)+2
    for X,Y in combinations(E,2):
        assert maxflow_cut(list(F.elements()),X,Y,k)>=k, (P,W,A,E,p,X,Y,F)
    return len(F),len({v for e in F for v in e})


def main():
    rng=random.Random(323204)
    trials=success=pair_checks=0
    largest=0
    for q in range(1,6):
        for p in range(6-q):
            if q+p<3: continue
            for _ in range(100):
                n=rng.randrange(35,120)
                # Random label subsets on a common topological order.
                P=[[0] for j in range(q)]
                for v in range(1,n):
                    subset=rng.sample(range(q),rng.randint(1,q))
                    for j in subset:P[j].append(v)
                for path in P:path.append(n)
                P=simplify(P,{0,n})
                internal=sorted({v for path in P for v in path}-{0,n})
                trials+=1
                if q<=2:
                    assert not internal
                    continue
                if not internal: continue
                # Also test windows strict interior to force the return contraction.
                l=rng.randrange(max(1,len(internal)//4))
                h=len(internal)-rng.randrange(max(1,len(internal)//4))
                W=set(internal[l:h])
                out=select(P,W,q+p)
                if out is None: continue
                A,E=out
                m,v=construct(P,W,A,E,p)
                success+=1
                pair_checks+=(q+p)*(q+p-1)//2
                largest=max(largest,v)
    print(dict(trials=trials,constructed=success,exact_pair_cut_checks=pair_checks,max_minor_vertices=largest))

if __name__=='__main__':main()
