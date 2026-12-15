#!/usr/bin/env python3
"""Finite-state equality automaton on nice tree decompositions.
Only bounded normalized profiles and the gap are stored in live states.
Tests use an independent brute-force oracle, not the proof's recurrence.
"""
from itertools import product
import random

COSTS=((0,1,2),(0,2,3))
INF=10**9
# A state is (boundary tuple, pair of normalized dictionaries, gap).
# Each profile maps (boundary labels, exact capped internal sums) to cost.
def init():
    return ((), ({((),()):0},{((),()):0}),0)

def take(d,k,v):
    if v<d.get(k,INF): d[k]=v

def normalize(B,raw,g):
    """raw costs exclude the children's baselines. Return exact shift."""
    P=[]; alpha=[]
    for C,d in zip(COSTS,raw):
        a=min(v for (q,s),v in d.items() if q==(2,)*len(B))
        alpha.append(a)
        K=C[-1]*len(B)
        P.append({k:v-a for k,v in d.items() if v-a<=K})
        assert min(P[-1].values())==0
    g+=2*alpha[0]-alpha[1]
    assert g>=0
    return None if g>3*len(B) else (B,tuple(P),g)

def introduce(S,v):
    if S is None:return None
    B,P,g=S
    assert v not in B
    raw=[{(q+(x,),s+(0,)):w for (q,s),w in p.items() for x in range(3)} for p in P]
    return normalize(B+(v,),raw,g)

def forget(S,v,adj):
    if S is None:return None
    B,P,g=S;i=B.index(v);J=[j for j in range(len(B)) if j!=i]
    E=[j for j in J if B[j] in adj[v]]
    raw=[]
    for C,p in zip(COSTS,P):
        d={}
        for (q,s),w in p.items():
            if q[i]==0 and s[i]+sum(q[j] for j in E)<2:continue
            t=tuple(min(2,s[j]+(q[i] if j in E else 0)) for j in J)
            take(d,(tuple(q[j] for j in J),t),w+C[q[i]])
        raw.append(d)
    return normalize(tuple(B[j] for j in J),raw,g)

def permute(S,B):
    if S is None:return None
    A,P,g=S;assert set(A)==set(B);J=[A.index(x) for x in B]
    return (B,tuple({(tuple(q[j] for j in J),tuple(s[j] for j in J)):w for (q,s),w in p.items()} for p in P),g)

def join(S,T):
    if S is None or T is None:return None
    B,P,g=S;T=permute(T,B);_,Q,h=T
    raw=[]
    for p,r in zip(P,Q):
        R={}
        for (q,s),w in r.items():R.setdefault(q,[]).append((s,w))
        d={}
        for (q,s),w in p.items():
            for t,z in R.get(q,[]):take(d,(q,tuple(min(2,a+b) for a,b in zip(s,t))),w+z)
        raw.append(d)
    return normalize(B,raw,g+h)

def decide(adj,bags,edges,root):
    # Convert an arbitrary valid tree decomposition to nice operations.
    # Edges between boundary vertices are read from the original adjacency.
    tree={i:[] for i in range(len(bags))}
    for a,b in edges:tree[a].append(b);tree[b].append(a)
    def adapt(S,A,B):
        for v in A:
            if v not in B:S=forget(S,v,adj)
        for v in B:
            if v not in A:S=introduce(S,v)
        return permute(S,B)
    def rec(i,parent):
        B=tuple(sorted(bags[i]));S=adapt(init(),(),B)
        for j in tree[i]:
            if j==parent:continue
            T=adapt(rec(j,i),tuple(sorted(bags[j])),B);S=join(S,T)
        return S
    S=adapt(rec(root,-1),tuple(sorted(bags[root])),())
    return S is not None and S[2]==0

def oracle(adj):
    n=len(adj);best=[INF,INF]
    for q in product(range(3),repeat=n):
        if any(q[v]==0 and sum(q[u] for u in adj[v])<2 for v in range(n)):continue
        for i,C in enumerate(COSTS):best[i]=min(best[i],sum(C[x] for x in q))
    return best[1]==2*best[0]

def run():
    import networkx as nx
    from networkx.algorithms.approximation import treewidth_min_fill_in
    count=0;good=0
    for G in nx.graph_atlas_g():
        if len(G)>6:break
        if len(G)==0:continue
        w,T=treewidth_min_fill_in(G)
        if w>3:continue
        bags=list(T.nodes());indices={B:i for i,B in enumerate(bags)}
        E=[(indices[A],indices[B]) for A,B in T.edges()]
        adj=[set(G[v]) for v in range(len(G))]
        truth=oracle(adj)
        for r in range(len(bags)):
            assert decide(adj,bags,E,r)==truth,(list(G.edges()),bags,r,truth)
            count+=1
        good+=truth
    print('atlas decompositions',count,'equality graphs',good)
    rng=random.Random(7112026);count=0
    for _ in range(100):
        # Random partial 2-trees; construct a width-two decomposition,
        # including arbitrary joins and graph edges that need not fill bags.
        n=rng.randrange(3,10);bags=[{0,1}];E=[];adj=[set() for _ in range(n)]
        if rng.randrange(2):adj[0].add(1);adj[1].add(0)
        for v in range(2,n):
            j=rng.randrange(len(bags));B=set(rng.sample(sorted(bags[j]),min(2,len(bags[j]))));i=len(bags)
            bags.append(B|{v});E.append((i,j))
            for u in B:
                if rng.randrange(2):adj[u].add(v);adj[v].add(u)
        truth=oracle(adj)
        for r in {0,rng.randrange(len(bags))}:
            assert decide(adj,bags,E,r)==truth,(adj,bags,r,truth)
            count+=1
    print('random width-two decompositions',count,'PASS')
if __name__=='__main__':run()
