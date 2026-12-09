"""Finite diagnostics for the degree-cap planar scramble construction.
The proof, not these tests, establishes the unbounded theorem.
"""
import itertools
import math
import random
import networkx as nx


def construct(s, r, bipartite=False):
    assert 1 <= s <= r
    q = (2*r-1+s-1)//s
    H = nx.Graph()
    core = nx.grid_2d_graph(q, s*q)
    cv = lambda v: ('c', *v)
    H.add_nodes_from(map(cv, core))
    def bundle(u, v, multiplicity, tag, length=2):
        for j in range(multiplicity):
            path = [u] + [('p', tag, j, k) for k in range(length-1)] + [v]
            nx.add_path(H, path)
    for i, (u, v) in enumerate(core.edges()):
        bundle(cv(u), cv(v), s*s, ('c', i))
    egggrids=[]
    for i in range(s):
        grid = nx.grid_2d_graph(r, 2*r-1)
        gv = lambda v: ('g', i, *v)
        H.add_nodes_from(map(gv, grid))
        H.add_edges_from((gv(u), gv(v)) for u, v in grid.edges())
        for j in range(2*r-1):
            length = 2 if not bipartite or j%2 == 0 else 3
            bundle(gv((0,j)), cv((0,i*q+j//s)), s, ('g',i,j),length)
        egggrids.append([frozenset(gv(v) for v in grid if v[0]==a or v[1] in cols)
                         for a in range(r) for cols in itertools.combinations(range(2*r-1),r)])
    return H, core, egggrids


def minimum_cut(H, A, B):
    # Contract the two disjoint eggs to auxiliary terminals using huge capacities.
    G=nx.DiGraph()
    G.add_nodes_from(H)
    for u,v in H.edges():
        G.add_edge(u,v,capacity=1); G.add_edge(v,u,capacity=1)
    cap=H.number_of_edges()+1
    for v in A: G.add_edge('source',v,capacity=cap)
    for v in B: G.add_edge(v,'sink',capacity=cap)
    return nx.minimum_cut_value(G,'source','sink')


def run():
    rng=random.Random(3812)
    graphchecks=cutchecks=hitchecks=corechecks=0
    for s in range(1,5):
        for r in range(s,8):
            for bipartite in (False,True):
                H, C, egggrids=construct(s,r,bipartite)
                assert nx.is_connected(H) and nx.check_planarity(H)[0]
                assert max(dict(H.degree()).values()) <= 5*s*s
                assert len(H) <= (33 if bipartite else 31)*s*r*r
                assert not bipartite or nx.is_bipartite(H)
                graphchecks+=1
                for _ in range(15):
                    # Cross-module eggs are disjoint, and the same cut certificate
                    # also applies to every disjoint pair, if one exists.
                    if s<2: break
                    i,j=rng.sample(range(s),2)
                    A=rng.choice(egggrids[i]); B=rng.choice(egggrids[j])
                    assert minimum_cut(H,A,B)*2 >= s*r
                    cutchecks+=1
                if r<=3 and not bipartite:
                    for E in egggrids:
                        U=set.union(*map(set,E))
                        for k in range(r):
                            for hit in itertools.combinations(U,k):
                                assert any(e.isdisjoint(hit) for e in E)
                                hitchecks+=1
                for _ in range(50):
                    A={v for v in C if rng.random()<0.5}
                    a=sum(v[0]==0 for v in A)
                    b=C.number_of_nodes()//((2*r-1+s-1)//s)-a
                    boundary=sum((u in A)!=(v in A) for u,v in C.edges())
                    assert boundary >= min((2*r-1+s-1)//s,a,b)
                    corechecks+=1
    # Check all exact orders in a finite range for the parameter rounding.
    rounding=0
    for n in range(33,3000):
        for D in (5,6,9,20,50,100,n-1):
            if D>=n: continue
            s=min(math.isqrt(D//5),int((n/33)**(1/3)))
            while 33*(s+1)**3<=n and 5*(s+1)**2<=D: s+=1
            while 33*s**3>n: s-=1
            r=math.isqrt(n//(33*s))
            assert 1<=s<=r and 33*s*r*r<=n and 5*s*s<=D
            rounding+=1
    print(dict(graphchecks=graphchecks,cutchecks=cutchecks,hitchecks=hitchecks,
               corechecks=corechecks,rounding=rounding))

if __name__=='__main__': run()
