"""Finite diagnostics for the independent-tag cover and bounded-color construction.
Requires Python 3 and networkx (tested 3.6.1). Not a premise of the proof.
"""
from itertools import product
from random import Random
import networkx as nx


def rounded_base(s, D, b):
    x = (s*b + D-s-1)//(D-s)
    assert 2 <= s < D and x >= s
    y = x+b
    G = nx.Graph()
    G.add_nodes_from(range(x+y))
    for i in range(y):
        for t in range(s):
            G.add_edge((i*s+t) % x, x+i)
    while not nx.is_connected(G):
        parts = list(nx.connected_components(G))
        edges = []
        for part in parts[:2]:
            cyc = nx.cycle_basis(G.subgraph(part))[0]
            u, v = cyc[:2]
            edges.append((u,v) if u < x else (v,u))
        (u,v),(w,z) = edges
        G.remove_edges_from(edges)
        G.add_edges_from(((u,z),(w,v)))
    assert G.number_of_edges() == s*y
    assert all(s <= d <= D for _,d in G.degree())
    assert all(G.degree(v) == s for v in range(x,x+y))
    return G


def lift(G, p, nonabelian=False):
    T = nx.minimum_spanning_tree(G)
    cotree = [(u,v) for u,v in G.edges() if not T.has_edge(u,v)]
    r = len(cotree)
    nonabelian = nonabelian and r >= 2
    dim = r+int(nonabelian)
    group = list(product(range(p), repeat=dim))
    zero = (0,)*dim
    units = [tuple(int(j == i) for j in range(dim)) for i in range(r)]
    volt = dict(zip(cotree,units))
    def mul(a,b):
        c = [(x+y)%p for x,y in zip(a,b)]
        if nonabelian:
            c[-1] = (c[-1]+a[0]*b[1])%p
        return tuple(c)
    H = nx.Graph()
    H.add_nodes_from((v,a) for v in G for a in group)
    for u,v in G.edges():
        q = volt.get((u,v),zero)
        for a in group:
            H.add_edge((u,a),(v,mul(a,q)))
    assert H.number_of_edges() == G.number_of_edges()*len(group)
    assert all(H.degree[(v,a)] == G.degree(v) for v,a in H)
    assert nx.is_connected(H)
    assert all(t == 0 for t in nx.triangles(H).values())
    s = min(dict(G.degree()).values())
    exact = len(H) <= 120 or s == 2
    if s == 2:
        assert nx.is_biconnected(H)
    elif exact:
        assert nx.node_connectivity(H) == s, (p,nonabelian,r,s)
    else:
        rng=Random(72); vs=list(H)
        for _ in range(100):
            S=set(rng.sample(vs,s-1))
            assert nx.is_connected(nx.subgraph_view(H,filter_node=lambda v:v not in S))
    return len(H),exact


I = (1,0,0,1)
def mm(X,Y,P):
    a,b,c,d=X; e,f,g,h=Y
    return ((a*e+b*g)%P,(a*f+b*h)%P,(c*e+d*g)%P,(c*f+d*h)%P)
def inv(X,P):
    a,b,c,d=X
    return (d,(-b)%P,(-c)%P,a)


def color_check(G,p,L):
    D = max(dict(G.degree()).values()); Cn=2*D-1
    cD = 3+(2*Cn*Cn-1).bit_length()
    P = p**(cD*L+2)
    A=(1,p,0,1); B=(1,0,p,1)
    color_labels=[]; power=I
    for _ in range(Cn):
        color_labels.append(mm(mm(power,B,P),inv(power,P),P))
        power=mm(power,A,P)
    used={u:set() for u in G}; labels={}
    for u,v in G.edges():
        c=next(i for i in range(Cn) if i not in used[u] and i not in used[v])
        used[u].add(c); used[v].add(c)
        labels[u,v]=color_labels[c]; labels[v,u]=inv(color_labels[c],P)
    T=nx.minimum_spanning_tree(G); root=next(iter(G)); h={root:I}
    for u,v in nx.bfs_edges(T,root): h[v]=mm(h[u],labels[u,v],P)
    norm={ (u,v):mm(mm(h[u],X,P),inv(h[v],P),P) for (u,v),X in labels.items() }
    assert all(norm[u,v]==I and norm[v,u]==I for u,v in T.edges())
    visits=closed=0
    def walk(start,u,prev,first,depth,w,wn):
        nonlocal visits,closed
        visits+=1
        if u==start and depth>=3 and prev!=first:
            closed+=1
            assert w!=I and wn!=I
            assert wn==mm(mm(h[start],w,P),inv(h[start],P),P)
        if depth==L:return
        for v in G[u]:
            if v!=prev:
                walk(start,v,u,first if depth else v,depth+1,
                     mm(w,labels[u,v],P),mm(wn,norm[u,v],P))
    for root in G: walk(root,root,None,None,0,I,I)
    return visits,closed


def main():
    bases=[nx.cycle_graph(3),nx.cycle_graph(4),nx.complete_graph(4),
           nx.complete_bipartite_graph(3,3),nx.complete_bipartite_graph(2,3),
           nx.circular_ladder_graph(3)]
    ncases=maxn=exact_n=0
    for G in bases:
        for p in (2,3):
            for nonabelian in (False,True):
                if nonabelian and G.number_of_edges()-len(G)+1<2:continue
                n,exact=lift(G,p,nonabelian); ncases+=1; maxn=max(maxn,n); exact_n+=exact
    rounded=visits=closed=0
    for s in range(2,6):
        for D in range(s+1,s+5):
            for b in range(D-s,D-s+4):
                G=rounded_base(s,D,b); rounded+=1
                for p in (2,3,5):
                    v,c=color_check(G,p,5); visits+=v; closed+=c
    for G in bases:
        for p in (2,3,5):
            v,c=color_check(G,p,7); visits+=v; closed+=c
    print(f'PASS {ncases} literal lifts: {exact_n} exact connectivity checks, {100*(ncases-exact_n)} sampled cuts, max order {maxn}')
    print(f'PASS {rounded} rounded bases; {visits} reduced walks, {closed} closed-word and gauge checks')

if __name__=='__main__': main()
