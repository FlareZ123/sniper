"""Finite diagnostics of the two-rail host and filter centers, not a proof.
Small cap: cube with opposite edges removed (no large girth assertion)."""
import networkx as nx
base=[(1,-2),(1,0),(-1,1),(1,2),(1,4)]
centers=sorted({(a*b,s+t) for a,s in base for b,t in base},key=lambda x:(x[1],x[0]))
m=[]
for j,(a,s) in enumerate(centers):
    m.append(16*(4+sum((s-t+1)*v for (b,t),v in zip(centers[:j],m) if t<s)))
    assert -m[j]+16*sum((s-t+1)*v for (b,t),v in zip(centers[:j],m[:j]) if t<s)==-64
print('PASS',len(centers),'centers',centers,'degree',sum(m))
def expand(G,length):
    H=nx.Graph(); colors=nx.bipartite.color(G)
    for r in range(2): H.add_nodes_from((r,v) for v in G)
    j=0
    for u,v in G.edges():
        prev=[(r,u) for r in range(2)]
        for k in range(length):
            cap=nx.convert_node_labels_to_integers(nx.cubical_graph()); col=nx.bipartite.color(cap)
            e=next(iter(cap.edges)); f=next((x,y) for x,y in cap.edges if not set((x,y))&set(e))
            cap.remove_edges_from([e,f]); assert nx.is_connected(cap)
            terminals=list(e+f)
            H.add_edges_from(((j,'cap',x),(j,'cap',y)) for x,y in cap.edges)
            mains=[]
            for r in range(2):
                x=(j,r,'L'); y=(j,r,'R'); H.add_edges_from([(prev[r],x),(x,y)]); prev[r]=y
                mains.extend([(x,1-colors[u]),(y,colors[u])])
            for x,c in mains:
                t=next(t for t in terminals if col[t]==1-c); terminals.remove(t); H.add_edge(x,(j,'cap',t))
            j+=1
        for r in range(2): H.add_edge(prev[r],(r,v))
    return H
basegraphs=[nx.MultiGraph([(0,1)]*3),nx.MultiGraph(nx.cubical_graph()),nx.MultiGraph(nx.complete_bipartite_graph(3,3)),nx.MultiGraph(nx.heawood_graph())]
for G in basegraphs:
    for k in [1,2,3]:
        H=expand(G,k); assert all(d==3 for _,d in H.degree()); assert nx.is_bipartite(H); assert nx.edge_connectivity(H)==3; assert nx.node_connectivity(H)==3
        print('PASS base',len(G),'chain',k,'host',len(H),'3-connected')
