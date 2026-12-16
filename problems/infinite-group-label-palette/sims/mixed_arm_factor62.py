"""Literal construction and independent small Hall checks for mixed-arm factors."""
from itertools import combinations
from random import Random
import networkx as nx


def factor(H, S):
    """Disjoint edges and odd cycles covering S, or None."""
    B = nx.Graph()
    B.add_nodes_from((v, i) for v in H for i in (0, 1))
    for u, v in H.edges:
        B.add_edge((u, 0), (v, 1), weight=int(u in S)+int(v in S))
        B.add_edge((v, 0), (u, 1), weight=int(u in S)+int(v in S))
    M = nx.max_weight_matching(B)
    if not { (v,i) for v in S for i in (0,1) } <= {a for e in M for a in e}:
        return None
    D = nx.DiGraph()
    D.add_nodes_from(H)
    for a,b in M:
        if a[1] == 1: a,b = b,a
        D.add_edge(a[0], b[0])
    edges, cycles = [], []
    for K in nx.weakly_connected_components(D):
        starts = [v for v in K if D.in_degree(v) == 0]
        v = starts[0] if starts else min(K)
        seq = []
        while v not in seq:
            seq.append(v)
            if D.out_degree(v) == 0: break
            v = next(iter(D[v]))
        assert len(seq) == len(K)
        if not starts and len(seq) % 2:
            assert len(seq) >= 3
            cycles.append(seq)
        else:
            edges += list(zip(seq[::2], seq[1::2]))
    def covered(): return {v for e in edges for v in e} | {v for c in cycles for v in c}
    assert S <= covered()
    # Absorb any uncovered vertex adjacent to an odd cycle, and merge
    # adjacent odd cycles. No step loses coverage or creates a new cycle.
    def remove_at(c, v):
        i = c.index(v)
        seq = c[i+1:]+c[:i]
        assert len(seq)%2 == 0
        edges.extend(zip(seq[::2], seq[1::2]))
    while True:
        U = set(H)-covered()
        move = next(((i,v,w) for i,c in enumerate(cycles) for v in c for w in H[v] if w in U), None)
        if move is not None:
            i,v,w = move
            remove_at(cycles.pop(i),v); edges.append((v,w)); continue
        move = next(((i,j,v,w) for i,c in enumerate(cycles) for j,d in enumerate(cycles) if i<j for v in c for w in d if H.has_edge(v,w)), None)
        if move is not None:
            i,j,v,w=move
            remove_at(cycles.pop(j),w); remove_at(cycles.pop(i),v); edges.append((v,w)); continue
        break
    flat = [v for e in edges for v in e]+[v for c in cycles for v in c]
    assert len(set(flat)) == len(flat) and S <= set(flat)
    assert all(H.has_edge(*e) for e in edges)
    assert all(len(c)%2 and all(H.has_edge(c[i-1],v) for i,v in enumerate(c)) for c in cycles)
    return edges, cycles


def construct(H, c, L, k):
    assert k>=3 and all(0<=c[v]<k for v in H)
    assert all(c[u]!=c[v] for u,v in H.edges)
    assert all(L[v]>=1 and (H.degree(v)>0 or L[v]>=2) for v in H)
    S = {v for v in H if L[v]==1 and H.degree(v)>=2}
    F = factor(H, S)
    if F is None: return None
    edges, cycles = F
    E = nx.Graph(H)
    for u,v in E.edges: E[u][v]['col']=0
    first, marker = {}, {}
    def paint(u,v,a): E[u][v]['col']=a
    def ordinary(v): first[v]=c[v]; marker[v]=1
    for u,v in edges:
        paint(u,v,1); ordinary(u); ordinary(v)
    for cyc in cycles:
        v=next(v for v in cyc if c[v]>=2)
        i=cyc.index(v); u=cyc[i-1]; g=c[v]
        j=cyc.index(u); path=cyc[j+1:]+cyc[:j]
        for a,b in zip(path[::2],path[1::2]):
            paint(a,b,1); ordinary(a); ordinary(b)
        paint(u,v,g); first[u]=0; marker[u]=g; first[v]=0; marker[v]=1
    U=set(H)-set(first)
    for v in U:
        first[v]=1-c[v] if c[v]<2 else c[v]
        if L[v]==1:
            assert H.degree(v)==1
            marker[v]=0
        else:
            marker[v]=None
    for v in H:
        prev=v; seq=[first[v]]
        if L[v]>=2:
            seq.append(1 if marker[v] is None else (marker[v]+1)%k)
        while len(seq)<L[v]: seq.append((seq[-2]+1)%k)
        for j,a in enumerate(seq,1):
            w=(v,j); E.add_edge(prev,w,col=a); prev=w
    P={v:[0]*k for v in E}
    for u,v,a in E.edges(data='col'):
        P[u][a]+=1;P[v][a]+=1
    for u,v in E.edges:
        assert any(abs(a-b)==1 for a,b in zip(P[u],P[v])), (u,v,P[u],P[v],H.edges,c,L)
    return E, len(cycles), len(U), sum(H.degree(v)>=2 for v in U)


def hall(H,S):
    # independent-set formulation, direct enumeration for small H only
    for n in range(1,len(S)+1):
        for X in combinations(S,n):
            if any(H.has_edge(u,v) for u,v in combinations(X,2)): continue
            if len({v for u in X for v in H[u]})<n: return False
    return True


def run():
    rng=Random(62120725); success=reject=checks=odd=free=high=edges=0
    def test(H,c,L,k,brute=False):
        nonlocal success,reject,checks,odd,free,high,edges
        S={v for v in H if L[v]==1 and H.degree(v)>=2}
        R=construct(H,c,L,k)
        if brute:
            assert bool(R)==hall(H,S)
            checks+=1
        if R is None: reject+=1; return
        success+=1; E,o,u,h=R; odd+=o;free+=u;high+=h;edges+=E.number_of_edges()
    for H in nx.graph_atlas_g():
        if not H: continue
        c=nx.coloring.greedy_color(H, strategy='DSATUR')
        k=max(3,1+max(c.values()))
        for i in range(4):
            L={v:(rng.randrange(1,5) if H.degree(v) else rng.randrange(2,5)) for v in H}
            test(H,c,L,k,True)
    for i in range(3000):
        k=rng.randrange(3,8); n=rng.randrange(3,45)
        c={v:rng.randrange(k) for v in range(n)}
        H=nx.Graph(); H.add_nodes_from(c); p=rng.random()*.55
        H.add_edges_from((u,v) for u,v in combinations(c,2) if c[u]!=c[v] and rng.random()<p)
        L={v:(1 if H.degree(v) and rng.random()<.55 else rng.randrange(2,7)) for v in H}
        test(H,c,L,k,n<=10)
    # Forced-color nonbipartite strict Hall extension: many degree-two
    # twins of one triangle vertex have long arms; triangle alone covers S.
    H=nx.complete_multipartite_graph(1,1,21)
    c={v:0 if v==0 else 1 if v==1 else 2 for v in H}
    L={v:(1 if v<=2 else 2) for v in H}
    assert not hall(H,{3,4,5}) and hall(H,{0,1,2})
    test(H,c,L,3,True)
    print(dict(success=success,reject=reject,hall_checks=checks,retained_odd_cycles=odd,uncovered_vertices=free,uncovered_high_degree=high,literal_edge_checks=edges))

if __name__=='__main__': run()
