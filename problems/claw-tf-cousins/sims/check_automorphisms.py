"""Independent finite sanity check using NetworkX GraphMatcher.
No quotient graph isomorphism search. Conjugacy classes are computed directly.
"""
import networkx as nx

def claw(r,n):
    L=r*n
    G=nx.Graph()
    G.add_edges_from((i,(i+1)%(2*L)) for i in range(2*L))
    for a in range(L):
        G.add_edges_from([(2*L+a,a),(2*L+a,a+L),(2*L+a,3*L+a%n)])
    return G

def cover(G):
    D=nx.Graph();D.add_nodes_from((v,s) for v in G for s in (0,1))
    for a,b in G.edges:
        D.add_edge((a,0),(b,1));D.add_edge((a,1),(b,0))
    return D

def compose(a,b):
    return tuple(a[i] for i in b)

def inverse(a):
    out=[None]*len(a)
    for i,j in enumerate(a):out[j]=i
    return tuple(out)

def check(r,n):
    D=cover(claw(r,n)); V=list(D); index={v:i for i,v in enumerate(V)}
    gm=nx.algorithms.isomorphism.GraphMatcher(D,D)
    autos=[];strong=set()
    for a in gm.isomorphisms_iter():
        p=tuple(index[a[v]] for v in V);autos.append(p)
        if all(a[v][1]!=v[1] and a[a[v]]==v and not D.has_edge(v,a[v]) for v in D):
            strong.add(p)
    count=len(autos);size=len(strong);classes=[]
    while strong:
        f=next(iter(strong))
        orbit={compose(compose(a,f),inverse(a)) for a in autos}
        assert orbit<=strong
        classes.append(len(orbit));strong-=orbit
    L=r*n
    if (r,n)==(3,1): expected=(240,[1,10])
    elif r%2: expected=(8*L,[1,1,L])
    elif n==1: expected=(16*r*r,[2*r])
    else: expected=(8*r*r*n,[r,L])
    assert (count,sorted(classes))==(expected[0],sorted(expected[1]))
    print((r,n), 'Aut order',count,'strong',size,'class sizes',sorted(classes),flush=True)

if __name__=='__main__':
    for r,n in [(2,1),(3,1),(4,1),(5,1),(2,3),(3,3),(4,3)]:
        check(r,n)
