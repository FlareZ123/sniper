import networkx as nx
from itertools import product
from palette_experiments import valid,solve

def coloring(H,k):
    V=sorted(H,key=H.degree,reverse=True); c={}
    def go():
        if len(c)==len(V):return True
        v=max((v for v in V if v not in c),key=lambda v:(len({c[u] for u in H[v] if u in c}),H.degree(v)))
        forbidden={c[u] for u in H[v] if u in c}
        for a in range(min(k,len(set(c.values()))+1)):
            if a in forbidden:continue
            c[v]=a
            if go():return True
            del c[v]
        return False
    return c if go() else None

def pad(H,targets):
    G=nx.Graph(H);leaves={}
    for i,v in enumerate(H):
        leaves[v]=[(i,j,'leaf') for j in range(targets[v]-H.degree(v))]
        G.add_edges_from((v,u) for u in leaves[v])
    return G,leaves

def subset_parity(H,t):
    F=set();t=dict(t)
    for comp in nx.connected_components(H):
        root=next(iter(comp));par={root:None};order=[root]
        for u in order:
            for v in H[u]:
                if v not in par:par[v]=u;order.append(v)
        for v in reversed(order[1:]):
            if t[v]:F.add(frozenset((v,par[v])));t[par[v]]^=1
        assert t[root]==0
    return F

def two_reduction(X):
    H=nx.line_graph(X);assert all(d==4 for _,d in H.degree())
    c4=coloring(H,4);assert c4 is not None
    for comp in nx.connected_components(H):
        if all(c4[v]>=2 for v in comp):
            for v in comp:c4[v]-=2
    odd={v for v in H if c4[v]>=2};t={v:c4[v]%2 for v in H}
    G,L=pad(H,{v:9 if v in odd else 12 for v in H})
    q={v:int(v in odd) for v in H}
    for comp in nx.connected_components(H):
        if sum(q[v] for v in comp)%2:q[next(v for v in comp if v not in odd)]=1
    F=subset_parity(H,q)
    labels={e:int(frozenset(e) in F) for e in H.edges()}
    for v in H:
        m=len(L[v])*(1-t[v]) if v in odd else (t[v]-q[v])%2
        for i,u in enumerate(L[v]):labels[v,u]=int(i<m)
    assert valid(G,labels,2)
    c3=coloring(H,3)
    if c3 is None:return (False,1)
    ct=1
    for p in (3,5,7,11,13,17):
        labels={e:0 for e in H.edges()}
        for v in H:
            m=c3[v]+(0 if p==3 else 2)
            for i,u in enumerate(L[v]):labels[v,u]=int(i<m)
        assert valid(G,labels,p),(X.edges(),p)
        ct+=1
    return (True,ct)

def large_reduction(k,X,c):
    H=nx.line_graph(X);r=k-1;d=next(iter(dict(H.degree()).values()));G,L=pad(H,{v:d+2*r for v in H})
    assert d%2==0
    pos=2**r
    assert len(set(c.values()))<=pos
    binary=list(product(range(2),repeat=r));ternary=[z for z in product(range(3),repeat=r) if 2 in z]
    assert len(ternary)>=pos
    ct=0
    for p in (2,3,5,7,11,13,17,19,23,29):
        labels={e:r for e in H.edges()}
        for v in H:
            z=(binary if p==2 else ternary)[c[frozenset(v)]];seq=[j for j,t in enumerate(z) for _ in range(t)]
            for i,u in enumerate(L[v]):labels[v,u]=seq[i] if i<len(seq) else r
        assert valid(G,labels,p),(k,p)
        ct+=1
    return ct

if __name__=='__main__':
    Xs=[nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.circular_ladder_graph(3),nx.petersen_graph(),nx.circular_ladder_graph(5),nx.disjoint_union(nx.complete_graph(4),nx.petersen_graph())]
    R=[two_reduction(X) for X in Xs];assert [a for a,b in R]==[True,True,True,False,True,False]
    print('two-label reductions:',len(R),'instances;',sum(b for a,b in R),'prime witnesses')
    tot=0
    for k in (3,4,5):
        q=2**(k-1);X=nx.complete_bipartite_graph(q,q)
        c={frozenset((u,v)):(u+v)%q for u,v in X.edges()}
        tot+=large_reduction(k,X,c)
    print('larger-label reductions: 3 instances;',tot,'prime witnesses')
    G=nx.complete_graph(4);G.add_edges_from((v,(v,j)) for v in (0,1) for j in range(3))
    assert solve(G,2,2) is not None and solve(G,2,3) is None
    print('characteristic-2 insufficient example verified')
