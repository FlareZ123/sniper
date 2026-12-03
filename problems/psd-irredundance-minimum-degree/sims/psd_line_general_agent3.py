"""Compile literal C++ diagnostic, generate all connected atlas bases, compare theorem."""
from pathlib import Path
import subprocess, tempfile
import networkx as nx

HERE=Path(__file__).resolve().parent
special=[nx.complete_bipartite_graph(2,2), nx.complete_bipartite_graph(2,3),
         nx.complete_bipartite_graph(2,3), nx.complete_graph(4), nx.complete_graph(5),
         nx.circular_ladder_graph(3), nx.complete_bipartite_graph(3,3), nx.complete_graph(6)]
special[0].add_edge(0,1)  # diamond
special[2].add_edge(2,3)  # one edge in the triple part
comatching=nx.complete_graph(5);comatching.remove_edges_from([(0,1),(2,3)]);special.append(comatching)

def expected(h):
    n=len(h)
    return nx.is_tree(h) or (n>=3 and all(d==2 for _,d in h.degree())) or any(nx.is_isomorphic(h,q) for q in special)

graphs={i:g for i,g in enumerate(nx.graph_atlas_g()) if len(g)>=2 and nx.is_connected(g)}
text=''.join(' '.join(map(str,[i,len(g),g.number_of_edges(),*(v for e in g.edges for v in e)]))+'\n' for i,g in graphs.items())
with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/'line_check'
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'psd_line_general_agent3.cpp'),'-o',str(exe)],check=True)
    p=subprocess.run([str(exe)],input=text,text=True,capture_output=True,check=True)
    print(p.stderr.strip())
    rows=[list(map(int,l.split())) for l in p.stdout.splitlines()]
assert len(rows)==len(graphs)==995
assert {r[0] for r in rows}==set(graphs)
for i,n,m,mat,pt,pb,r,mask,wx,wy in rows:
    h=graphs[i]
    assert bool(mat)==expected(h),(i,n,m)
    if nx.is_biconnected(h) and n>=3:
        assert bool(mat)==(not pb),(i,'bridge criterion')
        if mat: assert r==n-2
    if mat and nx.is_tree(h):
        leaves=sum(d==1 for _,d in h.degree());assert r==n-leaves
    if not mat: assert mask and wx and wy
print('PASS: all 995 classifications, 538 biconnected bridge criteria, dual ranks, and negative exchange witnesses.')
