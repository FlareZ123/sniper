#!/usr/bin/env python3
"""Exact rank-decomposition / split-composition diagnostics for tree incidence."""
import networkx as nx
from itertools import product

def name(kind,v,i=None):return f'{kind}:{v}:{i}'
def balance(items):
    if len(items)==1:return items[0]
    m=len(items)//2;return (balance(items[:m]),balance(items[m:]))
def split(g,x,h,y):
    a,b=list(g[x]),list(h[y]);assert not set(g)&set(h)
    g=nx.compose(g,h);g.remove_nodes_from([x,y]);g.add_edges_from(product(a,b));return g

def construct(d,v=(),root=True):
    p=name('parent',v);g=nx.Graph();g.add_node(p)
    if len(v)==d-1:
        rows=[name('path',v,i) for i in range(d)];g.add_edges_from((p,r) for r in rows)
        tree=balance(rows)
    else:
        resources=[name('resource',v+(i,)) for i in range(d)]
        rows=[name('sibling',v,i) for i in range(d)]
        ports=[name('child',v,i) for i in range(d)]
        g.add_edges_from(zip(ports,resources));g.add_edges_from((p,c) for c in ports)
        g.add_edges_from(product(resources,rows))
        pairs=[]
        for i,c in enumerate(ports):
            h,T=construct(d,v+(i,),False)
            g=split(g,c,h,name('parent',v+(i,)))
            pairs.append((T,resources[i]))
        tree=balance(pairs+[balance(rows)])
    if root:
        r=name('resource',());g=nx.relabel_nodes(g,{p:r});tree=(r,tree)
    return g,tree

def incidence(d):
    g=nx.Graph()
    for lev in range(d):
        for v in product(range(d),repeat=lev):
            x=name('resource',v);g.add_node(x)
            if lev<d-1:
                g.add_edges_from((name('sibling',v,i),name('resource',v+(j,))) for i in range(d) for j in range(d))
            else:
                g.add_edges_from((name('path',v,i),name('resource',v[:j])) for i in range(d) for j in range(d))
    return g

def rank_check(g,tree):
    idx={v:i for i,v in enumerate(g)};adj={v:sum(1<<idx[w] for w in g[v]) for v in g};full=(1<<len(g))-1
    cuts=0;maximum=0
    def visit(t):
        nonlocal cuts,maximum
        if isinstance(t,str):S={t};mask=1<<idx[t]
        else:
            a,A=visit(t[0]);b,B=visit(t[1]);assert not a&b;S=a|b;mask=A|B
        piv={};outside=full^mask
        for v in S:
            x=adj[v]&outside
            while x:
                i=x.bit_length()-1
                if i not in piv:piv[i]=x;break
                x^=piv[i]
        r=len(piv);assert r<=2;maximum=max(maximum,r);cuts+=1
        return S,mask
    S,M=visit(tree);assert S==set(g) and M==full and maximum==2
    return cuts-1,maximum

def main():
    for d in range(2,6):
        g,T=construct(d);h=incidence(d)
        assert set(g)==set(h) and {frozenset(e) for e in g.edges}=={frozenset(e) for e in h.edges}
        assert nx.is_connected(g) and min(dict(g.degree).values())==d
        a=(0,)+(0,)*(d-2);b=(1,)+(0,)*(d-2)
        C=[name('resource',()),name('path',a,0),name('resource',(0,)),name('sibling',(),0),name('resource',(1,)),name('path',b,0)]
        assert len(set(C))==6 and all(g.has_edge(C[i],C[j])==((i-j)%6 in (1,5)) for i in range(6) for j in range(i))
        n,r=rank_check(g,T);print(f'd={d}: n={len(g)}, cuts={n}, max rank={r}, split graph equality and induced C6 PASS')
if __name__=='__main__':main()
