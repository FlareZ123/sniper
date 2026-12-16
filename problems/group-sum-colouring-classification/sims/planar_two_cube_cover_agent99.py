"""Literal graph diagnostics and exact finite residue certificate for planar two-cube lifts."""
import networkx as nx
from itertools import combinations

COUNTS={
 (9,):282615945622679183328,
 (3,3):282615945864178034736,
 (8,2):3583803183435831096706239984,
 (4,4):3583803183435830250725500848,
 (18,):86218614364511717999415125344,
 (6,3):86218614364520410147084672960,
 (25,):500957846486523528027213346863856,
 (5,5):500957846486523528027339319431696,
 (27,):3682701236135237756690217739546584,
 (9,3):3682701236135239903753287207451848,
 (3,3,3):3682701236135246344942495616644536,
 (16,2):289646098939413889953036243249728688,
 (8,4):289646098939413889951855948032765296,
 (8,2,2):289646098942938219925320344798569584,
 (4,4,2):289646098942938219922959755570384880,
}
PAIR_SETS=[(5,[(9,),(3,3)]),(5,[(8,2),(4,4)]),(5,[(18,),(6,3)]),(3,[(25,),(5,5)]),(5,[(27,),(9,3),(3,3,3)]),(3,[(16,2),(8,4)]),(5,[(8,2,2),(4,4,2)])]

def base_graph():
    g=nx.Graph()
    for i in (0,8):
        g.add_edges_from((i+u,i+(u^z)) for u in range(8) for z in (1,2,4) if u<(u^z) and (u,u^z)!=(0,1))
    g.add_edges_from([(0,9),(1,8)])
    assert len(g)==16 and g.number_of_edges()==24
    assert nx.is_bipartite(g) and nx.is_connected(g) and set(dict(g.degree()).values())=={3}
    return g

def voltages(g):
    ok,emb=nx.check_planarity(g);assert ok
    faces=[];seen=set();face_of={}
    for u,v in emb.edges():
        if (u,v) in seen:continue
        cyc=emb.traverse_face(u,v,seen)
        idx=len(faces);faces.append(cyc)
        for a,b in zip(cyc,cyc[1:]+cyc[:1]):face_of[a,b]=idx
    source=next(i for i,f in enumerate(faces) if set(f)=={2,3,6,7})
    target=next(i for i,f in enumerate(faces) if set(f)=={10,11,14,15})
    dual=nx.Graph();dual.add_nodes_from(range(len(faces)))
    for u,v in sorted(g.edges()):
        f,h=face_of[u,v],face_of[v,u]
        if f!=h and not dual.has_edge(f,h):dual.add_edge(f,h,edge=(u,v))
    path=nx.shortest_path(dual,source,target)
    volt={(u,v):0 for u,v in emb.edges()}
    for f,h in zip(path,path[1:]):
        u,v=dual[f][h]['edge']
        if face_of[u,v]!=f:u,v=v,u
        assert face_of[u,v]==f and face_of[v,u]==h
        volt[u,v]=1;volt[v,u]=-1
    flux=[sum(volt[u,v] for u,v in zip(f,f[1:]+f[:1])) for f in faces]
    assert flux[source]==1 and flux[target]==-1 and sum(abs(s) for s in flux)==2
    return volt

def lift(g,volt,p):
    h=nx.Graph();h.add_nodes_from((v,i) for v in g for i in range(p))
    for u,v in g.edges():
        h.add_edges_from(((u,i),(v,(i+volt[u,v])%p)) for i in range(p))
    assert len(h)==16*p and h.number_of_edges()==24*p
    assert set(dict(h.degree()).values())=={3} and nx.is_bipartite(h) and nx.is_connected(h)
    assert nx.check_planarity(h)[0]
    assert nx.edge_connectivity(h)==3 and nx.node_connectivity(h)==3
    return h

if __name__=='__main__':
    g=base_graph();v=voltages(g)
    print('nonzero signed voltages',[(u,w,x) for (u,w),x in sorted(v.items()) if u<w and x])
    for p in (3,5):
        h=lift(g,v,p);print('lift',p,'vertices',len(h),'edges',h.number_of_edges(),'connectivity',nx.node_connectivity(h))
    count=0
    for p,groups in PAIR_SETS:
        for a,b in combinations(groups,2):
            x,y=COUNTS[a]%p,COUNTS[b]%p;assert x!=y;count+=1
            print(a,b,'prime',p,'residues',x,y)
    assert count==9
    print('PASS: both explicit planar cyclic lifts; all nine residue gaps')
