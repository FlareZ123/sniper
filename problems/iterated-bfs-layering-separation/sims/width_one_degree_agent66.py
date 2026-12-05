import networkx as nx
from functools import lru_cache

@lru_cache(None)
def rank(n, edges, star):
    g=nx.Graph(); g.add_nodes_from(range(n)); g.add_edges_from(edges)
    if n==0: return 0
    def sub(v): return getrank(g.subgraph(v),star)
    cc=list(nx.connected_components(g))
    if len(cc)>1: return max(map(sub,cc))
    if len(edges)==n*(n-1)//2: return 0 if star else n
    best=min(sub(set(g)-{v}) for v in g)
    for v in g:
        dd=nx.single_source_shortest_path_length(g,v)
        best=min(best,max(sub({w for w in dd if dd[w]==i}) for i in set(dd.values())))
    return 1+best

def getrank(g,star):
    g=nx.convert_node_labels_to_integers(g)
    return rank(len(g),tuple(sorted(tuple(sorted(e)) for e in g.edges)),star)

def barrier(s,d):
    q=[0]
    if d%2: q.extend([1,1,0]); rem=d-1
    else: rem=d+2
    for _ in range(rem//2): q.extend([1,0])
    return q+list(range(1,s+1))+list(range(s-1,d-1,-1))

def build(s):
    # r=1; K16 is a valid robust cell graph, max degree <=34.
    X=nx.complete_graph(16); G=nx.Graph(); lab={}; nextid=0
    def vertex(d):
        nonlocal nextid
        v=nextid; nextid+=1; G.add_node(v); lab[v]=d; return v
    def path(u,v,q):
        assert lab[u]==q[0] and lab[v]==q[-1]
        last=u
        for d in q[1:-1]:
            w=vertex(d); G.add_edge(last,w); last=w
        G.add_edge(last,v)
    peak=list(range(s+1))+list(range(s-1,-1,-1))
    sockets={}
    for x in X:
        vv=[]
        for y in X[x]:
            sockets[x,y]=vertex(0); vv.append(sockets[x,y])
        for u,v in zip(vv,vv[1:]): path(u,v,peak)
    bodies=[]
    H=nx.cycle_graph(2*s+1); labels=nx.single_source_shortest_path_length(H,0)
    h=(len(H)-1).bit_length()
    for x,y in X.edges:
        a=vertex(0); path(sockets[x,y],a,peak); path(a,sockets[y,x],peak)
        start=nextid; root=vertex(0); path(a,root,[0,1,0])
        core={v:vertex(labels[v]) for v in H}
        G.add_edges_from((core[u],core[v]) for u,v in H.edges)
        tree={():root}
        for i,v in enumerate(H):
            bits=tuple(map(int,format(i,f'0{h}b')))
            for j in range(1,h):
                k=bits[:j]
                if k not in tree:
                    tree[k]=vertex(0); path(tree[k[:-1]],tree[k],[0,1,0])
            path(tree[bits[:-1]],core[v],barrier(s,labels[v]))
        bodies.append((set(range(start,nextid)),set(core.values())))
    return G,lab,bodies

def main():
    count=0
    for g in nx.graph_atlas_g():
        if not len(g): continue
        d=max(dict(g.degree()).values())
        assert getrank(g,True)<=max(0,d-1)
        assert getrank(g,False)<=d+1
        if not nx.is_bipartite(g): assert getrank(g,False)>=3
        count+=1
    for s in range(2,15):
        for d in range(s+1):
            q=barrier(s,d)
            assert len(q)==2*s+3 and q[-1]==d and set(q)==set(range(s+1))
            assert all(abs(a-b)<=1 for a,b in zip(q,q[1:]))
            flats=[i for i in range(len(q)-1) if q[i]==q[i+1]]
            assert len(flats)==d%2 and all(0<i<len(q)-2 for i in flats)
    print('PASS atlas',count,'barriers',sum(s+1 for s in range(2,15)))
    checks=0
    for s in (2,3,4):
        G,lab,bodies=build(s)
        assert nx.is_connected(G) and not nx.is_bipartite(G)
        assert max(dict(G.degree()).values())==3 and max(nx.core_number(G).values())==2
        assert all(abs(lab[u]-lab[v])<=1 for u,v in G.edges)
        for j in range(s+1):
            H=G.subgraph(v for v in G if lab[v]==j)
            assert max(dict(H.degree()).values(),default=0)<=1
        for m in range(1,s+1):
            for j in range(s+1):
                H=G.subgraph(v for v in G if j<=lab[v]<j+m)
                assert len(H)==0 or nx.is_forest(H)
        for idx in (0,1,59,119):
            body,core=bodies[idx]
            for root in (0,min(bodies[(idx+1)%120][0])):
                assert root not in body
                for drop in (set(),{max(bodies[(idx+2)%120][0])}):
                    K=G.subgraph(set(G)-drop)
                    dist=nx.single_source_shortest_path_length(K,root)
                    levels={dist[v] for v in core}; assert len(levels)==1
                    D=levels.pop(); assert all(dist[v]<D for v in body-core)
                    for ell in (1,2,5):
                        W=K.subgraph(v for v in dist if D<=dist[v]<D+ell)
                        assert nx.node_connected_component(W,next(iter(core)))==core
                        checks+=1
        print('construction',s,len(G),len(G.edges))
    print('PASS captures',checks)

if __name__=='__main__': main()
