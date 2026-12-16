#!/usr/bin/env python3
"""Finite diagnostics for the productive-corner and double-layer lemmas.

These check new local bookkeeping and cover constructions, not the global
minimality hypothesis. Requires networkx. All tests are deterministic.
"""
from itertools import product, combinations
from collections import Counter
import networkx as nx


def slack_diagnostics():
    ncases = 0
    for n in range(3, 8):
        for word in product(range(4), repeat=n): # absent, cubic, quartic, high
            allowed = [i for i in range(n) if word[i] and word[(i+1)%n]]
            for flags in product((0, 1), repeat=len(allowed)):
                edges = [(i, (i+1)%n) for i, flag in zip(allowed, flags) if flag]
                low = {i for i in range(n) if word[i] in (1, 2)}
                adj = {i: [] for i in low}
                elow = 0
                for i,j in edges:
                    if i in low and j in low:
                        adj[i].append(j); adj[j].append(i); elow += 1
                unseen = set(low); allquartic = set(); bad = False
                while unseen:
                    root = unseen.pop(); stack = [root]; comp = {root}
                    while stack:
                        u = stack.pop()
                        for v in adj[u]:
                            if v in unseen:
                                unseen.remove(v); comp.add(v); stack.append(v)
                    cubics = sum(word[v] == 1 for v in comp)
                    cyc = all(len(adj[v]) == 2 for v in comp)
                    if cubics > 1 or (cyc and cubics):
                        bad = True; break
                    if cubics == 0:
                        allquartic.update(comp)
                if bad: continue
                q = sum(w == 2 for w in word)
                missing = 2*sum(w == 3 for w in word)
                hh = nonproductive = productive = 0
                for i,j in edges:
                    if word[i] == word[j] == 3:
                        missing -= 2; hh += 1
                    elif (word[i] == 3) ^ (word[j] == 3):
                        missing -= 1
                        v = j if word[i] == 3 else i
                        if v in allquartic: nonproductive += 1
                        else: productive += 1
                assert 2*(q-elow) >= nonproductive
                assert 2*(q-elow + missing + hh) >= 2*sum(w==3 for w in word) + missing - productive
                ncases += 1
    return ncases


def face_diagnostics():
    pent = 0; quartic = 0
    for word in product(range(3), repeat=5): # other, P high, low
        c = sum({word[i], word[(i+2)%5]} == {1,2} for i in range(5))
        assert c <= 4; pent += 1
    for sedges in product((0,1), repeat=4):
        eligible = [i for i in range(4) if sedges[i] and sedges[(i+1)%4]]
        for marks in product((0,1), repeat=len(eligible)):
            mark = [0]*4
            for i,b in zip(eligible,marks): mark[i]=b
            transitions = sum(mark[i]!=mark[(i+1)%4] for i in range(4))
            r = 4-sum(sedges)
            assert transitions <= (2*r if r else 4)
            quartic += 1
    return pent,quartic


def lift(S, O=()):
    G=nx.Graph(); G.add_edges_from(O)
    for i,(u,v) in enumerate(S):
        G.add_edge(u,('s',i)); G.add_edge(('s',i),v)
    return G


def cover_ball(G, X, A, centers):
    for u,v in combinations(A,2):
        assert nx.shortest_path_length(G,u,v) >= 3
    ball=set().union(*(set(nx.single_source_shortest_path_length(G,u,cutoff=2))&X for u in A))
    cov=set().union(*(({c}|set(G.neighbors(c)))&X for c in centers))
    assert ball<=cov, (A,centers,ball-cov)
    assert len(centers)<=2*len(A)


def star_diagnostics():
    # p has five S-neighbors; a triple of eligible W has one conflict pair.
    # Enumerate their S-neighborhoods; the first two are disjoint.
    D=tuple(range(5)); W=(5,6,7); p=8; X=set(D+W+(p,))
    ss=[frozenset(s) for k in range(2,5) for s in combinations(D,k)]
    cases=Counter()
    for a,b,c in product(ss,repeat=3):
        if a&b: continue
        S=[(p,i) for i in D]+[(w,i) for w,ds in zip(W,(a,b,c)) for i in ds]
        # Pair conflicts via S; extra slot of singleton a new S edge.
        S1=S+[(W[0],W[1]),(W[2],9)]
        G=lift(S1); XX=X|{9}
        J=nx.Graph(); J.add_nodes_from((p,*W)); J.add_nodes_from(D)
        J.add_edges_from((w,i) for w,ds in zip(W,(a,b,c)) for i in ds)
        J.add_edges_from((p,i) for i in D)
        matching=nx.algorithms.bipartite.maximum_matching(J,top_nodes={p,*W})
        assert all(w in matching for w in (p,*W))
        centers=set(D)-{matching[w] for w in (p,*W)}
        for w in (p,*W): centers.add(next(iter(set(G[w])&set(G[matching[w]]))))
        centers.add(next(iter(set(G[W[2]])&set(G[9]))))
        cover_ball(G,XX,{p,W[0],W[2]},centers); cases['S-pair']+=1
        # Common surviving non-target c0 adjacent to W0,W1 and D0.
        # This cannot remain in a minimum residual by the 6-center cover.
        for d0 in D:
            G=lift(S+[(W[2],9)],[(W[0],10),(W[1],10),(d0,10)])
            # Skip if selected packing not compatible (none should be).
            dp=next(d for d in D if d!=d0)
            centers=(set(D)-{d0,dp})|{10,next(iter(set(G[p])&set(G[dp]))),next(iter(set(G[W[2]])&set(G[9])))}
            cover_ball(G,X|{9},{p,W[0],W[2]},centers);cases['O-pair-meets-D']+=1
        # Singleton with no external slot; match p and singleton into D.
        G=lift(S,[(W[0],10),(W[1],10),(9,10)])
        w3d=next(iter(c)); pd=next(d for d in D if d!=w3d)
        centers=(set(D)-{w3d,pd})|{10,next(iter(set(G[p])&set(G[pd]))),next(iter(set(G[W[2]])&set(G[w3d])))}
        cover_ball(G,X|{9},{p,W[0],W[2]},centers);cases['O-pair-no-singleton-slot']+=1
    return dict(cases)


if __name__=='__main__':
    print('admissible local words:',slack_diagnostics(),flush=True)
    print('pentagon and quartic face words:',face_diagnostics(),flush=True)
    print('double-layer cover cases:',star_diagnostics(),flush=True)
