#!/usr/bin/env python3
"""Constructive checks for the fixed {1,3} C8 theorems (networkx >= 2.8).
No exhaustive-search claim; every successful output is checked on literal edges.
"""
from collections import Counter
import itertools
import random
import networkx as nx


def edge(u, v):
    return (u, v) if u < v else (v, u)


def h1(G):
    H = nx.Graph()
    H.add_nodes_from(G)
    H.add_edges_from((u, v) for u, v in G.edges if G.degree(u)%2 == G.degree(v)%2)
    return H


def check(G, labels):
    assert set(labels) == {edge(u,v) for u,v in G.edges}
    assert set(labels.values()) <= {0,1}
    W = {u: (G.degree(u)+2*sum(labels[edge(u,v)] for v in G[u]))%8 for u in G}
    assert all(W[u] != W[v] for u,v in G.edges), (G.edges,labels,W)
    return len(labels)


def parity_complete(G, p, fixed=None):
    """All prescribed bits at vertices; complete using a spanning forest."""
    labels = dict(fixed or {})
    U = nx.Graph()
    U.add_nodes_from(G)
    r = dict(p)
    for u,v in G.edges:
        e=edge(u,v)
        if e in labels:
            r[u] ^= labels[e]
            r[v] ^= labels[e]
        else:
            labels[e]=0
            U.add_edge(u,v)
    for C in nx.connected_components(U):
        root=min(C)
        T=list(nx.bfs_edges(U,root))
        for u,v in reversed(T):
            labels[edge(u,v)]=r[v]
            r[u]^=r[v]
            r[v]=0
        if r[root]:
            return None
    assert all(sum(labels[edge(u,v)] for v in G[u])%2 == p[u] for u in G)
    return labels


def elementary_and_mod4(G):
    """Connected G: return H1, an elementary coloring, a mod4 solution or None."""
    H=h1(G)
    if not nx.is_bipartite(H):
        return None
    c=nx.bipartite.color(H)
    odd=next((C for C in nx.connected_components(H) if len(C)%2),None)
    if sum(c.values())%2:
        if odd is None:
            return None
        for v in odd: c[v]^=1
    p={v:c[v]^(G.degree(v)//2%2) for v in G}
    if sum(p.values())%2:
        if odd is None:
            return H,c,None
        for v in odd: c[v]^=1
        p={v:c[v]^(G.degree(v)//2%2) for v in G}
    ans=parity_complete(G,p)
    assert ans is not None
    return H,c,ans


def matching_euler(G,H,c,matching,special=None):
    """If special, it is the H1-leaf endpoint of an exceptional matched edge."""
    matching=sorted(edge(u,v) for u,v in matching)
    assert len(matching)*2==len(G)
    assert len({v for e in matching for v in e})==len(G)
    p={v:c[v]^(G.degree(v)//2%2) for v in G}
    if sum(p.values())%2:
        assert special is not None and H.degree(special)==1
        p[special]^=1
    else:
        assert special is None
    pair={v:i for i,e in enumerate(matching) for v in e}
    sign={v:(1 if v==e[0] else -1) for e in matching for v in e}
    K=nx.MultiGraph(); K.add_nodes_from(range(len(matching)))
    for u,v in G.edges:
        if pair[u]!=pair[v]: K.add_edge(pair[u],pair[v],key=edge(u,v))
    assert nx.is_eulerian(K)
    tour=list(nx.eulerian_circuit(K,keys=True))
    def sig(i,e):
        v=next(v for v in e if pair[v]==i)
        return sign[v]
    exceptional=None if special is None else pair[special]
    same=[]; used=set()
    for i,_,e in tour:
        choose=i!=exceptional and i not in used
        same.append(1 if choose else -1)
        used.add(i)
    spins=[1]
    for j in range(1,len(tour)):
        i,_,e=tour[j]
        prev=tour[j-1][2]
        spins.append(same[j]*sig(i,e)*sig(i,prev)*spins[-1])
    i,_,e=tour[0]; prev=tour[-1][2]
    assert spins[0]==same[0]*sig(i,e)*sig(i,prev)*spins[-1]
    labels={e:(spins[j]+1)//2 for j,(_,_,e) in enumerate(tour)}
    for u,v in matching:
        if u==special: u,v=v,u
        labels[edge(u,v)]=p[u]^(sum(labels[edge(u,w)] for w in G[u] if w!=v)%2)
    assert all(sum(labels[edge(u,v)] for v in G[u])%2==p[u] for u in G)
    return labels


def boundary_leaf(G,H,c,u):
    """Exact fixed-color, one-defect boundary test for an H1 leaf."""
    assert H.degree(u)==1
    v=next(iter(H[u])); p={w:c[w]^(G.degree(w)//2%2) for w in G}
    assert sum(p.values())%2
    p[u]^=1
    U=G.copy(); U.remove_nodes_from([u,v]); groups=[]
    for C in nx.connected_components(U):
        B=[(edge(u,w),1) for w in sorted(C) if G.has_edge(u,w)]
        B += [(edge(v,w),-1) for w in sorted(C) if G.has_edge(v,w)]
        q=sum(s==-1 for _,s in B)
        b=(sum(p[w] for w in C)+q)%2
        assert b<=len(B)
        groups.append((B,b))
    q=G.degree(v)-1; a=G.degree(u)-1
    D=a-3*q+2*sum(b for B,b in groups)
    assert D%4==0
    if D%8==0:
        k=next((k for k,(B,b) in enumerate(groups) if b+2<=len(B)),None)
        if k is None: return None
        B,b=groups[k]; groups[k]=(B,b+2)
    fixed={}
    for B,b in groups:
        for j,(e,s) in enumerate(B): fixed[e]=int(j<b)^(s==-1)
    ans=parity_complete(G,p,fixed)
    assert ans is not None
    return ans


def neighborhood(G,H,c,v):
    """Nonseparating closed H1-neighborhood construction."""
    N=sorted(H[v]); D=G.degree(v)
    assert D>=3 and N and all(G.degree(u)>=2 for u in N)
    R=G.copy(); R.remove_nodes_from([v]+N)
    assert len(R)>0 and nx.is_connected(R)
    assert not any(G.has_edge(u,w) for u,w in itertools.combinations(N,2))
    c=dict(c)
    if D%2==0 and c[N[0]]!=0:
        for u in nx.node_connected_component(H,v): c[u]^=1
    p={u:c[u]^(G.degree(u)//2%2) for u in G}
    assert sum(p.values())%2
    p[v]^=1
    star=sorted(G[v]); x={u:0 for u in star}
    if D%2==0:
        red=(-D//2)%4
        for u in star[:red]: x[u]=1
    else:
        cubic=[u for u in N if G.degree(u)==3]
        free=[u for u in star if u not in cubic]
        for u in cubic: x[u]=p[u]
        if sum(x.values())%2!=p[v]:
            if free: x[free[0]]=1
            else:
                b=p[cubic[0]]; assert all(p[u]==b for u in cubic)
                rigid=(3+2*(2-b))%8
                for count in (1,3):
                    for j,u in enumerate(star): x[u]=b^(j<count)
                    if (D+2*sum(x.values()))%8!=rigid: break
                else: assert False
    assert sum(x.values())%2==p[v]
    W=(D+2*sum(x.values()))%8
    fixed={edge(v,u):x[u] for u in star}
    for u in N:
        rest=sorted(w for w in G[u] if w!=v)
        t=next((t for t in range(len(rest)+1) if (x[u]+t)%2==p[u]
                and (G.degree(u)+2*(x[u]+t))%8!=W),None)
        assert t is not None,(D,u,G.degree(u),p[u],x[u],W)
        for j,w in enumerate(rest): fixed[edge(u,w)]=int(j<t)
    ans=parity_complete(G,p,fixed)
    assert ans is not None
    return ans


def inspect(G, stats):
    if len(G)<3 or not nx.is_connected(G): return
    out=elementary_and_mod4(G)
    if out is None: return
    H,c,ans=out
    stats['elementary']+=1
    if ans is not None:
        stats['mod4']+=1; stats['edges']+=check(G,ans); return
    stats['parity_bad']+=1
    assert all(len(C)%2==0 for C in nx.connected_components(H))
    found=False
    M=nx.max_weight_matching(H,maxcardinality=True)
    if 2*len(M)==len(G):
        for u in H:
            if H.degree(u)!=1: continue
            v=next(iter(H[u]))
            if (G.degree(u)-G.degree(v))%4==2:
                a=matching_euler(G,H,c,M,u)
                stats['euler']+=1;stats['edges']+=check(G,a);found=True;break
    if all(H.degree(u)==1 for u in H): assert found
    for u in H:
        if H.degree(u)!=1: continue
        for flip in [False,True]:
            cc=dict(c)
            if flip:
                for w in nx.node_connected_component(H,u): cc[w]^=1
            a=boundary_leaf(G,H,cc,u)
            if a is not None:
                stats['boundary']+=1;stats['edges']+=check(G,a);found=True;break
        else:continue
        break
    for u in H:
        if G.degree(u)<3 or any(G.degree(v)<2 for v in H[u]):continue
        R=G.copy();R.remove_nodes_from([u]+list(H[u]))
        if len(R) and nx.is_connected(R):
            a=neighborhood(G,H,c,u)
            stats['neighborhood']+=1;stats['edges']+=check(G,a);found=True;break
    if max(dict(G.degree()).values())<=3: assert found
    if not found: stats['uncovered']+=1


def parity_graph(rng, n, matching_only=False):
    # Four color classes (degree parity, H1 side). Allow all cross-parity
    # edges and same-parity opposite-side edges. Repair degree parities by
    # a parity subgraph of the allowed cross graph, not by repeated sampling.
    if matching_only:
        sizes=[n//4]*4
    else:
        cuts=sorted(rng.sample(range(1,n),3)); sizes=[cuts[0],cuts[1]-cuts[0],cuts[2]-cuts[1],n-cuts[2]]
    cls=[i for i,k in enumerate(sizes) for _ in range(k)]
    N=len(cls); par={v:cls[v]//2 for v in range(N)}
    if sum(par.values())%2: return None
    A=nx.Graph();A.add_nodes_from(range(N)); A.add_edges_from((u,v) for u in A for v in A if u<v and par[u]!=par[v])
    G=nx.Graph();G.add_nodes_from(A)
    if matching_only:
        for i in [0,2]:
            left=[v for v in G if cls[v]==i];right=[v for v in G if cls[v]==i+1]
            G.add_edges_from(zip(left,right))
    else:
        prob=rng.uniform(.12,.75)
        G.add_edges_from((u,v) for u in G for v in G if u<v and cls[u]^cls[v]==1 and rng.random()<prob)
    prob=rng.uniform(.10,.85)
    G.add_edges_from(e for e in A.edges if rng.random()<prob)
    p={v:par[v]^(G.degree(v)%2) for v in G}
    # Randomly order a spanning tree of the complete cross graph.
    F=nx.Graph();F.add_nodes_from(A); order=list(A.edges);rng.shuffle(order);F.add_edges_from(order)
    repair=parity_complete(F,p)
    assert repair is not None
    for e,b in repair.items():
        if b:
            if G.has_edge(*e):G.remove_edge(*e)
            else:G.add_edge(*e)
    assert all(G.degree(v)%2==par[v] for v in G)
    return G


def main():
    rng=random.Random(471381)
    stats=Counter()
    # Direct matching-only and dense structured nonmatching instances.
    for _ in range(1800):
        n=4*rng.randint(2,14)
        G=parity_graph(rng,n,True)
        if G is not None:inspect(G,stats)
    print('matching-only',dict(stats))
    for _ in range(3500):
        G=parity_graph(rng,rng.randint(8,42))
        if G is not None:inspect(G,stats)
    # Additional sparse and all-odd bipartite instances.
    for _ in range(1500):
        a=rng.randrange(4,16,2);b=rng.randrange(4,16,2)
        G=nx.Graph();G.add_nodes_from(range(a+b));P=rng.uniform(.2,.8)
        A=nx.complete_bipartite_graph(a,b)
        G.add_edges_from(e for e in A.edges if rng.random()<P)
        p={v:1^(G.degree(v)%2) for v in G}
        T=nx.Graph();T.add_nodes_from(A);es=list(A.edges);rng.shuffle(es);T.add_edges_from(es)
        fix=parity_complete(T,p);assert fix is not None
        for e,z in fix.items():
            if z:
                if G.has_edge(*e):G.remove_edge(*e)
                else:G.add_edge(*e)
        inspect(G,stats)
    print('total',dict(stats))
    assert stats['euler']>100 and stats['boundary']>100 and stats['neighborhood']>100
    print('PASS literal {1,3} certificates; uncovered counts are not failures of the palette.')

if __name__=='__main__': main()
