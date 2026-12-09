"""Finite diagnostics; the proof is independent of enumeration. Requires networkx."""
import networkx as nx
from itertools import combinations

def subsets(values):
    s={0}
    for x in values:s |= {z+x for z in s}
    return s

def check(g, w):
    for u,v in g.edges:
        a=subsets(w[frozenset((u,x))] for x in g[u] if x!=v)
        b=subsets(w[frozenset((v,x))] for x in g[v] if x!=u)
        c=w[frozenset((u,v))]
        assert not {x+c for x in a}&b
        assert not a&{x+c for x in b}
    return 2*g.number_of_edges()

def pseudo_label(g):
    col={}; parent={}; arcs=[]; forest=nx.is_forest(g)
    code=(0,2,5) if forest else (0,3,7,13,17)
    for comp in nx.connected_components(g):
        H=g.subgraph(comp); cyc=nx.cycle_basis(H)
        assert len(cyc)<=1
        roots=cyc[0] if cyc else [min(comp)]
        if cyc:
            n=len(roots)
            for i,v in enumerate(roots):
                parent[v]=roots[(i-1)%n]; arcs.append((parent[v],v))
                forbid={col[roots[(i+j)%n]] for j in [-2,-1,1,2] if roots[(i+j)%n] in col}
                col[v]=next(j for j in range(len(code)) if j not in forbid)
        else: col[roots[0]]=0;parent[roots[0]]=None
        queue=list(roots)
        for u in queue:
            for v in H[u]:
                if v in col:continue
                forbid={col[u]}
                if parent[u] is not None:forbid.add(col[parent[u]])
                col[v]=next(j for j in range(len(code)) if j not in forbid)
                parent[v]=u;arcs.append((u,v));queue.append(v)
    d=max(dict(g.degree()).values(),default=1); B=(4 if forest else 7)*(d-1)+1
    A=d*(B*max(code)+d)+1
    cnt={v:0 for v in g}; w={}
    for u,v in arcs:
        cnt[u]+=1;w[frozenset((u,v))]=A+B*code[col[u]]+cnt[u]
    return w

def sparse_label(g):
    # Reverse a degeneracy removal ordering to obtain indegree <= h.
    H=g.copy(); order=[]; h=0
    while H:
        v=min(H,key=lambda v:H.degree(v));h=max(h,H.degree(v));order.append(v);H.remove_node(v)
    if h==0:return {}
    order=order[::-1]; pos={v:i for i,v in enumerate(order)};c={}
    for v in order:
        forbidden={c[u] for u in g[v] if u in c};c[v]=next(i for i in range(h+1) if i not in forbidden)
    m=h+1;K=8*h*m+1;L=K+1;R=L**(m*m-1);C=(K+1)*R
    # Finite diagnostic B_(2h) labels by positional digits, not the efficient field construction.
    edgecolors={};used={v:set() for v in g}
    for u,v in g.edges:
        j=next(i for i in range(2*g.number_of_edges()+1) if i not in used[u] and i not in used[v]);used[u].add(j);used[v].add(j)
        edgecolors[frozenset((u,v))]=(2*h+1)**j
    F=max(edgecolors.values());B=K*F+1;M=C*(m-1)+R;d=max(dict(g.degree()).values());A=d*(B*M+F)+1
    w={}
    for u,v in g.edges:
        if pos[u]>pos[v]:u,v=v,u
        e=frozenset((u,v));t=C*c[u]+L**(c[u]*m+c[v]);w[e]=A+B*t+edgecolors[e]
    return w

if __name__=='__main__':
    p=t=s=checks=0
    for g in nx.graph_atlas_g():
        if not g.number_of_edges():continue
        if all(g.subgraph(C).number_of_edges()<=len(C) for C in nx.connected_components(g)):
            p+=1;t+=nx.is_forest(g);checks+=check(g,pseudo_label(g))
        checks+=check(g,sparse_label(g));s+=1
    print(f'PASS {p} pseudoforests ({t} forests), {s} sparse constructions, {checks} directed edge tests')
