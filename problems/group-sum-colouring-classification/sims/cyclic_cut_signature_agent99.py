"""Exact enumeration of <=3 cuts by fundamental-cycle signatures."""
import networkx as nx

def certify_cyclic4(G):
    assert nx.is_connected(G) and set(dict(G.degree()).values())=={3}
    edges=list(G.edges());idx={frozenset(e):i for i,e in enumerate(edges)}
    root=next(iter(G));parent={root:None};order=[root]
    for u in order:
        for v in G[u]:
            if v not in parent:parent[v]=u;order.append(v)
    tree={idx[frozenset((v,u))]:v for v,u in parent.items() if u is not None}
    sig=[0]*len(edges);acc={v:0 for v in G};j=0
    for i,(u,v) in enumerate(edges):
        if i not in tree:
            b=1<<j;j+=1;sig[i]=b;acc[u]^=b;acc[v]^=b
    for v in reversed(order[1:]):
        u=parent[v];sig[idx[frozenset((u,v))]]=acc[v];acc[u]^=acc[v]
    assert acc[root]==0 and j==len(edges)-len(G)+1
    assert all(sig) and len(set(sig))==len(sig)
    by={s:i for i,s in enumerate(sig)}
    stars={tuple(sorted(idx[frozenset((v,u))] for u in G[v])) for v in G}
    seen=set()
    for i,x in enumerate(sig):
        for j in range(i+1,len(sig)):
            k=by.get(x^sig[j],-1)
            if k>j:
                triple=(i,j,k);assert triple in stars;seen.add(triple)
    assert seen==stars
    return len(seen)

if __name__=='__main__':
    from face_rails_agent99 import make_cap
    from planar_two_cube_cover_agent99 import base_graph,voltages,lift
    for L,R in ((2,0),(4,1),(6,2)):
        C,p,col,J=make_cap(L,R,0);print('cap J',len(J),certify_cyclic4(J))
    B=base_graph();v=voltages(B)
    for p in (3,5):
        G=lift(B,v,p);print('lift',len(G),certify_cyclic4(G))
    print('PASS: every cut of <=3 is a vertex star')
