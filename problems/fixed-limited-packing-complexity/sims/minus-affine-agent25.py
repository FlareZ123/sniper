"""Independent MILP checks of the general truncated-affine minus-domination identity."""
import itertools,random
import numpy as np
import networkx as nx
from scipy.optimize import milp, Bounds, LinearConstraint

def optimum(G):
    n=len(G)
    if n==0:return 0
    A=nx.to_numpy_array(G,nodelist=list(G),dtype=float)+np.eye(n)
    z=milp(np.ones(n),integrality=np.ones(n),bounds=Bounds(-np.ones(n),np.ones(n)),constraints=LinearConstraint(A,np.ones(n),np.full(n,np.inf)),options={'mip_rel_gap':0.0})
    assert z.status==0,z.message
    f=np.rint(z.x).astype(int)
    assert np.all(A@f>=1) and np.all(abs(f)<=1) and abs(z.fun-sum(f))<1e-6
    return int(sum(f))

def brute(G):
    G=nx.convert_node_labels_to_integers(G);n=len(G);N=[(v,*G[v]) for v in G]
    return min(sum(f) for f in itertools.product((-1,0,1),repeat=n) if all(sum(f[u] for u in row)>=1 for row in N))

def gadget(G,L,P,r):
    n=len(G);G=nx.convert_node_labels_to_integers(G)
    K=list(range(n+P+1));h=n+P
    H=nx.complete_graph(K)
    j=len(K)
    for v in range(n):
        for _ in range(L):
            H.add_edges_from((j,x) for x in (h,v,*G[v]));j+=1
    for p in range(n,n+P+1):
        for _ in range(r):H.add_edge(p,j);j+=1
    return H,h,K

def compatible_tree(H,h,K,n,L,P,r):
    T=nx.Graph();T.add_nodes_from(H)
    core=n+P+1+n*L
    T.add_edges_from((h,v) for v in range(core) if v!=h)
    j=core
    for p in range(n,n+P+1):
        for _ in range(r):T.add_edge(p,j);j+=1
    assert nx.is_tree(T) and set(T.edges)<=set(H.edges)|{(v,u) for u,v in H.edges}
    for v in H:
        assert nx.is_connected(T.subgraph([v,*H[v]]))
    assert nx.is_chordal(H)
    assert nx.diameter(H)==(3 if P else 2)

def gamma_min(n):
    return min(p-min(n-p,p*(p-1)//2) for p in range(1,n+1))

def extremal(n):
    p=min(range(1,n+1),key=lambda p:p-min(n-p,p*(p-1)//2));q=min(n-p,p*(p-1)//2)
    G=nx.complete_graph(p)
    f=[1]*p
    for u,v in itertools.islice(itertools.combinations(range(p),2),q):
        G.add_edges_from([(len(f),u),(len(f),v)]);f.append(-1)
    for _ in range(n-p-q):G.add_edge(len(f),0);f.append(0)
    assert all(f[v]+sum(f[u] for u in G[v])>=1 for v in G)
    assert sum(f)==gamma_min(n)
    return G

def set_cover_gadget(sets,m):
    n=len(sets);h=n;H=nx.complete_graph(n+1);j=n+1+m
    for e in range(m):
        H.add_edge(h,n+1+e)
        H.add_edges_from((i,n+1+e) for i,s in enumerate(sets) if e in s)
    H.add_edge(h,j);j+=1;P=0
    for v,p in [(i,max(1,len(s))) for i,s in enumerate(sets)]+[(h,m)]:
        for _ in range(p):H.add_edges_from([(v,j),(j,j+1)]);j+=2;P+=1
    return H,P+1-m

def tau(sets,m):
    return min(len(q) for k in range(len(sets)+1) for q in itertools.combinations(sets,k) if set().union(*q)==set(range(m)))

if __name__=='__main__':
    count=0;direct=0;cover=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 1<=n<=4:continue
        g=brute(G);assert optimum(G)==g
        for L,r,P in [(1,1,p) for p in range(2*n+2)]+[(2,2,0),(2,2,1),(2,2,2*n),(2,2,3*n),(2*n+1,2,n*(2*n+1)+n+1)]:
            H,h,K=gadget(G,L,P,r)
            if L<=2:compatible_tree(H,h,K,n,L,P,r)
            assert optimum(H)==max(1,P+1-n*L+g),(n,L,P,r,g)
            count+=1
            if L==2*n+1:direct+=1
    rng=random.Random(250599)
    for _ in range(80):
        n=rng.randrange(5,11);G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(1<<32));g=optimum(G)
        for L,r,P in [(1,1,0),(1,1,1),(1,1,n-g),(1,1,n-g+1),(2,1,rng.randrange(3*n+1))]:
            H,h,K=gadget(G,L,P,r)
            assert optimum(H)==max(1,P+1-n*L+g)
            count+=1
    for n in range(1,101):
        G=extremal(n)
        if n<=24:
            assert optimum(G)==gamma_min(n)
            g=gamma_min(n);p=n-g
            for P in {max(0,p-1),p,p+1}:
                H,h,K=gadget(G,1,P,1)
                assert optimum(H)==max(1,P+1-n+g)
                count+=1
    for _ in range(60):
        m=rng.randrange(1,5);n=rng.randrange(1,6)
        sets=[{e for e in range(m) if rng.random()<0.5} for i in range(n)]
        for e in range(m):
            if not any(e in s for s in sets):sets[rng.randrange(n)].add(e)
        H,B=set_cover_gadget(sets,m)
        assert optimum(H)==B+tau(sets,m)
        cover+=1
    print('truncated affine checks',count,'Director original parameter checks',direct,'Set Cover checks',cover)
    print('sharp uniform support count checked for n=1..100, exact MILP through 24')
