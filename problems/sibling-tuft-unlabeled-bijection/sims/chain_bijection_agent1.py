"""Explicit sibling/tuft bijection via chain-marked patches; no graph census in algorithm.
Graph labels are temporary; only tests call isomorphism. NetworkX 3.x.
"""
from dataclasses import dataclass
from collections import Counter
from itertools import combinations
import random
import networkx as nx


@dataclass
class State:
    M: nx.Graph                 # vertices 0,...,m-1; no true twins
    bare: tuple
    S: tuple                   # ordered nonzero vectors, one per batch
    T: tuple


def stats(G):
    groups = Counter(frozenset([v, *G[v]]) for v in G)
    return max(groups.values(), default=1)-1, max((sum(G.degree(u)==1 for u in G[v]) for v in G), default=0)


def quotient(H):
    classes = {}
    for v in H:
        classes.setdefault(frozenset([v, *H[v]]), []).append(v)
    cells = list(classes.values())
    idx = {v:i for i,C in enumerate(cells) for v in C}
    M = nx.Graph()
    M.add_nodes_from(range(len(cells)))
    M.add_edges_from((idx[u],idx[v]) for u,v in H.edges if idx[u]!=idx[v])
    return M,cells


def eligible(G,t):
    return {v for v in G if sum(G.degree(u)==1 for u in G[v])>=t+1}


def pack(G,levels,t):
    """Delete t+1 leaves per marked root, then take true-twin quotient."""
    deleted = set()
    assert set(levels)<=eligible(G,t)
    for v in levels:
        leaves = [u for u in G[v] if G.degree(u)==1]
        deleted.update(leaves[:t+1])
    M,cells = quotient(G.subgraph(set(G)-deleted))
    bare = tuple(sum(v not in levels for v in C) for C in cells)
    T = tuple(tuple(sum(levels.get(v,-1)==j for v in C) for C in cells)
              for j in range(max(levels.values(),default=-1)+1))
    assert all(any(row) for row in T)
    return State(M,bare,(),T)


def unpack(A,t):
    """Reconstruct marked graph (only defined on S-normal states)."""
    assert not A.S
    G=nx.Graph(); levels={}; roots=[]
    for i,b in enumerate(A.bare):
        R=[]
        for _ in range(b):
            v=len(G); G.add_node(v); R.append(v)
        for j,row in enumerate(A.T):
            for _ in range(row[i]):
                v=len(G); G.add_node(v); R.append(v); levels[v]=j
                for _ in range(t+1):
                    G.add_edge(v,len(G))
        assert R
        G.add_edges_from(combinations(R,2)); roots.append(R)
    for i,j in A.M.edges:
        G.add_edges_from((u,v) for u in roots[i] for v in roots[j])
    return G,levels


def swap(A):
    return State(A.M,A.bare,A.T,A.S)


def weight(A,s,t):
    return sum(A.bare)+(s+2)*sum(map(sum,A.S))+(t+2)*sum(map(sum,A.T))


def check_state(A,s,t,n):
    assert nx.is_connected(A.M) and stats(A.M)[0]==0
    assert all(x>=0 for x in A.bare)
    assert all(any(row) and min(row)>=0 for row in (*A.S,*A.T))
    assert all(A.bare[i]+sum(row[i] for row in (*A.S,*A.T))>0 for i in A.M)
    assert weight(A,s,t)==n


def left(A,s,t):
    """Sign-reversing involution, None denotes fixed point."""
    # First cancel bare overflow + S tokens by toggling the top vector.
    extra=tuple(b//(s+2) for b in A.bare)
    if any(extra):
        return State(A.M,tuple(b-(s+2)*e for b,e in zip(A.bare,extra)),A.S+(extra,),A.T)
    if A.S:
        return State(A.M,tuple(b+(s+2)*e for b,e in zip(A.bare,A.S[-1])),A.S[:-1],A.T)
    # Now normalized: cancel overfull actual tufts by toggling the top set.
    G,levels=unpack(A,t)
    E=eligible(G,t)
    assert set(levels)<=E
    if not E:
        assert not levels
        return None
    if set(levels)==E:
        j=max(levels.values())
        levels={v:k for v,k in levels.items() if k!=j}
    else:
        j=max(levels.values(),default=-1)+1
        levels.update((v,j) for v in E-set(levels))
    return pack(G,levels,t)


METRICS=Counter()


def bounded(G,s,t,validate=False):
    assert stats(G)[0]<=s and stats(G)[1]<=t
    if len(G)<=2:
        return G.copy()
    A=pack(G,{},t); n=len(G); steps=0
    while True:
        if validate: check_state(A,s,t,n)
        B=left(swap(A),t,s)
        if B is None:
            H,marks=unpack(swap(A),s)
            assert not marks and stats(H)[0]<=t and stats(H)[1]<=s and len(H)==n
            METRICS['max_path']=max(METRICS['max_path'],steps)
            METRICS['bounded_calls']+=1
            METRICS['steps']+=steps
            return H
        B=swap(B)
        if validate:
            check_state(B,s,t,n)
            assert (len(A.S)+len(A.T)-len(B.S)-len(B.T))%2==1
        A=left(B,s,t)
        assert A is not None
        if validate:
            assert (len(A.S)+len(A.T)-len(B.S)-len(B.T))%2==1
        steps+=2


def exact(G,validate=False):
    """Exact-statistic involution by finite bijective subtraction."""
    s,t=stats(G)
    if s==t:
        return G.copy()
    while True:
        H=bounded(G,s,t,validate)
        a,b=stats(H)
        if (a,b)==(t,s):
            return H
        assert a<=t and b<=s and a+b<s+t
        G=exact(H,validate)  # inverse on the lower strata


def reduction(G):
    G=G.copy()
    while len(G)>1:
        old=len(G)
        leaves=[v for v in G if G.degree(v)==1]
        if len(G)==2: return nx.empty_graph(1)
        G.remove_nodes_from(leaves)
        G,_=quotient(G)
        if len(G)==old: break
    return G


def verify(G,rng,all_bounds=False):
    s,t=stats(G); n=len(G)
    H=exact(G,True)
    assert len(H)==n and nx.is_connected(H) and stats(H)==(t,s)
    assert nx.is_isomorphic(reduction(G),reduction(H))
    assert nx.is_isomorphic(G,exact(H,True))
    p=list(G); rng.shuffle(p)
    relabelled=nx.relabel_nodes(G,dict(zip(G,p)))
    assert nx.is_isomorphic(H,exact(relabelled,True))
    if all_bounds and n>=3:
        for a in range(s,n):
            for b in range(t,n):
                K=bounded(G,a,b,True)
                assert nx.is_isomorphic(G,bounded(K,b,a,True))
                assert nx.is_isomorphic(reduction(G),reduction(K))


def main():
    import argparse
    p=argparse.ArgumentParser(); p.add_argument('--all-bounds',action='store_true'); p.add_argument('--random',type=int,default=200)
    args=p.parse_args(); rng=random.Random(921325)
    by_order=Counter()
    for G in nx.graph_atlas_g():
        if G and nx.is_connected(G):
            verify(G,rng,args.all_bounds); by_order[len(G)]+=1
    for _ in range(args.random):
        n=rng.randrange(3,12)
        G=nx.random_labeled_tree(n,seed=rng.randrange(2**32))
        density=rng.choice([.0,.03,.1,.25,.5,.9])
        for u,v in combinations(G,2):
            if rng.random()<density: G.add_edge(u,v)
        verify(G,rng)
    print('atlas connected classes',dict(sorted(by_order.items())))
    print('random connected graphs',args.random)
    print('metrics',dict(METRICS))
    print('PASS: exact involution, relabelling invariance, reduction, and bounded inverses')


if __name__=='__main__': main()
