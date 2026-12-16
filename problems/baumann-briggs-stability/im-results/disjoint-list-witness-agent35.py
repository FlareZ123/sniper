"""Construct the local witnesses for arbitrary disjoint exception lists.
Random tests corroborate the analytic proof; they do not prove it.
"""
import itertools
import random
import networkx as nx

def witnesses(G, P, A):
    l = len(P)
    m = min(map(len, A))
    if not m: return []
    assert all(any(G.has_edge(x,y) for x in P[i] for y in P[j])
               for i in range(l) for j in range(i))
    assert not any(all(G.has_edge(x,y) for x,y in itertools.combinations(q,2))
                   for q in itertools.product(*A))
    Q = set(max(nx.find_cliques(G), key=lambda q:(len(q),sum(x in set.union(*A) for x in q))))
    if len(Q) == l:
        j = next(i for i in range(l) if not Q & A[i])
        return [(Q,A[j])]
    j = next(i for i in range(l) if not Q & P[i])
    bad = set()
    buckets = {q:set() for q in Q}
    for a in A[j]:
        missing = {q for q in Q if not G.has_edge(a,q)}
        assert missing
        if len(missing)>1: bad.add(a)
        else: buckets[next(iter(missing))].add(a)
    for q,B in buckets.items():
        i = next(i for i in range(l) if q in P[i])
        edge = next(((a,b) for a in B for b in P[i] if G.has_edge(a,b)),None)
        if edge:
            a,b = edge
            C = {x for x in P[i] if all(G.has_edge(x,s) for s in Q-{q})}
            assert b not in C
            return [(Q,(A[i]-C)-{b}),({a,b},(A[i]&C)-Q)]
    out = [(Q,bad)]
    used = set()
    for q,B in buckets.items():
        if not B:continue
        i = next(i for i in range(l) if q in P[i])
        x,y = next((x,y) for x in P[i] for y in P[j] if G.has_edge(x,y))
        out.append(({x,y},B))
        used.add(y)
    return [(T,B-used) for T,B in out]

def verify(G, P, A, blocks):
    U = set().union(*(B for T,B in blocks))
    assert sum(len(B) for T,B in blocks) == len(U)
    for i,(T,B) in enumerate(blocks):
        assert not T & U
        assert all(G.has_edge(x,y) for x,y in itertools.combinations(T,2))
        assert all(sum(not G.has_edge(x,y) for x in T)>=2 for y in B)
        for T2,B2 in blocks[:i]:
            if T & T2:
                assert not any(G.has_edge(x,y) for x in B for y in B2)
    assert len(U) >= min(map(len,A))-(len(P)-1)

def main():
    rng=random.Random(3508); count=0; hist={}
    for _ in range(12000):
        l=rng.randrange(2,7); sizes=[rng.randrange(1,6) for i in range(l)]
        P=[];n=0
        for s in sizes:
            P.append(set(range(n,n+s)));n+=s
        A=[{x for x in group if rng.random()<.8} for group in P]
        if not min(map(len,A)):continue
        G=nx.empty_graph(n);p=rng.random()
        for i in range(l):
            for j in range(i):
                G.add_edges_from((x,y) for x in P[i] for y in P[j] if rng.random()<p)
        if not all(any(G.has_edge(x,y) for x in P[i] for y in P[j]) for i in range(l) for j in range(i)):continue
        if any(all(G.has_edge(x,y) for x,y in itertools.combinations(q,2)) for q in itertools.product(*A)):continue
        blocks=witnesses(G,P,A);verify(G,P,A,blocks)
        count+=1;hist[l]=hist.get(l,0)+1
    print('qualifying random local instances:',count,'by list size:',hist)
if __name__=='__main__':main()
