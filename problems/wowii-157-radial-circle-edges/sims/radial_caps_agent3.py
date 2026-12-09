import itertools
import networkx as nx

def cut(H):
    A=set(H); B=set()
    while True:
        changed=False
        for x in sorted(H):
            X,Y=(A,B) if x in A else (B,A)
            if sum(v in X for v in H[x])>sum(v in Y for v in H[x]):
                X.remove(x); Y.add(x); changed=True
        if not changed: break
    assert A and B
    assert all(any(v in (B if u in A else A) for v in H[u]) for u in H)
    return A,B

def cap(H,r,p=0,partition=None):
    A,B=cut(H) if partition is None else partition
    assert A and B and A|B==set(H) and not A&B
    assert all(any(v in (B if u in A else A) for v in H[u]) for u in H)
    n=2*r-1
    G=nx.path_graph(n)
    G.add_nodes_from(n+v for v in H)
    G.add_edges_from((n+u,n+v) for u,v in H.edges())
    G.add_edges_from((0,n+u) for u in A)
    G.add_edges_from((n-1,n+v) for v in B)
    G.add_edges_from((r-1,n+len(H)+i) for i in range(p))
    return G,r-1

def one_hub(H,r,p):
    assert p>0 and r>=2
    n=2*r-2
    G=nx.path_graph(n)
    G.add_nodes_from(n+v for v in H)
    G.add_edges_from((n+u,n+v) for u,v in H.edges())
    G.add_edges_from((n-1,n+u) for u in H)
    G.add_edges_from((0,n+len(H)+i) for i in range(p))
    return G,r-2

def universal(H,p):
    G=nx.Graph()
    G.add_nodes_from(range(1+len(H)+p))
    G.add_edges_from((0,i) for i in range(1,len(G)))
    G.add_edges_from((1+u,1+v) for u,v in H.edges())
    return G,0

def pars(G,c,r,p,h,m):
    D=dict(nx.all_pairs_shortest_path_length(G))
    ecc={u:max(D[u].values()) for u in G}
    assert min(ecc.values())==r and ecc[c]==r
    assert sum(G.degree(u)==1 for u in G)==p
    far={u:[v for v in G if D[u][v]==r] for u in G if ecc[u]==r}
    assert len(far[c]) in (h,h+p)
    assert max(G.subgraph(vs).number_of_edges() for vs in far.values())==m

def leaf_num(G):
    n=len(G); assert n>=3
    for k in range(1,n):
        for vs in itertools.combinations(G,k):
            if all(v in vs or any(u in G[v] for u in vs) for v in G) and nx.is_connected(G.subgraph(vs)):
                return n-k
    raise AssertionError

def turan(q,k):
    if k==1:return 0
    a,b=divmod(q,k)
    return (q*q-b*(a+1)**2-(k-b)*a*a)//2

def choose_h(q,k,m):
    assert k>=2 and turan(q-1,k)<m<=turan(q,k)
    parts=[list(range(i,q,k)) for i in range(min(k,q))]
    A=set(parts[0]); B=set(v for P in parts[1:] for v in P)
    H=nx.Graph(); H.add_nodes_from(range(q))
    small,big=(sorted(A),sorted(B)) if len(A)<=len(B) else (sorted(B),sorted(A))
    H.add_edges_from((small[i%len(small)],v) for i,v in enumerate(big))
    assert H.number_of_edges()<=m
    for i,P in enumerate(parts):
        for Q in parts[i+1:]:
            for u in P:
                for v in Q:
                    if H.number_of_edges()<m:H.add_edge(u,v)
    assert H.number_of_edges()==m
    return H,(A,B)

def main():
    cases=exact=cliquecases=cliqueexact=0
    for H in nx.graph_atlas_g():
        if len(H)<2 or any(d==0 for _,d in H.degree()):continue
        H=nx.convert_node_labels_to_integers(H)
        h=len(H);m=H.number_of_edges()
        for r in (2,3,4,5):
            for p in (0,1,3):
                G,c=cap(H,r,p)
                pars(G,c,r,p,h,m);cases+=1
                assert len(G)==2*r-1+h+p
                if len(G)<=11:
                    assert leaf_num(G)==h+p;exact+=1
                if p>0:
                    G,c=one_hub(H,r,p)
                    pars(G,c,r,p,h,m);cases+=1
                    assert len(G)==2*r-2+h+p
                    if len(G)<=11:
                        assert leaf_num(G)==h+p;exact+=1
    for k in range(2,7):
        for m in range(1,81):
            q=next(q for q in range(2,2*m+2) if turan(q,k)>=m)
            H,partition=choose_h(q,k,m)
            for r in (2,3,5):
                for p in (0,1,4):
                    if p and m<=turan(q,k-1):
                        H2,_=choose_h(q,k-1,m)
                        # q is minimal for k as well as k-1.
                        G,c=one_hub(H2,r,p);target=2*r-2+p+q
                    else:
                        G,c=cap(H,r,p,partition);target=2*r-1+p+q
                    pars(G,c,r,p,q,m);cliquecases+=1
                    assert len(G)==target and max(map(len,nx.find_cliques(G)))<=k
                    if len(G)<=11:
                        assert leaf_num(G)==q+p;cliqueexact+=1
            if k>=3:
                q1=next(q1 for q1 in range(2,2*m+2) if turan(q1,k-1)>=m)
                H1,_=choose_h(q1,k-1,m)
                for p in (0,1,4):
                    G,c=universal(H1,p)
                    pars(G,c,1,p,q1,m);cliquecases+=1
                    assert len(G)==1+p+q1 and max(map(len,nx.find_cliques(G)))<=k
                    if len(G)<=11:
                        assert leaf_num(G)==q1+p;cliqueexact+=1
    print(f'PASS arbitrary-cap cases={cases}, exact-leaves={exact}; clique-bounded cases={cliquecases}, exact-leaves={cliqueexact}')
if __name__=='__main__':main()
