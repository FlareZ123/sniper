#!/usr/bin/env python3
"""Exact small-graph checks for the undominated-vertex obstruction.
The asymptotic theorem uses no finite enumeration.
"""
from collections import Counter
from itertools import combinations
from random import Random
import networkx as nx


def gain(g, dist, S, D, w, a, f):
    # W(T)-W(G|S-blocks and D). All omitted leaves' internal
    # distances are the same in T and G, and root offsets cancel.
    P = sorted(S | D)
    t = nx.Graph()
    t.add_edges_from((a,s) for s in S)
    t.add_edges_from((u,f[u]) for u in D-{a})
    assert nx.is_tree(t)
    dt = dict(nx.all_pairs_shortest_path_length(t))
    return sum(w[x]*w[y]*(dt[x][y]-dist[x][y]) for x,y in combinations(P,2))


def run():
    rng = Random(20261202)
    count = Counter()
    for g0 in nx.graph_atlas_g():
        if len(g0)<4 or not nx.is_biconnected(g0) or nx.diameter(g0)>4:
            continue
        g = g0.copy()
        Q = set(g)
        dist = dict(nx.all_pairs_shortest_path_length(g))
        opts = [set(ss) for z in range(2,len(g)) for ss in combinations(g,z)
                if all(dist[x][y]<=2 for x,y in combinations(ss,2))
                and all(dist[x][y]<=3 for x in ss for y in Q-set(ss))]
        rng.shuffle(opts)
        for S in opts[:18]:
            D = {x for x in Q-S if set(g[x])&S}
            R = Q-S-D
            if not R or not D:
                continue
            for _ in range(4):
                w = {x:rng.randint(2,7) if x in S else 1 for x in Q}
                n = sum(w.values()); N = n-len(R)
                C = sum(w[t]*(3-dist[v][t]) for v in R for t in S)
                Ld = sum(4-dist[v][u] for v in R for u in D)
                Err = sum(4-dist[v][u] for v,u in combinations(R,2))
                E = sum(g.has_edge(v,u) for v in R for u in D)
                # Explicit graph with attached leaves; exact deficit identity.
                G = g.copy(); idx = len(Q)
                for t in S:
                    for j in range(w[t]-1):
                        G.add_edge(t,idx); idx += 1
                assert len(G)==n and nx.diameter(G)<=4
                DD = dict(nx.all_pairs_shortest_path_length(G))
                def deficit(P):
                    return sum(4-DD[x][y] for x,y in combinations(P,2))
                assert deficit(G)-deficit(set(G)-R)==len(R)*len(S)+C+Ld+Err
                count['deficit identity'] += 1
                for a in D:
                    for s0 in set(g[a])&S:
                        f={u:(s0 if g.has_edge(u,s0) else rng.choice(sorted(set(g[u])&S))) for u in D-{a}}
                        A=gain(g,dist,S,D,w,a,f)
                        assert A>=0
                        assert 2*A>=len(D)-1-E-2*len(S)
                        b={t:w[t]+sum(f[u]==t for u in f) for t in S}
                        assert sum(b.values())==N-1
                        dt=N*(len(S)+1)-len(S)-1+sum(x*x for x in b.values())
                        assert deficit(set(G)-R)==dt+A
                        # Greedy extension, explicit weighted root metric.
                        fR={}
                        for v in sorted(R):
                            t=min(S,key=lambda t:(b[t],t)); fR[v]=t; b[t]+=1
                        dt2=n*(len(S)+1)-len(S)-1+sum(x*x for x in b.values())
                        # Multiply by s to avoid floating point.
                        s=len(S); h=len(R)
                        assert s*(deficit(G)-dt2)>=s*(A+C+Ld-2*h)-2*h*(n-1)
                        count['replacement/extension']+=1
                        for cutoff in (2,3,4,5):
                            H={t for t in S if w[t]>=cutoff}; L=S-H
                            if len(H)<2 or any(g.has_edge(x,y) for x,y in combinations(H,2)):
                                continue
                            m=len(H); dh={z:len(set(g[z])&H) for z in D|L}
                            M=sum(max(0,d-1) for d in dh.values()); q=max(dh.values())
                            assert q*M>=m*(m-1)
                            delta=int(dh[a]>0)
                            assert A+2*len(D)>=2*cutoff*(M-m-len(L)+delta)
                            count['hypergraph charge']+=1
                            if dh[a]!=q or set(g[a])&(D|R):
                                continue
                            J=set(g[a])&H
                            good={t for t in J if not(set(g[t])&L)
                                  and all(dh[z]==1 for z in set(g[t])&(D-{a}))}
                            K=len(S)-len(good)
                            eps=M-m+1
                            assert K<=2*len(L)+14*eps
                            for v in R:
                                dv=sum(4-dist[v][u] for u in D)
                                assert dv>=2*len(good)+len(set(g[v])&D)
                            count['good support witness']+=1
                            if all(dist[v][t]==3 for v in R for t in H):
                                # Heavy-first assignment gives unused edge gains.
                                ff={u:(s0 if s0 in g[u] else min(set(g[u])&H) if set(g[u])&H else min(set(g[u])&S)) for u in D-{a}}
                                if s0 in H:
                                    AA=gain(g,dist,S,D,w,a,ff)
                                    assert AA>=3*len(good-{s0})
                                    count['final unused edge']+=1
                # Reclassifying one support as center: remove its leaves and
                # bare vertices without a neighbor among the other supports.
                for x in S:
                    S2=S-{x}
                    if not(set(g[x])&S2):
                        continue
                    D2={u for u in D if set(g[u])&S2}|{x}
                    s0=min(set(g[x])&S2)
                    f={u:(s0 if s0 in g[u] else min(set(g[u])&S2)) for u in D2-{x}}
                    w2=dict(w); w2[x]=1
                    assert gain(g,dist,S2,D2,w2,x,f)>=0
                    count['light hub reclassification']+=1
    # Structured examples realizing the last witness-path branch, which
    # does not occur in the sampled atlas cores.
    for m in range(2,31):
        for h in (1,2,3,7):
            H=set(range(m)); light=m; a=m+1; x=m+2; xx=m+3
            Z=set(range(m+4,2*m+4)); R=set(range(2*m+4,2*m+4+h))
            S=H|{light}; D=Z|{a,x,xx}; g=nx.Graph()
            g.add_edges_from((a,t) for t in S)
            g.add_edges_from((t,z) for t,z in zip(sorted(H),sorted(Z)))
            g.add_edges_from((x,z) for z in Z)
            g.add_edges_from((light,u) for u in (x,xx))
            g.add_edges_from((v,u) for v in R for u in (x,xx))
            assert nx.is_biconnected(g) and nx.diameter(g)<=4
            dist=dict(nx.all_pairs_shortest_path_length(g))
            assert all(dist[v][t]==3 for v in R for t in H)
            w={t:(8 if t in H else 2 if t==light else 1) for t in g}
            assert all(dist[t][z]<=3 for t in S for z in D|R)
            for s0 in H:
                f={u:(s0 if s0 in g[u] else min(set(g[u])&H) if set(g[u])&H else min(set(g[u])&S)) for u in D-{a}}
                assert gain(g,dist,S,D,w,a,f)>=3*(m-1)
                count['structured final unused edge']+=1
    return count


if __name__=='__main__':
    print(dict(run()))
