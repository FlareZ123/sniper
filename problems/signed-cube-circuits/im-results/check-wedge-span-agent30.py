"""Exact diagnostics for wedge-span-agent30.md. Requires networkx."""
import itertools as it
import networkx as nx

P=1000003
def rankmod(A):
    A=[list(map(lambda x:x%P,row)) for row in A]
    if not A:return 0
    m,n=len(A),len(A[0]);r=0
    for j in range(n):
        k=next((k for k in range(r,m) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r]
        a=pow(A[r][j],-1,P)
        A[r]=[(x*a)%P for x in A[r]]
        for k in range(r+1,m):
            a=A[k][j]
            if a:A[k]=[(x-a*y)%P for x,y in zip(A[k],A[r])]
        r+=1
        if r==m:break
    return r

def trees(G):
    for S in it.combinations(G.edges(),len(G)-1):
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(S)
        if nx.is_connected(H):yield S

def tree_sign(G,S,sig,root=0):
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(S)
    x={root:1}
    for u,v in nx.bfs_edges(H,root):x[v]=x[u]*sig[frozenset((u,v))]
    return [x[i] for i in sorted(G)]

def balanced_classes(G,sig):
    H=nx.Graph();H.add_nodes_from(G)
    for es in nx.biconnected_component_edges(G):
        B=nx.Graph();B.add_edges_from(es)
        root=min(B);x={root:1}
        for u,v in nx.bfs_edges(B,root):x[v]=x[u]*sig[frozenset((u,v))]
        if all(x[u]*x[v]==sig[frozenset((u,v))] for u,v in B.edges()):
            H.add_edges_from(es)
    return list(nx.connected_components(H))

def signed_span():
    ntest=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or len(G)>5 or not nx.is_connected(G):continue
        T=list(trees(G));base=set(map(frozenset,T[0]))
        other=[frozenset(e) for e in G.edges() if frozenset(e) not in base]
        for ss in it.product((-1,1),repeat=len(other)):
            sig={e:1 for e in base};sig.update(zip(other,ss))
            V=[tree_sign(G,S,sig) for S in T]
            assert rankmod(V)==len(balanced_classes(G,sig))
            ntest+=1
    return ntest

def verify_circuit(F,w,v):
    """Integer-scaled cochain via Fraction; full rank of missing rows."""
    n=len(F);edges=sorted(tuple(sorted(e)) for e in F.edges())
    assert set(v)==set(edges) and all(v.values())
    def edgeval(i,j):
        return v.get((i,j),0) if i<j else -v.get((j,i),0)
    A=[]
    for i in range(n):
        if sum(w[j]*edgeval(i,j) for j in F[i])==1:
            A.append([(w[b] if i==a else -w[a] if i==b else 0)
                      for a,b in edges])
    for i,j,k in it.combinations(range(n),3):
        if edgeval(i,j)+edgeval(j,k)+edgeval(k,i)==0:
            A.append([(1 if e in ((i,j),(j,k)) else -1 if e==(i,k) else 0)
                      for e in edges])
    assert rankmod(A)==len(edges)

def triangle_free_construct(F,w):
    from fractions import Fraction
    v={}
    for comp in nx.connected_components(F):
        if len(comp)<2:continue
        G=F.subgraph(comp);root=min(G)
        edges=sorted(tuple(sorted(e)) for e in G.edges())
        L=nx.line_graph(G)
        L=nx.relabel_nodes(L,{e:tuple(sorted(e)) for e in L})
        inc=sorted(e for e in edges if root in e)
        s={e:(1 if e[0]==root else -1) for e in inc}
        Q=list(inc)
        while Q:
            e=Q.pop()
            for f in L[e]:
                if f in s:continue
                u=next(iter(set(e)&set(f)))
                eps=lambda e:1 if e[0]==u else -1
                s[f]=s[e]*eps(e)*eps(f)
                Q.append(f)
        assert len(s)==len(edges)
        D=sum(w[j] for j in G[root])
        v.update({e:Fraction(s[e],D) for e in edges})
    return v

def constructions():
    a=b=0
    for F in nx.graph_atlas_g():
        if not len(F) or len(F)>7 or any(nx.triangles(F).values()):continue
        for w in ([1]*len(F),[i+1 for i in range(len(F))]):
            v=triangle_free_construct(F,w)
            verify_circuit(F,w,v)
            a+=1
        if len(F)>4:continue
        # Independent 1/2-fold blow-up, nonuniform weights.
        groups=[];k=0
        for i in F:
            P_i=list(range(k,k+1+(i%2)));k+=len(P_i);groups.append(P_i)
        G=nx.Graph();G.add_nodes_from(range(k))
        for i,j in F.edges():G.add_edges_from(it.product(groups[i],groups[j]))
        w=[j+1 for j in range(k)]
        W=[sum(w[j] for j in P_i) for P_i in groups]
        v=triangle_free_construct(F,W)
        u={}
        for (i,j),val in v.items():
            for a0,b0 in it.product(groups[i],groups[j]):u[a0,b0]=val
        verify_circuit(G,w,u);b+=1
    return a,b

if __name__=="__main__":
    print("signed graphs:",signed_span())
    print("triangle-free and blow-up instances:",constructions())
