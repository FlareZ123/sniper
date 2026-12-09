import networkx as nx
from itertools import product
from collections import deque
def states(G,d,c):
    V=list(G); N={v:tuple(G[v]) for v in V}; L=2*d+1
    dom={v:[(0,None)]+[(r,u) for r in range(1,d+1) for u in N[v]] for v in V}
    def a(s,u):return s[0] if s[1]==u else -s[0]
    def prop(D):
        Q=deque((u,v) for u,v in G.edges for u,v in ((u,v),(v,u)))
        while Q:
            u,v=Q.popleft();vals={a(t,u) for t in D[v]}
            new=[s for s in D[u] if (c-a(s,v)+d)%L-d in vals]
            if not new:return False
            if len(new)!=len(D[u]):
                D[u]=new;Q.extend((w,u) for w in N[u] if w!=v)
        return True
    def rec(D):
        if not prop(D):return 0
        u=min((v for v in V if len(D[v])>1),key=lambda v:len(D[v]),default=None)
        if u is None:return 1
        return sum(rec(D | {u:[s]}) for s in D[u])
    return rec(dom)
def ed(G):
    V=list(G);ix={v:i for i,v in enumerate(V)};n=len(V)
    if n%(G.degree(V[0])+1):return 0
    N=[sum(1<<ix[u] for u in (v,*G[v])) for v in V]
    def rec(m):
        if not m:return 1
        i=(m&-m).bit_length()-1
        return sum(rec(m^b) for b in N if b>>i&1 and b&m==b)
    return rec((1<<n)-1)
def square_covered(G):
    return all(any(x!=v and y!=u and G.has_edge(x,y) for x in G[u] for y in G[v]) for u,v in G.edges)
def ext(H):
    G=nx.Graph();G.add_edges_from(((u,0),(u,1)) for u in H)
    for u,v in H.edges:G.add_edges_from([((u,0),(v,1)),((v,0),(u,1))])
    return G
def pairs(H):
    out=0;V=list(H)
    for a in product(range(3),repeat=len(V)):
        f=dict(zip(V,a))
        if all((all(f[u]==1 for u in H[v]) if f[v]!=1 else sum(f[u]==0 for u in H[v])==sum(f[u]==2 for u in H[v])==1) for v in V):out+=1
    return out
def main():
    families={**{f'prism{n}':nx.circular_ladder_graph(n) for n in [4,6,8,10]},'K33':nx.complete_bipartite_graph(3,3),'K44':nx.complete_bipartite_graph(4,4),'Q4':nx.hypercube_graph(4),'torus4x4':nx.cartesian_product(nx.cycle_graph(4),nx.cycle_graph(4)),'K3cover':ext(nx.complete_graph(3)),'C5cover':ext(nx.cycle_graph(5)),'K4cover':ext(nx.complete_graph(4)),'C7cover':ext(nx.cycle_graph(7)),'K33cover':ext(nx.complete_bipartite_graph(3,3))}
    ncases=0
    for name,G in families.items():
        assert nx.is_connected(G) and nx.is_bipartite(G) and len(set(dict(G.degree()).values()))==1 and square_covered(G)
        expected=ed(G)
        for d in range(1,5):
            for c in range(2*d+1):
                goal=1 if c==0 else expected if 3*c==2*d+1 else 0
                s=states(G,d,c);assert s==goal,(name,d,c,s,goal)
                ncases+=1
        print(name,len(G),'ED',expected,'24 direct CSP checks',flush=True)
    print('Total',ncases,flush=True)
    for H in [nx.cycle_graph(n) for n in range(3,11)]+[nx.complete_graph(3),nx.complete_graph(4),nx.complete_bipartite_graph(2,2),nx.complete_bipartite_graph(3,3),nx.cubical_graph(),nx.circular_ladder_graph(6)]:
        e=ed(ext(H));p=pairs(H);assert e==p,(len(H),e,p)
        print('extended double cover base',len(H),'degree',H.degree(next(iter(H))),'ED/pairs',e,flush=True)
if __name__=='__main__':main()
