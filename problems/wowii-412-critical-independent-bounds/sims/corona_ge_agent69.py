#!/usr/bin/env python3
"""Independent exact graph-atlas and planted unique-MIS diagnostics.
NetworkX >=3. No solver oracle is used for the constructed total dominating set.
The Gallai--Edmonds decomposition is computed by deletion/matching tests.
"""
import itertools
import random
from collections import Counter
import networkx as nx


def mm(G):
    return nx.max_weight_matching(G, maxcardinality=True)


def core_corona(G):
    """Independent exhaustive maximum-independent-set computation for small graphs."""
    vs = sorted(G)
    n = len(vs)
    ix = {v: i for i,v in enumerate(vs)}
    adj = [sum(1 << ix[w] for w in G[v]) for v in vs]
    best, union, inter = -1, 0, (1 << n)-1
    def rec(rem, chosen):
        nonlocal best, union, inter
        s = chosen.bit_count()
        if s + rem.bit_count() < best:
            return
        if not rem:
            if s > best:
                best, union, inter = s, chosen, chosen
            elif s == best:
                union |= chosen
                inter &= chosen
            return
        bit = rem & -rem
        i = bit.bit_length()-1
        rec(rem ^ bit, chosen)
        rec((rem ^ bit) & ~adj[i], chosen | bit)
    rec((1 << n)-1, 0)
    return best, {v for i,v in enumerate(vs) if inter >> i & 1}, {v for i,v in enumerate(vs) if union >> i & 1}


def construct(G, C, K, counts):
    """Return TDS of size <= |K| + deficiency of matching B0 into C."""
    W = K-C
    B0 = set(G)-K-{v for w in W for v in G[w]}
    # Distinct tagged copies avoid all collisions.
    H = nx.Graph()
    H.add_nodes_from((0,c) for c in C)
    H.add_nodes_from((1,b) for b in B0)
    H.add_edges_from(((0,c),(1,b)) for b in B0 for c in G[b] if c in C)
    pairs = sorted((x[1],y[1]) if x[0]==0 else (y[1],x[1]) for x,y in mm(H))
    A0 = {c for c,b in pairs}
    B = {b for c,b in pairs}
    roots = C-A0
    missing = B0-B
    assert not any(b in G[c] for c in roots for b in missing)
    # The graph Q represents interaction between matched pairs. Each ordered
    # pair i,j has possible endpoint labels (0=C,1=B).
    Q=nx.Graph(); Q.add_nodes_from(range(len(pairs)))
    for i,j in itertools.combinations(range(len(pairs)),2):
        c,b=pairs[i]; d,e=pairs[j]
        if d in G[b]: Q.add_edge(i,j)
        if c in G[e]: Q.add_edge(i,j)
        if e in G[b]: Q.add_edge(i,j)
    def options(i,j):
        return [(s,t) for s,t in [(1,0),(0,1),(1,1)] if pairs[j][t] in G[pairs[i][s]]]
    mark={i for i,(c,b) in enumerate(pairs) if set(G[b]) & roots}
    # No B0 vertex is adjacent to W. A mark is externally supported by a root.
    nu=len(mm(Q))
    D={i for i in Q if len(mm(Q.subgraph(set(Q)-{i})))==nu}
    A={j for i in D for j in Q[i]}-D
    E=set(Q)-D-A
    comps=list(nx.connected_components(Q.subgraph(D)))
    P=nx.Graph(); P.add_nodes_from((0,a) for a in A);P.add_nodes_from((1,t) for t in range(len(comps)))
    edge_witness={}
    for a in A:
        for t,T in enumerate(comps):
            witnesses=[(s,i,r) for i in T if Q.has_edge(a,i) for s,r in options(a,i)]
            if witnesses:
                witness=min(witnesses)
                edge_witness[a,t]=witness
                P.add_edge((0,a),(1,t),weight=int(witness[0]==0))
    Z=mm(P); assert len(Z)==len(A)
    assignment={}
    def setbit(i,s):
        assert i not in assignment or assignment[i]==s
        assignment[i]=s
    def pair(i,j):
        s,t=options(i,j)[0];setbit(i,s);setbit(j,t)
    def perfect(nodes):
        m=mm(Q.subgraph(nodes));assert 2*len(m)==len(nodes)
        for i,j in m:pair(i,j)
    perfect(E)
    used=set()
    for x,y in Z:
        if x[0]==1:x,y=y,x
        a,t=x[1],y[1];s,i,r=edge_witness[a,t]
        setbit(a,s);setbit(i,r);perfect(comps[t]-{i});used.add(t)
        counts['separator_match']+=1
    for t,T in enumerate(comps):
        if t in used:continue
        marks=mark&T
        if marks:
            i=min(marks);setbit(i,1);perfect(T-{i});counts['mark']+=1;continue
        special=next(((i,j) for i,j in Q.subgraph(T).edges if (1,1) in options(i,j)),None)
        if special is not None:
            u,v=special
            m1=mm(Q.subgraph(T-{u})); m2=mm(Q.subgraph(T-{v}))
            assert len(m1)==len(m2)==(len(T)-1)//2
            canonical=lambda M:{frozenset(x) for x in M}
            F=nx.Graph(); F.add_edges_from([tuple(x) for x in canonical(m1)^canonical(m2)])
            path=nx.shortest_path(F,u,v); assert len(path)%2==1
            labels=[options(i,j)[0] for i,j in zip(path,path[1:])]+[(1,1)]
            z=next(i for i in range(len(path)) if labels[i-1][1]==labels[i][0]==1)
            n=len(path); p,q,r=path[(z-1)%n],path[z],path[(z+1)%n]
            setbit(p,labels[(z-1)%n][0]);setbit(q,1);setbit(r,labels[z][1])
            other=[path[(z+k)%n] for k in range(2,n-1)]
            for i,j in zip(other[::2],other[1::2]):pair(i,j)
            # The matching missing u covers the complement of the path internally.
            perfect(T-set(path));counts['odd_cycle_with_B_edge']+=1;continue
        # Any independent, unmarked closed set of B labels could be swapped
        # into a maximum independent set; here no B edge is internal.
        attach=next(((a,i) for a in A for i in T if Q.has_edge(a,i) and (0,1) in options(a,i)),None)
        assert attach is not None, (G.edges, C, K, T, pairs)
        a,i=attach;assert assignment[a]==0
        setbit(i,1);perfect(T-{i});counts['outgoing_attachment']+=1
    assert len(assignment)==len(pairs)
    S=W|{pairs[i][s] for i,s in assignment.items()}
    # Initially selected B with a root neighbor requires selecting at least
    # one root. Roots with no initial selected neighbor are handled by adding
    # a matched B (whose mate is selected) or an already W-dominated vertex.
    initial=set(S)
    for c in sorted(roots):
        if set(G[c])&initial:
            S.add(c)
        else:
            b=next(iter(G[c]));assert b not in missing
            S.add(b)
    for b in missing:
        S.add(next(c for c in G[b] if c in C))
    assert len(S)<=len(K)+len(missing)
    assert all(set(G[v])&S for v in G), (G.edges,C,K,S,missing)
    counts['deficiency_'+str(len(missing))]+=1
    return S,len(missing)


def main():
    counts=Counter(); atlas=0;ke=0;strong=0;random_valid=0
    for G in nx.graph_atlas_g():
        if not len(G) or any(d==0 for _,d in G.degree):continue
        a,C,K=core_corona(G)
        S,delta=construct(G,C,K,counts)
        atlas+=1
        if a+len(mm(G))==len(G):
            ke+=1;assert delta==0 and len(S)<=len(K)
        if not delta:strong+=1
    rng=random.Random(690412)
    for trial in range(2500):
        k=rng.randrange(2,9); m=rng.randrange(1,11)
        G=nx.empty_graph(k+m)
        for i in range(k,k+m):
            for c in rng.sample(range(k),rng.randrange(2,k+1)):G.add_edge(i,c)
        p=rng.random()*0.8
        for i,j in itertools.combinations(range(k,k+m),2):
            if rng.random()<p:G.add_edge(i,j)
        if any(d==0 for _,d in G.degree):continue
        a,C,K=core_corona(G)
        if C!=set(range(k)) or K!=C:continue
        S,delta=construct(G,C,K,counts);random_valid+=1
        if a+len(mm(G))==len(G):assert delta==0 and len(S)<=len(K)
    # Directly plant a factor-critical odd directed cycle with a B-B chord,
    # and a pair-separator example. The planted graphs are checked rather than
    # assumed unique.
    for k in [3,5,7,9,11]:
        G=nx.empty_graph(2*k)
        for i in range(k): G.add_edge(k+i,i);G.add_edge(k+i,(i+1)%k)
        G.add_edge(k,k+1)
        a,C,K=core_corona(G); assert C==K==set(range(k))
        S,d=construct(G,C,K,counts);assert d==0 and len(S)<=k
    print('atlas isolate-free graphs',atlas,'KE',ke,'zero-deficiency',strong)
    print('planted unique-MIS random valid',random_valid,'odd-cycle plants 5')
    print('branches',dict(sorted(counts.items())))
    print('PASS: every constructed set totally dominates, within claimed budget')

if __name__=='__main__':main()
