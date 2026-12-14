#!/usr/bin/env python3
"""Construct the LV bound for two nested chains of labelled hyperedges.
Input types (l,r): number of initial labels in each chain containing vertex.
All algorithms except diagnostic brute force are polynomial in n+p+q.
"""
from itertools import combinations_with_replacement
import random


def deficiency(types, p, q):
    n = len(types)
    if n == 0:
        return 0
    k = 1
    for i in range(p+1):
        for j in range(q+1):
            base = sum(x <= i and y <= j for x,y in types)
            only_l = any(x > i and y <= j for x,y in types)
            only_r = any(x <= i and y > j for x,y in types)
            both = any(x > i and y > j for x,y in types)
            add = 2 if only_l and only_r else int(only_l or only_r or both)
            k = max(k, base + add - i - j)
    return k


def one_coordinate_max(types, c, t):
    return max(sum(v[c] <= i for v in types) + int(any(v[c] > i for v in types)) - i
               for i in range(t+1))


def construct(types, p, q, K=None):
    n = len(types)
    assert all(0 <= x <= p and 0 <= y <= q for x,y in types)
    k = deficiency(types,p,q)
    if K is None: K = k
    assert k <= K <= n
    m = n-K
    a = max(0,one_coordinate_max(types,1,q)-K)
    b = max(0,one_coordinate_max(types,0,p)-K)
    P = max(a,m-q)
    Q = m-P
    assert 0 <= P <= p and 0 <= Q <= q and Q >= b
    sizes = [P,Q]
    slots = [(c,i) for c,t in enumerate(sizes) if t for i in [*range(1,t+1),t]]
    match = {} # vertex -> slot index
    def augment(s,seen, matching):
        c,i = slots[s]
        for v,ty in enumerate(types):
            if ty[c] < i or v in seen: continue
            seen.add(v)
            if v not in matching or augment(matching[v],seen,matching):
                matching[v] = s
                return True
        return False
    for s in range(len(slots)):
        augment(s,set(),match)
    unmatched = set(range(len(slots)))-set(match.values())
    assert len(unmatched) <= 1
    groups = [{v for v,s in match.items() if slots[s][0]==c} for c in range(2)]
    if unmatched:
        s, = unmatched
        c = slots[s][0]
        same = {v:t for v,t in match.items() if slots[t][0]==c}
        assert augment(s,set(),same)
        groups[c] = set(same)
    common = groups[0] & groups[1]
    assert len(common) == len(unmatched)
    root = next(iter(common)) if common else None
    edges = []
    for c,t in enumerate(sizes):
        if not t: continue
        vs = sorted(groups[c],key=lambda v:(types[v][c],v))
        assert len(vs)==t+1
        assert all(types[v][c]>=min(i+1,t) for i,v in enumerate(vs))
        # Induction: delete minimum-availability target at each step;
        # equivalently start with the last target, then prepend/append
        # earlier targets with decreasing label indices. Keep root an end.
        path = [vs[-1]]
        for i in range(t-1,-1,-1):
            v = vs[i]
            if v==root or root!=path[0]:
                edges.append((c,i+1,v,path[0])); path.insert(0,v)
            else:
                edges.append((c,i+1,path[-1],v)); path.append(v)
        if root is not None: assert root in (path[0],path[-1])
    return edges


def verify(types, p, q, K, edges):
    n=len(types)
    assert len(edges)==n-K
    seen=set(); deg=[0]*n; par=list(range(n)); color_vertices=[set(),set()]
    def find(i):
        while i!=par[i]: i=par[i]
        return i
    for c,i,u,v in edges:
        assert c in (0,1) and 1<=i<=(p,q)[c] and (c,i) not in seen
        seen.add((c,i))
        assert 0<=u<n and 0<=v<n and u!=v
        assert types[u][c]>=i and types[v][c]>=i
        deg[u]+=1; deg[v]+=1
        assert deg[u]<=2 and deg[v]<=2 and find(u)!=find(v)
        par[find(u)]=find(v)
        color_vertices[c].update((u,v))
    assert len(color_vertices[0]&color_vertices[1])<=1


def brute_k(types):
    k=0
    for mask in range(1<<len(types)):
        w=[types[i] for i in range(len(types)) if mask>>i&1]
        if len(w)<2: k=max(k,len(w)); continue
        k=max(k,len(w)-sum(sorted(v[c] for v in w)[-2] for c in range(2)))
    return k


def main():
    total=0
    for n in range(1,6):
        cnt=0
        for p in range(n+2):
            for q in range(n+2-p):
                if p>q: continue
                alphabet=[(i,j) for i in range(p+1) for j in range(q+1)]
                for ts in combinations_with_replacement(alphabet,n):
                    k=deficiency(ts,p,q)
                    assert k==brute_k(ts)
                    for K in range(k,n+1):
                        verify(ts,p,q,K,construct(ts,p,q,K)); cnt+=1
        total+=cnt
        print('exhaustive',n,cnt,flush=True)
    rng=random.Random(6403)
    for _ in range(5000):
        n=rng.randrange(1,13); p=rng.randrange(n+4); q=rng.randrange(n+4)
        ts=[(rng.randrange(p+1),rng.randrange(q+1)) for v in range(n)]
        k=deficiency(ts,p,q); assert k==brute_k(ts)
        K=rng.randrange(k,n+1); verify(ts,p,q,K,construct(ts,p,q,K))
    print('PASS',total,'exhaustive covers; 5000 seeded random covers',flush=True)


if __name__=='__main__': main()
