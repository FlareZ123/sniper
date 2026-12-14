"""Exact diagnostics for sigma-preserving subcubic/cubic and girth reductions."""
import itertools
import networkx as nx
from pathlib import Path
import sys
if not (Path(__file__).parent / "core_degree75.py").exists():
    sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "levit-mandrescu-pereyra-larson-boundary" / "sims"))
from core_degree75 import exact_alpha_core
from core_girth75 import edge_expand

CAP_EDGES=[(0,5),(0,6),(0,14),(1,8),(1,11),(1,14),(2,3),(2,8),(2,13),
 (3,6),(3,11),(4,7),(4,9),(4,12),(5,7),(5,10),(6,11),(7,13),(8,13),
 (9,10),(9,12),(10,12)]
CAP_MIS={0,1,3,4,10,13}

def cap_one():
    return nx.Graph(CAP_EDGES),14,CAP_MIS.copy()

def cap_two():
    P,r,S=cap_one()
    # Use explicit pair labels rather than NetworkX's relabel ordering.
    G=nx.Graph();G.add_edges_from(((i,u),(i,v)) for i in range(2) for u,v in P.edges)
    for i in range(2):G.remove_edge((i,r),(i,0))
    G.add_edges_from([((0,r),(1,0)),((1,r),(0,0))])
    return G,(0,r),(1,r),{(i,s) for i in range(2) for s in S}

def theta_gadget(d):
    L=max(2,d);Q=['s','t'];E=[];ports=[]
    for i,ell in enumerate((L,L,2)):
        path=['s']+[(i,j) for j in range(1,ell)]+['t'];Q+=path[1:-1]
        block=[]
        for j,(u,v) in enumerate(zip(path,path[1:])):
            p=('p',i,j);block.append(p);E.extend([(p,('q',u)),(p,('q',v))])
        ports.append(block)
    G=nx.Graph(E)
    return G,set().union(*map(set,ports)),{('q',q) for q in Q},ports

def theta_reduce(G):
    H=nx.Graph();P={};Q={};ports={};base=0
    for v in G:
        T,p,q,blocks=theta_gadget(G.degree(v));base+=len(q)
        H.add_edges_from(((v,a),(v,b)) for a,b in T.edges)
        P[v]={(v,a) for a in p};Q[v]={(v,a) for a in q}
        for j,u in enumerate(G.neighbors(v)):
            ports[v,u]=[(v,blocks[i][j]) for i in (0,1)]
    for u,v in G.edges:H.add_edges_from(zip(ports[u,v],ports[v,u]))
    return H,base,P,Q

def complete_even(G):
    H=G.copy();stubs=[v for v in G for _ in range(3-G.degree(v))]
    assert len(stubs)%2==0
    P,r,s,S=cap_two();fixed=set()
    for i,(u,v) in enumerate(zip(stubs[::2],stubs[1::2])):
        rename=lambda a:('cap',i,a)
        H.add_edges_from((rename(a),rename(b)) for a,b in P.edges)
        H.add_edges_from([(u,rename(r)),(v,rename(s))]);fixed.update(map(rename,S))
    assert all(H.degree(v)==3 for v in H)
    return H,fixed

def stats(G):
    a,c=exact_alpha_core(G)
    u={v for v in G if 1+exact_alpha_core(G.subgraph(set(G)-{v}-set(G[v])))[0]==a}
    return a,c,u,len(c)+len(u)-2*a

def check_perfect_mis(G):
    # Every maximum independent set is 2-dominating iff no outside vertex can
    # have <=1 selected neighbor in any optimum. Force all but one neighbor out.
    a=exact_alpha_core(G)[0]
    for v in G:
        for w in G[v]:
            forbidden={v}|(set(G[v])-{w})
            assert exact_alpha_core(G.subgraph(set(G)-forbidden))[0]<a
        if not G[v]:assert exact_alpha_core(G.subgraph(set(G)-{v}))[0]<a

def run():
    for f in (cap_one,cap_two):
        p,*rest=f();S=rest[-1]
        assert exact_alpha_core(p)==(len(S),S)
        assert not list(nx.bridges(p)) and nx.is_connected(p)
        assert all(r not in S for r in rest[:-1])
    print('Both neutral caps have unique root-avoiding optima; bridgelessness checked')
    cases=[G for G in nx.graph_atlas_g() if len(G)<=4]
    for G in cases:
        a,c,u,s=stats(G);H,base,P,Q=theta_reduce(G);b,d,v,t=stats(H)
        pred_core=set().union(*(P[x] if x in c else Q[x] if x not in u else set() for x in G))
        pred_corona=set().union(*(P[x] if x in c else Q[x] if x not in u else P[x]|Q[x] for x in G))
        assert (b,d,v,t)==(a+base,pred_core,pred_corona,s),(G.edges,a,c,u,b,d,v,t)
        assert not list(nx.bridges(H)) and max(dict(H.degree()).values(),default=0)<=3
    print('Exact alpha/core/corona/slack preservation on',len(cases),'atlas inputs')
    # Exact edge amplifier check on small perfect-MIS graphs, including different optima.
    B=nx.complete_bipartite_graph(3,3)
    for G in [nx.cycle_graph(4),nx.complete_bipartite_graph(2,3),nx.cycle_graph(6),cap_one()[0]]:
        a,c,u,s=stats(G);check_perfect_mis(G)
        # Cap input gives 147 vertices after amplification; avoid an expensive full solve.
        if len(G)>6:continue
        H=edge_expand(G,B);b,d,v,t=stats(H)
        assert b==a+3*G.number_of_edges() and t==s
        assert {x for x in G if ('old',x) in d}==c
    print('Exact edge amplification preserves slack on three perfect-MIS inputs')
    # A structural cubic completion on a theta graph, no expensive global solve.
    G=nx.cycle_graph(4);H,_,_,_=theta_reduce(G);C,S=complete_even(H)
    assert nx.is_connected(C) and not list(nx.bridges(C)) and not nx.is_bipartite(C)
    print('Cubic completion structure checked:',len(C),'vertices')
    count=0
    for G in nx.graph_atlas_g():
        n=len(G); V=list(G); a,c,u,sigma=stats(G)
        opts=[set(I) for I in itertools.combinations(V,a) if not G.subgraph(I).number_of_edges()]
        med_closed=all(len((A&B)|(B&C)|(A&C))==a for A,B,C in itertools.combinations(opts,3))
        assert med_closed==(sigma==0),(G.edges,sigma,opts)
        count+=1
    print('Majority characterization verified on',count,'atlas graphs')
if __name__=='__main__':run()
