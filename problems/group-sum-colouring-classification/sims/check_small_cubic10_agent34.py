"""Exact ten-vertex census; reuses cubic_dc_agent34.cpp."""
import networkx as nx
from itertools import combinations
from pathlib import Path
import tempfile,subprocess
from check_small_cubic_agent34 import graphs,poly,coeff

def sig(G):
    F=nx.Graph()
    F.add_nodes_from((v,{'type':'v'}) for v in G)
    for i,(u,v,k) in enumerate(G.edges(keys=True)):
        a=('e',i)
        F.add_node(a,type='loop' if u==v else 'edge')
        F.add_edges_from([(a,u),(a,v)])
    return nx.weisfeiler_lehman_graph_hash(F,node_attr='type')

def unique(gs):
    seen={}
    for G in gs:
        h=sig(G)
        if any(nx.is_isomorphic(G,F) for F in seen.get(h,[])):continue
        seen.setdefault(h,[]).append(G);yield G

def augment(G):
    n=len(G);es=list(G.edges(keys=True))
    for (a,b,k),(c,d,l) in combinations(es,2):
        H=G.copy();H.remove_edge(a,b,k);H.remove_edge(c,d,l)
        H.add_edges_from([(a,n),(b,n),(c,n+1),(d,n+1),(n,n+1)]);yield H
    for a,b,k in es:
        H=G.copy();H.remove_edge(a,b,k)
        H.add_edges_from([(a,n),(n,n+1),(n,n+1),(n+1,b)]);yield H
        H=G.copy();H.remove_edge(a,b,k)
        H.add_edges_from([(a,n),(b,n),(n,n+1),(n+1,n+1)]);yield H

def simple(H):
    return not nx.number_of_selfloops(H) and len(set(tuple(sorted(e)) for e in H.edges()))==H.number_of_edges()

def allgraphs10():
    A=nx.MultiGraph();A.add_edges_from([(0,1)]*3)
    B=nx.MultiGraph();B.add_edges_from([(0,0),(0,1),(1,1)])
    gs=[A,B]
    for m,count in [(4,5),(6,17),(8,71),(10,19)]:
        gs=list(unique(H for G in gs for H in augment(G) if m<10 or simple(H)))
        assert len(gs)==count
    return [nx.Graph(G) for G in gs]

def graph(s):
    return nx.Graph([(int(a[0]),int(a[1])) for a in s.split(',')])

W={
 'F0':('07,08,09,12,13,14,23,25,36,45,47,58,67,69,89',{5:{0:-390,1:106,2:-8},8:{0:-24,1:4}},4),
 'F3':('06,07,08,12,13,14,25,29,36,39,45,47,58,67,89',{5:{0:-480,1:138,2:-12}},4),
 'F4':('06,07,08,12,13,14,23,29,36,45,47,58,59,67,89',{5:{0:-1386,1:402,2:-36},7:{0:-8},8:{0:-330,1:78,2:-6}},4),
 'B8':('05,07,08,12,14,19,23,25,36,39,45,47,67,68,89',{3:{0:-1990,1:660,2:-60},4:{0:-300,1:60}},2),
 'B12':('05,06,08,13,14,17,23,27,29,36,45,48,59,67,89',{3:{0:-420,1:96,2:-12}},2)
}

def main():
    src=Path(__file__).with_name('cubic_dc_agent34.cpp')
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'count')
        subprocess.run(['g++','-std=c++17','-O3',str(src),'-o',exe],check=True)
        gs=allgraphs10()
        assert sum(nx.check_planarity(G)[0] for G in gs)==9
        bip=[G for G in gs if nx.is_bipartite(G)]
        assert len(bip)==2 and all(not nx.check_planarity(G)[0] for G in bip)
        found=set()
        for G in gs:
            P=poly(exe,G)
            assert all(t<=8 for k in P for t in k[1:])
            if nx.is_bipartite(G):assert all(t<=4 for k in P for t in k[1:])
            for name,(es,w,bound) in W.items():
                if not nx.is_isomorphic(G,graph(es)):continue
                found.add(name)
                assert nx.check_planarity(G)[0]==name.startswith('F')
                assert nx.is_bipartite(G)==name.startswith('B')
                for t,c in w.items():assert coeff(P,t)==c
                assert all(all(t<=bound for t in k[1:]) or len(k)==2 and k[1] in w for k in P)
        assert found==set(W)
        cube=[G for G in graphs(8) if nx.is_bipartite(G)]
        assert len(cube)==1 and nx.check_planarity(cube[0])[0]
        P=poly(exe,cube[0])
        assert coeff(P,2)=={0:3908,1:-4224,3:-912,4:264,5:-48,6:4}
        assert {k[0]:v for k,v in P.items()if k[1:]==(2,2)}=={0:16,2:2304}
        assert all(not k[1:] or k[1:] in [(2,),(2,2)] for k in P)
        print('PASS 19 connected simple cubic types n=10; all witness coefficients; bipartite and planar minima')

if __name__=='__main__':main()
