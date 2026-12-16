"""Literal adversarial branching for cone and tree strategies; NetworkX required."""
import itertools
import networkx as nx
import random


def independence(g):
    nodes=list(g)
    for r in range(len(nodes),-1,-1):
        if any(not any(g.has_edge(u,v) for u,v in itertools.combinations(S,2)) for S in itertools.combinations(nodes,r)):
            return r
    raise AssertionError


def greedy_tag(s, processed, u, v, b):
    forbidden={abs(s[u]-s[v])}
    for x,y in processed:
        if x==u or y==u:forbidden.add(s[x+y-u]-s[u])
        if x==v or y==v:forbidden.add(s[x+y-v]-s[v])
    return next(t for t in range(1,2*b+1) if t not in forbidden)


def cone_tag(a, C, k, i):
    if a==0:return i+1
    if 1<=a<=C:
        t=k-a
        return t-1 if t==a else t
    return k-1 if a==k else k


def replay_cone(g, exhaustive=True, seed=0, known_alpha=None):
    n=len(g);apex=n;b=max(dict(g.degree()).values(),default=0);C=2*b*b
    alpha=independence(g) if known_alpha is None else known_alpha
    k=max(alpha,C+2);edges=list(g.edges);s=[0]*(n+1);processed=[];count=0
    rng=random.Random(seed)
    def move(u,v,t,cont):
        assert 1<=t<=k
        for x in ([u,v] if exhaustive else [rng.choice([u,v])]):
            s[x]+=t;processed.append((u,v))
            assert all(s[a]!=s[b] for a,b in processed),(edges,processed,s,k,t)
            cont();processed.pop();s[x]-=t
    def first(i):
        if i==len(edges):
            P=[v for v in range(n) if s[v]>0];Z=[v for v in range(n) if s[v]==0]
            assert len(Z)<=alpha and all(s[v]<=C for v in P)
            def zero(j):
                nonlocal count
                if j==len(Z):count+=1;return
                v=Z[j];t=cone_tag(s[apex],C,k,j)
                move(apex,v,t,lambda:zero(j+1))
            def positive(j):
                if j==len(P):zero(0);return
                move(apex,P[j],k,lambda:positive(j+1))
            positive(0);return
        u,v=edges[i];t=greedy_tag(s,processed,u,v,b)
        move(u,v,t,lambda:first(i+1))
    first(0);return count


if __name__=='__main__':
    graphs=branches=0
    for g in nx.graph_atlas_g():
        if len(g)>5 or not len(g) or max(dict(g.degree()).values())>3:continue
        branches+=replay_cone(g);graphs+=1
    # Extra exact cases where alpha reaches the threshold, including every possible
    # orientation of a matching-plus-isolates graph of order seven.
    for m in range(4):
        g=nx.empty_graph(7);g.add_edges_from((2*i,2*i+1) for i in range(m))
        branches+=replay_cone(g);graphs+=1
    # Non-exhaustive high-alpha tests: disjoint subcubic components plus 20 isolates.
    # Use exact alpha by component, no exponential whole-graph enumeration.
    cases=0
    for n in range(4,17,2):
        for seed in range(50):
            H=nx.random_regular_graph(3,n,seed=seed)
            g=nx.disjoint_union(H,nx.empty_graph(20));a=independence(H)+20
            replay_cone(g,False,seed,known_alpha=a);cases+=1
    print('PASS',graphs,'exhaustive cone instances;',branches,'complete adversary branches;',cases,'large exact-threshold sampled plays')
