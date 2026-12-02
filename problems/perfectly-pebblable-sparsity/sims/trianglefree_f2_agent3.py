#!/usr/bin/env python3
"""Exact and constructive diagnostics for trianglefree 3-colour F2 slack.
Requires Python 3 and networkx. Deterministic seed; no graph files needed.
The analytic proof handles all orders; this script checks its identities,
marked-path estimate and witnesses on diverse finite examples.
"""
import collections
import itertools
import random
import networkx as nx

R = random.Random(39173)
counts = collections.Counter()
min_slack = None

def score(G, S):
    return len(S) + 2 * nx.number_connected_components(G.subgraph(S))

def exact(G):
    G = nx.convert_node_labels_to_integers(G)
    n = len(G)
    adj = [sum(1 << v for v in G[u]) for u in G]
    best = n + 2 if n else 0
    for mask in range(1, 1 << n):
        s = mask.bit_count()
        if 3 * s <= best:
            continue
        left, c = mask, 0
        while left:
            q = left & -left
            left ^= q
            c += 1
            while q:
                bit = q & -q
                q ^= bit
                x = bit.bit_length() - 1
                t = adj[x] & left
                q |= t
                left ^= t
        best = max(best, s + 2*c)
    return best

def col3(G):
    # First try DSATUR, then exact backtracking if needed.
    cc = nx.coloring.greedy_color(G, strategy='saturation_largest_first')
    if max(cc.values(), default=-1) <= 2:
        return cc
    c = {}
    def go():
        if len(c) == len(G):
            return True
        v = max((x for x in G if x not in c),
                key=lambda x: (len({c[y] for y in G[x] if y in c}), G.degree(x)))
        forbidden = {c[y] for y in G[v] if y in c}
        for k in range(3):
            if k not in forbidden:
                c[v] = k
                if go():
                    return True
                del c[v]
        return False
    return c if go() else None

def w(x):
    return 3 if x == 0 else 1 if x == 1 else 0

def delta(x):
    return w(x) + x - 2

def colour_ledger(G, c):
    parts = [{v for v in G if c[v] == a} for a in range(3)]
    deg = {v: [sum(c[u] == a for u in G[v]) for a in range(3)] for v in G}
    sigma = sum(delta(deg[v][a]) for v in G for a in range(3) if a != c[v])
    S = {}
    for a,b in itertools.permutations(range(3),2):
        support = parts[a] | {v for v in parts[b] if deg[v][a] <= 1}
        S[a,b] = score(G,support)
        assert S[a,b] == 3*len(parts[a]) + sum(w(deg[v][a]) for v in parts[b])
        counts['stars'] += 1
    assert sum(S.values()) == 10*len(G)-2*G.number_of_edges()+sigma
    for a,b in itertools.combinations(range(3),2):
        assert S[a,b]-S[b,a] == len(parts[a])-len(parts[b])+sum(delta(deg[v][a]) for v in parts[b])-sum(delta(deg[v][b]) for v in parts[a])
    return parts,deg,sigma,S

def max2_pair(G, S):
    F, O, support = 0, 0, set()
    for C in nx.connected_components(G.subgraph(S)):
        J = G.subgraph(C)
        k = len(C)
        if all(d == 2 for _,d in J.degree()):
            assert k >= 4 and k % 2 == 0
            # Any BFS bipartition is a maximum alternating support.
            col = nx.bipartite.color(J)
            T = {v for v in C if col[v] == 0}
            F += 3*k//2
        else:
            end = min((v for v in C if J.degree(v)<=1),key=str)
            path=[end]
            while True:
                ns=[v for v in J[path[-1]] if len(path)==1 or v!=path[-2]]
                if not ns:
                    break
                assert len(ns)==1
                path.append(ns[0])
            assert len(path)==k
            T=set(path[::2])
            if k%2 == 0:
                T.add(path[-1])
                F += 3*k//2+1
            else:
                O+=1
                F += 3*(k+1)//2
        support.update(T)
    assert score(G,support)==F
    return F,O,support

def pair_marking(G, c):
    parts,deg,sigma,S=colour_ledger(G,c)
    assert all(max(d)<=2 for d in deg.values())
    f0=max(S.values(),default=0)
    pairs={}
    for a,b in itertools.combinations(range(3),2):
        F,O,SS=max2_pair(G,parts[a]|parts[b])
        nontriv=sum(len(C)>=3 and len(C)%2==1 for C in nx.connected_components(G.subgraph(parts[a]|parts[b])))
        assert 2*F-S[a,b]-S[b,a]==nontriv
        pairs[a,b]=F,O
        f0=max(f0,F)
    assert sum(O for F,O in pairs.values())==sigma+sum(2*F-S[a,b]-S[b,a] for (a,b),(F,O) in pairs.items())
    ep={}
    for v in G:
        ep[v]=sum(2-deg[u][3-c[u]-c[v]] for u in G[v])
    assert sum(ep.values())==sum(2*sum(deg[v])-2*deg[v][(c[v]+1)%3]*deg[v][(c[v]+2)%3] for v in G)
    g2={v:max(0,6-G.degree(v)-2*ep[v]) for v in G}
    n4=sum(G.degree(v)==4 for v in G)
    z=sum(sorted(deg[v])==[0,0,2] for v in G)
    assert sum(g2.values())>=n4-2*z
    selected_weight=0
    for a in range(3):
        P={v for v in parts[a] if g2[v]>0}
        conflict=nx.Graph(); conflict.add_nodes_from(P)
        for v in P:
            near=nx.single_source_shortest_path_length(G,v,cutoff=3)
            conflict.add_edges_from((v,u) for u in P if v!=u and u in near)
        assert max(dict(conflict.degree()).values(),default=0)<=20
        col=nx.coloring.greedy_color(conflict,strategy='largest_first')
        classes=collections.defaultdict(set)
        for v,k in col.items(): classes[k].add(v)
        R0=max(classes.values(),key=lambda X:sum(g2[v] for v in X),default=set())
        weight=sum(g2[v] for v in R0)
        selected_weight+=weight
        assert 21*weight>=sum(g2[v] for v in P)
        M=set().union(*(set(G[v]) for v in R0)) if R0 else set()
        assert len(M)==sum(G.degree(v) for v in R0) and G.subgraph(M).number_of_edges()==0
        b,d=[x for x in range(3) if x!=a]
        F,O=pairs[b,d]
        Fprime,_,Sp=max2_pair(G,(parts[b]|parts[d])-M)
        assert 2*(F-Fprime)<=len(M)+2*sum(ep[v] for v in R0)+O
        witness=Sp|R0
        assert score(G,witness)==Fprime+3*len(R0)
        assert 2*score(G,witness)>=2*F+weight-O
        f0=max(f0,score(G,witness))
        counts['marked_pair_witnesses']+=1
        counts['selected_marks']+=len(M)
    h0=3*f0-5*len(G)+G.number_of_edges()
    assert selected_weight<=2*h0
    assert n4<=46*h0
    counts['max2_pair_graphs']+=1
    return f0

def test(G,c):
    global min_slack
    n,e=len(G),G.number_of_edges()
    assert all(c[u]!=c[v] for u,v in G.edges())
    assert not any(nx.triangles(G).values())
    parts,deg,sigma,S=colour_ledger(G,c)
    if n<=17:
        F=exact(G); h=3*F-5*n+e
        assert sigma<=2*h
        assert max(map(len,parts))-min(map(len,parts))<=h
        assert 10992*h>=n
        if max(dict(G.degree()).values(),default=0)<=3:
            assert 28*h>=n
        min_slack=h if min_slack is None else min(min_slack,h)
        counts['exact_graphs']+=1
    # High-degree peeling and removal of high pair-degree vertices.
    H=G.copy()
    while True:
        v=next((v for v,d in H.degree() if d>=5),None)
        if v is None:break
        H.remove_node(v)
        counts['high_degree_deletions']+=1
    _,hd,hs,_=colour_ledger(H,c)
    B={v for v in H if max(hd[v])>=3}
    assert len(B)<=hs
    J=H.copy();J.remove_nodes_from(B)
    assert H.number_of_edges()-J.number_of_edges()>=1.5*len(B)
    lo=pair_marking(J,c)
    hh=3*lo-5*len(J)+J.number_of_edges()
    assert sum(J.degree(v)==4 for v in J)<=46*hh
    if n<=17:
        assert sum(H.degree(v)==4 for v in H)<=378*h
    counts['graphs']+=1

def random_tripart(n, cap=4, balanced=False):
    G=nx.empty_graph(n); c={v:v%3 for v in G}
    edges=[(u,v) for u,v in itertools.combinations(G,2) if c[u]!=c[v]]
    R.shuffle(edges)
    for u,v in edges:
        if G.degree(u)>=cap or G.degree(v)>=cap or set(G[u])&set(G[v]): continue
        if balanced and (sum(c[x]==c[v] for x in G[u])>=2 or sum(c[x]==c[u] for x in G[v])>=2):continue
        if R.random()<0.8: G.add_edge(u,v)
    return G,c

def main():
    for G in nx.graph_atlas_g():
        if any(nx.triangles(G).values()):continue
        c=col3(G)
        if c is not None:
            test(G,c); counts['atlas']+=1
    for i in range(240):
        n=8+i%10 if i<160 else 30+3*(i%13)
        G,c=random_tripart(n,cap=4 if i%3 else 7,balanced=i%2==0)
        test(G,c);counts['generated']+=1
    # Paths and even cycles: exhaust every independent deletion mask.
    for iscycle in (False,True):
        for n in range(1,14):
            if iscycle and (n<4 or n%2):continue
            G=nx.cycle_graph(n) if iscycle else nx.path_graph(n)
            F,O,_=max2_pair(G,set(G))
            assert F==exact(G)
            for mask in range(1<<n):
                M={v for v in G if mask>>v&1}
                if G.subgraph(M).number_of_edges():continue
                Fprime,_,_=max2_pair(G,set(G)-M)
                ends=sum(2-G.degree(v) for v in M)
                assert 2*(F-Fprime)<=len(M)+2*ends+O
                counts['exact_independent_mark_masks']+=1
    print(dict(counts),'minimum exact slack (including empty)',min_slack,'PASS')
if __name__=='__main__':main()
