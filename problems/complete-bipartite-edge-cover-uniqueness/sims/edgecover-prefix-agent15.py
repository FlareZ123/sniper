import itertools
import networkx as nx

def shifted(g, cap):
    n=len(g)
    star=[0]*n
    for e,(u,v) in enumerate(g.edges()):
        star[u]|=1<<e; star[v]|=1<<e
    out=[0]*(cap+1)
    def dfs(i, mask, sign):
        out[mask.bit_count()]+=sign
        for j in range(i,n):
            new=mask|star[j]
            if new.bit_count()<=cap:
                dfs(j+1,new,-sign)
    dfs(0,0,1)
    return out

def J(p,q):
    if p==q: return 3*p-3
    if q<2*p: return 2*p-1
    if q<=2*p+1: return 2*p
    return p*q//(p+1)

def target(p,q):
    return nx.complete_bipartite_graph(q,p)

def witness(p,q):
    if q>=2*p+2:
        g=nx.complete_bipartite_graph(q,p+1)
        for a in range(q): g.remove_edge(a,q+a%(p+1))
        return g
    g=target(p,q)
    if q<2*p:
        g.remove_edge(0,q); g.remove_edge(1,q+1)
        g.add_edges_from([(0,1),(q,q+1)])
    elif q==2*p:
        g.remove_edge(0,q); g.remove_edge(1,q+1)
        g.add_edges_from([(0,1),(q+1,q+2)])
    else:
        g.remove_edge(0,q); g.remove_edge(1,q)
        g.add_edges_from([(0,1),(q+1,q+2)])
    return g

ncheck=0
for p in range(3,10):
    for q in range(p,min(4*p+6,25)):
        t=target(p,q); g=witness(p,q); j=J(p,q)
        a,b=shifted(t,j),shifted(g,j)
        assert a[:-1]==b[:-1] and a[-1]!=b[-1],(p,q,j,a,b)
        assert not nx.is_isomorphic(t,g)
        ncheck+=1
print('sharp_prefix_witness_checks',ncheck)

atlas=nx.graph_atlas_g()
for p,q in [(3,3),(3,4)]:
    t=target(p,q); j=J(p,q); ref=shifted(t,j); counts=[0]*(j+1)
    for g in atlas:
        if g.number_of_edges()!=p*q or len(g)==0 or min(dict(g.degree()).values())<p: continue
        v=shifted(g,j)
        for i in range(j+1):
            if v[:i+1]==ref[:i+1]: counts[i]+=1
        if v==ref: assert nx.is_isomorphic(g,t)
    assert counts[-1]==1 and counts[-2]>1
    print('atlas',p,q,counts)

for q in range(5,25):
    g=nx.complete_bipartite_graph(q-2,2)
    n=len(g)
    g.add_edges_from([(q-2,n),(n,n+1),(n+1,n+2),(n+2,n)])
    a,b=shifted(target(2,q),q-2),shifted(g,q-2)
    assert a[:-1]==b[:-1] and a[-1]!=b[-1],(q,a,b)
print('p2_pendant_triangle_witness_checks',20)
