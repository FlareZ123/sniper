#!/usr/bin/env python3
"""Deterministic rank-one two-terminal fragments in every regular degree.
Requires networkx. Exhaustive core counting uses deletion recursion;
large private pads are counted by elementary closed formulas.
"""
from math import gcd
import networkx as nx

CUBIC_EDGES = [(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),(2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),(6,10),(6,16),(6,15),(7,12),(7,8),(10,11),(10,17),(11,14),(11,15),(12,13),(13,15),(14,16),(16,17)]
EXCEPT = {
4:(2,2,1,[(1,4),(4,3),(0,2)]),
5:(2,2,1,[(3,2),(1,4),(4,0)]),
8:(3,3,2,[(5,4),(2,6),(6,3),(1,7),(7,0)]),
10:(4,2,1,[(3,2),(5,4),(1,6),(6,0)]),
11:(4,4,1,[(7,6),(3,5),(2,4),(1,8),(8,0)]),
14:(11,1,2,[(10,9),(8,7),(6,5),(4,11),(3,13),(13,2),(1,12),(12,0)]),
20:(3,3,0,[(2,1),(5,4),(0,3)])}

def matching_parameters(d):
    for t in range(1,(d+2)//3+1):
        u,rem=divmod(d+2-3*t,5)
        if rem or u<0 or t+2*u>d-1 or t>d-1: continue
        if d%2==0 and t%2==0: continue
        if d%2 and t<2: continue
        return t,u
    raise ValueError(d)

def exact_table(g,x,y):
    vs=list(g); ids={v:i for i,v in enumerate(vs)}
    nb=[sum(1<<ids[w] for w in g[v]) for v in vs]
    from functools import lru_cache
    @lru_cache(None)
    def cnt(m):
        if not m:return 1
        v=(m&-m).bit_length()-1
        rest=m&~(1<<v)
        return cnt(rest)+cnt(rest&~nb[v])
    base=((1<<len(vs))-1)&~((1<<ids[x])|(1<<ids[y]))
    return tuple(tuple(0 if i and j and g.has_edge(x,y) else
        cnt(base & ~(nb[ids[x]] if i else 0) & ~(nb[ids[y]] if j else 0))
        for j in (0,1)) for i in (0,1))

def core(d):
    if d in EXCEPT:
        a,b,c,R=EXCEPT[d]
    else:
        t,u=matching_parameters(d);a,b,c=t+2*u,t,0
        R=[(i,a+i) for i in range(t)]+[(t+2*j,t+2*j+1) for j in range(u)]
    r=nx.Graph();r.add_nodes_from(range(d+1));r.add_edges_from(R)
    assert nx.is_forest(r)
    assert all(r.degree(v)==(1 if v<a+b else 2 if v<a+b+c else 0) for v in r)
    g=nx.complement(r);x,y=d+1,d+2;g.add_nodes_from((x,y))
    g.add_edges_from((x,v) for v in range(a))
    g.add_edges_from((y,v) for v in range(a,a+b))
    g.add_edges_from((z,v) for z in (x,y) for v in range(a+b,a+b+c))
    ea=sum(i<a and j<a for i,j in R)
    eb=sum(a<=i<a+b and a<=j<a+b for i,j in R)
    L=d+2-a-b-c
    T=((d+2+(a+b)//2+c,L+a+ea),(L+b+eb,L))
    assert all(g.degree(v)==d for v in range(d+1))
    assert g.degree(x)==a+c and g.degree(y)==b+c
    assert T==exact_table(g,x,y)
    assert T[0][0]*T[1][1]==T[0][1]*T[1][0]
    return g,x,y,T

def add_padding(g,v,d,need):
    factors=[1,1]
    while need>=2:
        h=nx.complete_graph(d+1);h.remove_edge(0,1)
        offset=len(g);g.add_nodes_from(range(offset,offset+d+1))
        g.add_edges_from((offset+a,offset+b) for a,b in h.edges)
        g.add_edges_from(((v,offset),(v,offset+1)))
        factors[0]*=d+3;factors[1]*=d;need-=2
    if need:
        assert d%2==1
        h=nx.complete_graph(d+2);h.remove_edges_from(((0,1),(0,2)))
        h.remove_edges_from((j,j+1) for j in range(3,d+2,2))
        offset=len(g);g.add_nodes_from(range(offset,offset+d+2))
        g.add_edges_from((offset+a,offset+b) for a,b in h.edges);g.add_edge(v,offset)
        factors[0]*=1+d+2+2+(d-1)//2
        factors[1]*=1+d+1+(d-1)//2
    return factors

def fragment(d):
    assert d>=3
    if d==3:
        g=nx.Graph(CUBIC_EDGES);x,y=3,17;T=exact_table(g,x,y)
        assert T==((1273,603),(608,288))
    else:
        g,x,y,T=core(d)
        ax=add_padding(g,x,d,d-1-g.degree(x));ay=add_padding(g,y,d,d-1-g.degree(y))
        T=tuple(tuple(T[i][j]*ax[i]*ay[j] for j in (0,1)) for i in (0,1))
    assert nx.is_connected(g) and not g.has_edge(x,y)
    assert all(g.degree(v)==d-(v in (x,y)) for v in g)
    assert T[0][0]*T[1][1]==T[0][1]*T[1][0]
    s0=gcd(T[0][0],T[1][0]);r0,r1=T[0][0]//s0,T[1][0]//s0
    s1=T[0][1]//r0;assert T==((r0*s0,r0*s1),(r1*s0,r1*s1))
    return g,x,y,(r0,r1),(s0,s1)

def has_short_cycle(g,v,L=5):
    def dfs(w,seen):
        if len(seen)>=3 and v in g[w]:return True
        if len(seen)==L:return False
        return any(dfs(z,seen|{z}) for z in g[w] if z not in seen)
    return any(dfs(u,{v,u}) for u in g[v])

def symmetric_link(d):
    h,x,y,r,s=fragment(d)
    n=len(h);a=nx.convert_node_labels_to_integers(h,label_attribute='orig')
    ids={data['orig']:v for v,data in a.nodes(data=True)}
    k=nx.disjoint_union(a,a);k.add_edge(ids[y],n+ids[y])
    kx,ky=ids[x],n+ids[x]
    C1=s[0]**2+2*s[0]*s[1];C2=r[0]**2+2*r[0]*r[1]
    l=nx.disjoint_union(k,k);l.add_edge(ky,len(k)+kx)
    lx,ly=kx,len(k)+ky
    return k,kx,ky,l,lx,ly,r,C1,C2,n

def trpow(a,b,q):
    T0,T1=2,a
    for _ in range(q):T0,T1=T1,a*T1+a*b*T0
    return T0

def test(d):
    g,x,y,r,s=fragment(d)
    assert all(has_short_cycle(g,v,5) for v in g)
    K,kx,ky,L,lx,ly,r,C1,C2,h=symmetric_link(d)
    for G,a,b in ((K,kx,ky),(L,lx,ly)):
        assert all(G.degree(v)==d-(v in (a,b)) for v in G)
        assert nx.shortest_path_length(G,a,b)+2>5
    assert len(K)==2*h and len(L)==4*h
    B=1+(2*d-5)*h;A=C1*(C1**2*C2)**(d-3)
    w0,w1=(r[0]+r[1])**(d-2),r[0]**(d-2)
    q=16;M=A**q*trpow(w0,w1,q)**2;power=2*B*q
    assert M**(d+1)>(d+2)**power
    assert M**(2*d)<(2**(d+1)-1)**power
    return h,B

if __name__=='__main__':
    import sys
    upper=int(sys.argv[1]) if len(sys.argv)>1 else 25
    for d in range(3,upper+1):
        h,B=test(d);print(f'd={d} fragment={h} vertices_per_port={B}')
