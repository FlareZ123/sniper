#!/usr/bin/env python3
"""Independent exact subset oracle and cotree recurrence for minimal forts.
Run: python join-fort-recurrence-agent14.py (requires networkx for the graph atlas).
"""
from dataclasses import dataclass
from math import comb
from random import Random
import networkx as nx

@dataclass(frozen=True)
class Counts:
    n: int
    t: int
    u: int
    m: int
    q: int
    f: int
    g: int
    h: int

    @property
    def p(self):
        return comb(self.n, 2) - self.f - self.g + self.h

    @property
    def e(self):
        return self.u * (self.n - self.u)

def leaf():
    return Counts(1,1,1,1,1,0,0,0)

def union(a,b):
    t = a.t+b.t
    return Counts(a.n+b.n,t,0,a.m+b.m,
                  a.q*b.q if t<=1 else 0,
                  a.f+b.f+a.t*b.t,a.u*b.u,int(a.n==b.n==1))

def join(a,b):
    m = (a.m-a.t+comb(a.t,2)+b.m-b.t+comb(b.t,2)
         +a.u*b.u+(a.q-a.u)*b.n+(b.q-b.u)*a.n
         +a.e*(b.n-b.u)+b.e*(a.n-a.u)+a.p*b.p)
    return Counts(a.n+b.n,0,a.u+b.u,m,
                  a.q+b.q+(a.n-a.u)*(b.n-b.u),
                  a.f+b.f+a.u*b.u,a.g+b.g+a.n*b.n,a.h+b.h+a.u*b.u)

def direct(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G)
    full=(1<<n)-1
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    fort=[]; dom=[]
    for mask in range(1,full+1):
        outside=[i for i in range(n) if not mask>>i&1]
        if all((N[i]&mask).bit_count()!=1 for i in outside): fort.append(mask)
        if all(N[i]&mask for i in outside): dom.append(mask)
    forts2=[x for x in fort if x.bit_count()>=2]
    minimal=[x for x in fort if not any(y!=x and y&x==y for y in fort)]
    min_dom=[x for x in dom if not any(y!=x and y&x==y for y in dom)]
    q=sum(not any(y&x==y for y in forts2) for x in min_dom)
    fp={x for x in fort if x.bit_count()==2}; gp={x for x in dom if x.bit_count()==2}
    return Counts(n,sum(x==0 for x in N),sum(x.bit_count()==n-1 for x in N),len(minimal),q,len(fp),len(gp),len(fp&gp))

def cotree(G):
    if len(G)==1: return leaf()
    components=list(nx.connected_components(G))
    if len(components)>1:
        op=union
    else:
        components=list(nx.connected_components(nx.complement(G)))
        if len(components)==1: return None
        op=join
    kids=[cotree(G.subgraph(c)) for c in components]
    if any(x is None for x in kids): return None
    a=kids[0]
    for b in kids[1:]: a=op(a,b)
    return a

def equality_structure(G):
    if not len(G):return True
    if not nx.is_connected(G):
        return all(equality_structure(G.subgraph(c)) for c in nx.connected_components(G))
    for v in G:
        if G.degree(v)!=len(G)-1:continue
        H=G.copy();H.remove_node(v)
        I=list(nx.isolates(H))
        if len(I)==2:
            H.remove_nodes_from(I)
            if equality_structure(H):return True
    return False

def check():
    atlas=[G for G in nx.graph_atlas_g() if len(G)]
    cographs=0; equal=0
    for G in atlas:
        a=direct(G); c=cotree(G)
        if a.t==0: assert a.q>=1
        if a.t==1: assert a.q>=1
        if a.t>=2: assert a.q==0
        if c is not None:
            assert c==a,(G.edges(),c,a)
            assert 3*c.m>=c.n
            assert (3*c.m==c.n)==equality_structure(G)
            cographs+=1; equal+=3*c.m==c.n
    print('atlas graphs:',len(atlas),'cographs:',cographs,'cograph equality:',equal)
    small=[(G,direct(G)) for G in atlas if len(G)<=6]
    pairs=0
    for i,(A,a) in enumerate(small):
        for B,b in small[i:]:
            if a.n+b.n>9: continue
            H=nx.disjoint_union(A,B)
            assert union(a,b)==direct(H)
            H.add_edges_from((i,j) for i in range(a.n) for j in range(a.n,a.n+b.n))
            assert join(a,b)==direct(H),(A.edges(),B.edges(),join(a,b),direct(H))
            pairs+=1
    print('atlas graph pairs (union and join each):',pairs)
    rng=Random(20261201)
    for _ in range(150):
        a,b=rng.randrange(1,7),rng.randrange(1,7)
        A=nx.gnp_random_graph(a,rng.random(),seed=rng.randrange(1<<32))
        B=nx.gnp_random_graph(b,rng.random(),seed=rng.randrange(1<<32))
        H=nx.disjoint_union(A,B)
        x,y=direct(A),direct(B)
        assert direct(H)==union(x,y)
        H.add_edges_from((i,j) for i in range(a) for j in range(a,a+b))
        assert direct(H)==join(x,y)
    print('seeded random pairs (union and join each): 150')

if __name__=='__main__':check()
