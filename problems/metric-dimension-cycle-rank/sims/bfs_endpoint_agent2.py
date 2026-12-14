import networkx as nx,random,itertools as it,sys
from collections import Counter

def data(G,r,d=None):
    if d is None:d=dict(nx.all_pairs_shortest_path_length(G))
    h=d[r];T=nx.bfs_tree(G,r)
    F=[(u,v) for u,v in G.edges if not T.has_edge(u,v) and not T.has_edge(v,u)]
    return d,h,F

def fractional(G,r,d=None):
    d,h,F=data(G,r,d);coords=[]
    for u,v in F:
        if h[u]>h[v]:u,v=v,u
        t=1 if h[u]==h[v] else 3
        coords.append({x:min(4*d[x][u]+t,4*d[x][v]+4-t)-4*h[x] for x in G})
    sig=[tuple(a[x] for a in coords) for x in G]
    assert len(set(sig))==len(G),(list(G.edges),r)
    for x in G:
        assert min(a[x]+8*h[x]-a[r] for a in coords)<=2

def discrete(G,r,A,d=None):
    d,h,F=data(G,r,d);S=set(A)|{r}
    flat=nx.Graph();flat.add_edges_from((u,v) for u,v in F if h[u]==h[v])
    for u,v in F:
        if h[u]!=h[v]:S.add(u if h[u]<h[v] else v)
    for C in nx.connected_components(flat):
        if flat.subgraph(C).number_of_edges()<len(C):
            S.update(C-{min(C,key=lambda v:(v in S,v))})
        else:S.update(C)
    uncovered={v for v in G if v not in S and all(h[u]<h[v] for u in G[v])}
    S.update(uncovered)
    sig=[tuple(d[x][s]-h[x] for s in S) for x in G]
    assert len(set(sig))==len(G),(list(G.edges),r,A,S)
    for x in G:assert min(d[x][s]+h[x]-h[s] for s in S)<=1
    assert len(S)<=len(set(A)|{r})+len(F)+len(uncovered)
    return len(S)-len(set(A)|{r})<=len(F),len(uncovered)==0

def sat(clauses):
    def rec(C):
        while True:
            if not C:return True
            if any(not c for c in C):return False
            unit=next((next(iter(c)) for c in C if len(c)==1),None)
            if unit is None:break
            C=[c-{-unit} for c in C if unit not in c]
        allv=set().union(*C);pure={l for l in allv if -l not in allv}
        if pure:return rec([c for c in C if not c&pure])
        c=min(C,key=len);l=next(iter(c))
        return rec([s-{-l} for s in C if l not in s]) or rec([s-{l} for s in C if -l not in s])
    return rec(clauses)

def endpoint_clauses(G,r,b,d=None):
    d,h,F=data(G,r,d);C=[]
    for x,y in it.combinations(G,2):
        k=h[x]-h[y]
        if d[b][x]-d[b][y]!=k:continue
        cl=set()
        for i,(u,v) in enumerate(F,1):
            a=d[u][x]-d[u][y]!=k;z=d[v][x]-d[v][y]!=k
            if a and z:break
            if a:cl.add(i)
            if z:cl.add(-i)
        else:C.append(frozenset(cl))
    return C

def build(rng,mode):
    if mode=='ears':
        n=rng.randrange(3,10);H=nx.cycle_graph(n);i=n
        for j in range(rng.randrange(1,15)):
            u,v=rng.sample(list(H),2)
            if rng.random()<.7:v=rng.choice(list(H[u]))
            L=rng.randrange(1,9)
            if H.has_edge(u,v):L=max(2,L)
            P=[u]+list(range(i,i+L-1))+[v];i+=L-1;H.add_edges_from(zip(P,P[1:]))
    else:
        n=rng.randrange(2,12);pairs=[(u,(u+1)%n) for u in range(n)]
        for _ in range(rng.randrange(0,13)):pairs.append(tuple(rng.sample(range(n),2)))
        H=nx.Graph();H.add_nodes_from(range(n));i=n
        for u,v in pairs:
            L=rng.randrange(1,11)
            if H.has_edge(u,v):L=max(2,L)
            P=[u]+list(range(i,i+L-1))+[v];i+=L-1;H.add_edges_from(zip(P,P[1:]))
    assert nx.is_biconnected(H)
    return H

def main():
    counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_biconnected(G):continue
        d=dict(nx.all_pairs_shortest_path_length(G))
        for r in G:
            fractional(G,r,d);counts['atlas fractional roots']+=1
            for b in G:
                if b==r:continue
                ok,zero=discrete(G,r,{r,b},d);counts['atlas pairs']+=1;counts['atlas discrete within c']+=ok;counts['atlas no uncovered hard sink']+=zero
                assert sat(endpoint_clauses(G,r,b,d)),(list(G.edges),r,b)
    print(dict(counts),flush=True)
    for mode in ('ears','kernel'):
        rng=random.Random(9384);C=Counter()
        for _ in range(int(sys.argv[1]) if len(sys.argv)>1 else 1500):
            G=build(rng,mode);r,b=rng.sample(list(G),2);d=dict(nx.all_pairs_shortest_path_length(G))
            fractional(G,r,d);ok,zero=discrete(G,r,{r,b},d);C['tested']+=1;C['discrete within c']+=ok;C['no uncovered hard sink']+=zero
            assert sat(endpoint_clauses(G,r,b,d)),(list(G.edges),r,b)
        print(mode,dict(C),flush=True)
if __name__=='__main__':main()
