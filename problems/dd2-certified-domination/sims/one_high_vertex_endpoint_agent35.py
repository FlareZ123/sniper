"""One-high-vertex DD2 endpoint calibration; exact MILP diagnostics."""
import networkx as nx
import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[2]/"certified-domination-critical"/"sims"))
from general_subcubic_endpoint_agent35 import encode,tau
from extremal_stable_gap_agent35 import optimum

def dd2(G):
    if any(d==0 for _,d in G.degree()): return False
    L={v for v in G if G.degree(v)==1}
    S={next(iter(G[v])) for v in L}
    return all(len(set(G[v])&L)>=2 or set(G[v])-L-S for v in S)

def flower(r,girth):
    b=r+1; ell=max(3,(girth+1)//2)
    J=nx.Graph(); J.add_node(0)
    for _ in range(b):
        cycle=[0]+list(range(len(J),len(J)+ell-1))
        J.add_edges_from(zip(cycle,cycle[1:]+cycle[:1]))
    R=len(J); M=J.number_of_edges()
    G=J.copy(); port_edge=None; L=0
    for v in list(J):
        for _ in range(2*b-1 if v==0 else 1):
            l=len(G); G.add_edge(v,l); L+=1
            if v!=0 and port_edge is None: port_edge=(v,l)
    a=len(G); assert a==R+L
    port=None
    for e in list(G.edges()):
        u,v=e; G.remove_edge(u,v); x=len(G); G.add_edges_from([(u,x),(x,v)])
        if set(e)==set(port_edge): port=x
    assert port is not None
    assert len(G)-2*a==r
    return G,port,a,L+M

def reduce(Q,k,girth):
    H,color,K,port=encode(Q,girth)
    a0=min(sum(c==0 for c in color.values()),sum(c==1 for c in color.values()))
    side=0 if sum(c==0 for c in color.values())==a0 else 1
    r=a0-K-k; assert r>=1
    if color[port]!=side:
        o=len(H); H=nx.disjoint_union(H,nx.path_graph(7));H.add_edge(port,o+1)
        port=o+5; a0+=3; K+=3
    P,padport,ap,cp=flower(r,girth)
    o=len(H); G=nx.disjoint_union(H,P); G.add_edge(port,o+padport)
    a=min(len(S) for S in nx.bipartite.sets(G))
    assert a==a0+ap
    assert cp-ap==r
    assert sum(d>3 for _,d in G.degree())==1
    assert dd2(G) and nx.is_connected(G) and nx.check_planarity(G)[0] and nx.is_bipartite(G)
    return G,a,r

if __name__=='__main__':
    ncases=0
    for Q in nx.graph_atlas_g():
        if not (2<=len(Q)<=4) or not nx.is_connected(Q) or not nx.check_planarity(Q)[0]:continue
        t=tau(Q)
        for k in sorted({max(0,t-1),t,t+1}):
            G,a,r=reduce(Q,k,3 if ncases%2 else 8)
            c=optimum(G)
            assert c-a==t-k,(len(Q),t,k,a,c,r)
            ncases+=1
        print('source',len(Q), 'PASS',flush=True)
    print(ncases,'exact calibrated endpoints PASS')
