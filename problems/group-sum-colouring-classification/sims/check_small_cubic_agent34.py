"""Exact small-cubic threshold certificates; Python 3 + C++17 + networkx."""
from itertools import combinations
from pathlib import Path
import subprocess, tempfile
import networkx as nx

def graphs(n):
    seen={}; es=set(); degree=[3]*n
    def rec():
        i=next((k for k,d in enumerate(degree) if d),None)
        if i is None:
            G=nx.Graph(); G.add_nodes_from(range(n)); G.add_edges_from(es)
            if not nx.is_connected(G): return
            h=nx.weisfeiler_lehman_graph_hash(G)
            if any(nx.is_isomorphic(G,F) for F in seen.get(h,[])): return
            seen.setdefault(h,[]).append(G); yield G; return
        d=degree[i]
        for js in combinations([j for j in range(i+1,n) if degree[j]],d):
            degree[i]=0
            for j in js: degree[j]-=1; es.add((i,j))
            if all(degree[k]<=sum(degree[j]>0 for j in range(i+1,n) if k!=j) for k in range(i+1,n)):
                yield from rec()
            for j in js: degree[j]+=1; es.remove((i,j))
            degree[i]=d
    yield from rec()

def poly(exe,G):
    s=f'{len(G)} {G.number_of_edges()}\n'+''.join(f'{a} {b}\n' for a,b in G.edges())
    out=subprocess.check_output([exe],input=s,text=True)
    result={}
    for line in out.splitlines():
        k,c=line.split(); k=tuple(map(int,k.split(','))); result[k]=int(c)
    return result

def coeff(P,t):
    return {k[0]:v for k,v in P.items() if k[1:]==(t,)}

if __name__=='__main__':
    src=Path(__file__).with_name('cubic_dc_agent34.cpp')
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'count')
        subprocess.run(['g++','-std=c++17','-O3',str(src),'-o',exe],check=True)
        for n,num,bound in [(4,1,2),(6,2,3),(8,5,4)]:
            gs=list(graphs(n)); assert len(gs)==num
            for G in gs:
                P=poly(exe,G)
                assert all(t<=bound for k in P for t in k[1:]),(n,P)
                if n==6 and nx.is_isomorphic(G,nx.complete_bipartite_graph(3,3)):
                    assert coeff(P,2)=={0:-6}
                    assert all(not k[1:] or k[1:]==(2,) for k in P)
                if n==6 and nx.is_isomorphic(G,nx.circular_ladder_graph(3)):
                    assert coeff(P,3)=={0:-18,1:6}
                    assert all(3 not in k[1:] or k[1:]==(3,) for k in P)
                D=nx.Graph([(0,1),(0,2),(0,3),(1,2),(1,3),(2,4),(3,5),(4,6),(4,7),(5,6),(5,7),(6,7)])
                if n==8 and nx.is_isomorphic(G,D):
                    assert coeff(P,4)=={0:568,1:-280,2:52,3:-4}
                    assert all(4 not in k[1:] or k[1:]==(4,) for k in P)
            print('PASS n=',n,'connected simple cubic types=',num,'torsion prime-power support <=',bound,flush=True)
