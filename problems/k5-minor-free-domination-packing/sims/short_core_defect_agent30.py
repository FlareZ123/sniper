"""Independent rank-certificate tests for forced-O-red short-core partitions."""
import random
import networkx as nx

def rank(vertices, edges, pseudo=False):
    g=nx.Graph(); g.add_nodes_from(vertices); g.add_edges_from(edges)
    if pseudo:
        return sum(min(len(c), sum(u in c and v in c for u,v in edges)) for c in nx.connected_components(g))
    return len(g)-nx.number_connected_components(g)

def defects(H, O, S):
    og=nx.Graph(); og.add_nodes_from(H); og.add_edges_from(O)
    assert nx.is_forest(og)
    comp={v:i for i,c in enumerate(nx.connected_components(og)) for v in c}
    d1=d2=0
    for mask in range(1<<len(S)):
        a=[e for i,e in enumerate(S) if mask>>i&1]
        red=rank(set(comp.values()), [(comp[u],comp[v]) for u,v in a])
        blue=rank(H,a)
        pseudo=rank(H,a,True)
        d1=max(d1,len(a)-red-blue)
        d2=max(d2,len(a)-red-pseudo)
    return d1,d2

def girth(G):
    best=len(G)+1
    for r in G:
        dist={r:0}; par={r:None}; q=[r]
        for v in q:
            for w in G[v]:
                if w not in dist:
                    dist[w]=dist[v]+1; par[w]=v; q.append(w)
                elif par[v]!=w and par[w]!=v:
                    best=min(best,dist[v]+dist[w]+1)
    return best

def expand(H,O,S,long=()):
    g=nx.Graph();g.add_nodes_from(H);g.add_edges_from(O)
    for i,(u,v) in enumerate(S):
        g.add_edges_from([(u,('S',i)),(('S',i),v)])
    for i,(u,v) in enumerate(long):
        p=[u]+[('L',i,j) for j in range(7)]+[v]
        g.add_edges_from(zip(p,p[1:]))
    return g

def chain(h):
    H=[(i,j) for i in range(2*h) for j in range(4)]
    O=[]; S=[]; L=[]
    for i in range(2*h):
        S.extend(((i,j),(i,(j+1)%4)) for j in range(4))
        if i%2==0:
            S.extend(((i,j),(i+1,j)) for j in range(4))
        elif i+1<2*h:
            for j in range(4):
                w=('O',i,j);H.append(w)
                O.extend([((i,j),w),(w,(i+1,j))])
            L.extend([(('O',i,0),('O',i,1)),(('O',i,2),('O',i,3))])
    return H,O,S,L

def run():
    rng=random.Random(301216)
    cases=[]
    for g in nx.graph_atlas_g():
        if len(g)>=4 and nx.is_connected(g) and nx.check_planarity(g)[0] and g.number_of_edges()>=len(g):
            cases.append(g)
    tested=stars=0
    for t in range(400):
        h=rng.choice(cases); O=[]; S=[]; L=[]
        for u,v in h.edges:
            z=rng.randrange(3)
            (O,S,L)[z].append((u,v))
        og=nx.Graph(); og.add_nodes_from(h); og.add_edges_from(O)
        if not nx.is_forest(og): continue
        G=expand(h,O,S,L)
        if girth(G)<8: continue
        d1,d2=defects(h,O,S)
        D=sum(og.degree(v)>=2 for v in og)
        assert d1<=max(0,(D-6)//3),(O,S,d1,D)
        if all(sum(og.degree(v)>=2 for v in c)<=1 for c in nx.connected_components(og)):
            assert d2==0; stars+=1
        tested+=1
    print('random exact rank tests',tested,'star tests',stars)
    for h in range(1,11):
        H,O,S,L=chain(h); G=expand(H,O,S,L)
        assert nx.check_planarity(G)[0] and girth(G)>=8
        assert min(dict(G.degree(H)).values())>=3
        assert nx.is_bipartite(nx.Graph(S))
        og=nx.Graph();og.add_nodes_from(H);og.add_edges_from(O)
        assert nx.is_forest(og)
        assert all(sum(og.degree(v)>=2 for v in c)<=1 for c in nx.connected_components(og))
        comp={v:i for i,c in enumerate(nx.connected_components(og)) for v in c}
        blue=rank(H,S); red=rank(set(comp.values()),[(comp[u],comp[v]) for u,v in S])
        pseudo=rank(H,S,True)
        assert len(S)-red-blue==h-3
        assert len(S)-red-pseudo==-3
        print('nested cubes',h,'girth',girth(G),'forced-red graphic deficit witness',h-3)
    print('PASS')
if __name__=='__main__': run()
