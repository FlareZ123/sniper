#!/usr/bin/env python3
"""Independent rooted local-constraint DP; NetworkX generates trees."""
from itertools import product
import argparse
import networkx as nx
INF=10**12

def optimum(g,mode):
    root=next(iter(g)); order=[root]; par={root:None}
    for v in order:
        for w in g[v]:
            if w!=par[v]:
                assert w not in par
                par[w]=v; order.append(w)
    assert len(order)==len(g)
    tab={}
    for v in reversed(order):
        children=[w for w in g[v] if w!=par[v]]
        for a in range(2):
            c={(0,0):0}
            for w in children:
                d={}
                for (i,j),val in c.items():
                    for b in range(2):
                        t=(min(2,i+b),min(2,j+1-b))
                        d[t]=min(d.get(t,INF),val+tab[w,a,b])
                c=d
            for p in (None,0,1):
                best=INF
                for (i,j),val in c.items():
                    i+=int(p==1); j+=int(p==0)
                    ok=(i>=1) if not a else (mode=='ordinary' or (mode=='certified' and j!=1) or (mode=='dd2' and j>=2))
                    if ok: best=min(best,val+a)
                tab[v,p,a]=best
    return min(tab[root,None,0],tab[root,None,1])

def brute(g,mode):
    vs=list(g); best=INF
    for bits in product(range(2),repeat=len(vs)):
        k=sum(bits)
        if k>=best: continue
        d={v for v,b in zip(vs,bits) if b}
        if not all(v in d or any(w in d for w in g[v]) for v in g): continue
        if mode=='certified' and any(sum(w not in d for w in g[v])==1 for v in d): continue
        if mode=='dd2' and any(sum(w not in d for w in g[v])<2 for v in d): continue
        best=k
    return best

def minimal_dd2(g):
    if optimum(g,'dd2')>=INF: return False
    for u,v in list(g.edges):
        g.remove_edge(u,v)
        all_dd2=all(optimum(g.subgraph(c),'dd2')<INF for c in nx.connected_components(g))
        g.add_edge(u,v)
        if all_dd2: return False
    return True

def is_good(g):
    if len(g)<3: return False
    if max(dict(g.degree()).values())==len(g)-1: return True
    for d in nx.bipartite.sets(g):
        if not all(g.degree(v)==2 for v in d): continue
        h=nx.Graph(); h.add_nodes_from(set(g)-set(d)); h.add_edges_from(tuple(g[v]) for v in d)
        if not nx.is_tree(h): continue
        core={v for v in h if h.degree(v)>1}
        if len(core)<=2 and all(any(h.degree(w)==1 for w in h[v]) for v in core): return True
    return False

def decompositions(g):
    es=list(g.edges)
    for keep in product(range(2),repeat=len(es)):
        f=nx.Graph(); f.add_nodes_from(g); f.add_edges_from(e for e,k in zip(es,keep) if k)
        cs=[f.subgraph(c).copy() for c in nx.connected_components(f)]
        if any(len(c)<3 for c in cs): continue
        if all(minimal_dd2(c) for c in cs): yield all(is_good(c) for c in cs)

def author_witness():
    return nx.Graph([(0,1),(1,2),(2,3),(3,4),(3,5),(0,6),(6,7),(7,8),(8,9),(0,10),(10,11)])

def reverse_witness(h,M):
    g=nx.Graph(); M={frozenset(e) for e in M}
    for v in h: g.add_edges_from([(('v',v),('s',v)),(('s',v),('l',v))])
    for j,(u,v) in enumerate(h.edges):
        x=('x',j); g.add_edges_from([(('v',u),x),(x,('v',v))])
        if frozenset((u,v)) not in M:
            d=('d',j); g.add_edges_from([(x,d),(d,('f',j)),(d,('g',j))])
    return g

def fan(k,m,extra=False,thin=False):
    g=nx.Graph()
    for i in range(k): g.add_edges_from([('v',('s',i)),(('s',i),('l',i))])
    for j in range(m):
        g.add_edges_from([('v',('a',j)),(('a',j),('b',j)),(('b',j),('d',j)),(('d',j),('u',j))])
        if not thin: g.add_edge(('d',j),('w',j))
    if extra: g.add_edges_from([(('d',0),'extra'),('extra','extra1'),('extra','extra2')])
    return g

def main(limit):
    t=author_witness(); assert [brute(t,z) for z in ('ordinary','certified','dd2')]==[4,5,5]
    ds=list(decompositions(t)); assert ds and all(ds)
    print('original witness:',len(t),[optimum(t,z) for z in ('ordinary','certified','dd2')], 'minimal decompositions',len(ds))
    t=reverse_witness(nx.path_graph(3),[(1,2)]); assert [brute(t,z) for z in ('ordinary','certified','dd2')]==[5,5,5]
    ds=list(decompositions(t)); assert any(ds) and not all(ds)
    print('reverse witness:',len(t),[optimum(t,z) for z in ('ordinary','certified','dd2')], 'good,bad decompositions',sum(ds),len(ds)-sum(ds))
    for m in range(2,101):
        for extra in (False,True):
            t=fan(m-1,m,extra)
            assert optimum(t,'ordinary')==2*m+int(extra)
            assert optimum(t,'certified')==3*m-1+int(extra)
            assert optimum(t,'dd2')<INF
        t=fan(m-1,m,thin=True)
        assert optimum(t,'ordinary')==2*m and optimum(t,'certified')==3*m-1
    assert list(decompositions(fan(1,2)))==[True]
    c=0
    for n in range(3,10):
        for h in nx.nonisomorphic_trees(n):
            M=nx.max_weight_matching(h,maxcardinality=True); t=reverse_witness(h,M)
            assert optimum(t,'ordinary')==optimum(t,'certified')==optimum(t,'dd2')==2*n-1
            c+=1
    print('extremal fans: 297; reverse family cores:',c)
    count=0
    for n in range(3,limit+1):
        total=dd2=0; gapmax=-1; witness=None
        for t in nx.nonisomorphic_trees(n):
            total+=1; a=optimum(t,'ordinary'); b=optimum(t,'certified'); d=optimum(t,'dd2')
            if n<=8:
                for mode,x in zip(('ordinary','certified','dd2'),(a,b,d)): assert brute(t,mode)==x
            if d>=INF: continue
            dd2+=1
            assert b-a<=max(0,(a-2)//2), (n,a,b,list(t.edges))
            if b-a>0: assert n>=5*(b-a)+4
            if b-a>gapmax: gapmax=b-a; witness=(a,b,list(t.edges))
        count+=total
        print(n,total,dd2,gapmax,witness,flush=True)
    print('PASS total trees',count)

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--limit',type=int,default=16); main(p.parse_args().limit)
