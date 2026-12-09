# Run from this directory after compiling zir_eval.cpp. Requires NetworkX.
import subprocess
import networkx as nx
def corona(H):
    n=len(H);G=nx.Graph();G.add_nodes_from(range(3*n));G.add_edges_from(H.edges)
    for i in range(n):
        G.add_edges_from([(i,n+2*i),(i,n+2*i+1),(n+2*i,n+2*i+1)])
    return G
def encode(G):
    return f"{len(G)} {G.number_of_edges()}\n"+"".join(f"{u} {v}\n" for u,v in G.edges)
bases=[g for g in nx.graph_atlas_g() if 1<=len(g)<=6 and nx.is_connected(g)]
graphs=[x for g in bases for x in (g,corona(g))]
rows=subprocess.check_output(["./zir_eval"],input="".join(map(encode,graphs)),text=True).splitlines()
assert len(rows)==2*len(bases)
for i,g in enumerate(bases):
    a,b=map(lambda s:int(s.split()[1]),rows[2*i:2*i+2])
    assert b==len(g)+a,(g.edges,a,b)
print(f"{len(bases)} connected atlas bases PASS")
