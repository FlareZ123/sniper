"""Exact local certificates and literal graph checks. Python 3 + NetworkX."""
from collections import Counter
from itertools import product
import networkx as nx
A,B,C=0,1,2
flip=(A,C,B)
Q=[(C,C,C),(B,A,A),(A,B,A),(A,A,B)]
R=[(B,B,B),(C,A,A),(A,C,A),(A,A,C)]
F=[(C,C,C),(B,A,A),(A,B,A)]
CUBE_E=[(1,2),(1,5),(2,3),(2,6),(3,7),(4,5),(4,7),(5,6),(6,7)]
CUBE_P=[1,4,3]
HEX_E=[(1,2),(1,7),(2,3),(2,8),(3,4),(3,9),(4,5),(4,10),(5,11),(6,7),(6,11),(7,8),(8,9),(9,10),(10,11)]
HEX_P=[1,6,5]
HEX_T=[0,0,0,1,1,0,1,1,0,1,0]
def adjacency(edges,ports,n):
    out={v:[] for v in range(1,n+1)}
    for u,v in edges:out[u].append(v);out[v].append(u)
    for i,v in enumerate(ports):out[v].append(-1-i)
    assert all(len(out[v])==3 for v in out)
    return out
HEX_ADJ=adjacency(HEX_E,HEX_P,11)
def typed_profile():
    a=HEX_ADJ;vs=tuple(a);order=[];remaining=set(vs)
    while remaining:
        v=max(remaining,key=lambda u:sum(w in order for w in a[u]));order.append(v);remaining.remove(v)
    out=Counter();chosen={}
    def rec(k):
        if k==len(order):
            out[tuple(chosen[v][a[v].index(-1-i)] for i,v in enumerate(HEX_P))]+=1;return
        v=order[k]
        for p in (Q,R)[HEX_T[v-1]]:
            if any(w in chosen and p[i]!=flip[chosen[w][a[w].index(v)]] for i,w in enumerate(a[v])):continue
            chosen[v]=p;rec(k+1);del chosen[v]
    rec(0);return out
def raw_profile():
    G=nx.Graph(CUBE_E);out=Counter();vs=list(G)
    for bits in product([0,1],repeat=len(vs)):
        x=dict(zip(vs,bits));cov={v:x[v]+sum(x[w] for w in G[v]) for v in vs}
        if any(cov[v]!=1 for v in vs if v not in CUBE_P) or any(cov[v]>1 for v in CUBE_P):continue
        out[tuple(C if x[v] else A if cov[v] else B for v in CUBE_P)]+=1
    return out
def check_tables():
    assert raw_profile()==Counter({p:1 for p in R})
    assert typed_profile()==Counter({p:1 for p in F})
    return raw_profile(),typed_profile()
def alloc(G,n):
    s=len(G);G.add_nodes_from(range(s,s+n));return list(range(s,s+n))
def insert(G,t):
    if t==0:
        v=alloc(G,1)[0];return [v,v,v]
    if t==1:
        vs=alloc(G,7);at=dict(zip(range(1,8),vs));G.add_edges_from((at[u],at[v]) for u,v in CUBE_E);return [at[v] for v in CUBE_P]
    assert t==2
    ports={v:insert(G,HEX_T[v-1]) for v in range(1,12)}
    G.add_edges_from((ports[u][HEX_ADJ[u].index(v)],ports[v][HEX_ADJ[v].index(u)]) for u,v in HEX_E)
    return [ports[v][HEX_ADJ[v].index(-1-i)] for i,v in enumerate(HEX_P)]
def construct(H):
    assert nx.is_connected(H) and nx.is_bipartite(H) and set(dict(H.degree()).values())=={3}
    planar,emb=nx.check_planarity(H);assert planar
    color=nx.bipartite.color(H);G=nx.Graph();outer={}
    for v in H:
        ns=list(emb.neighbors_cw_order(v))
        q=[insert(G,2)]+[insert(G,0) for _ in ns[1:]]
        r=[insert(G,1) for _ in ns]
        q[0]=[q[0][2],q[0][0],q[0][1]] if color[v]==0 else [q[0][0],q[0][2],q[0][1]]
        cyc=[z for i in range(len(ns)) for z in ((q[i],r[i]) if color[v]==0 else (r[i],q[i]))]
        for i in range(len(cyc)):G.add_edge(cyc[i][1],cyc[(i+1)%len(cyc)][0])
        for i,u in enumerate(ns):outer[v,u]=(q[i][2],r[i][2])
    for u,v in H.edges:G.add_edges_from(zip(outer[u,v],outer[v,u]))
    assert set(dict(G.degree()).values())=={3}
    assert nx.is_bipartite(G) and nx.check_planarity(G)[0] and nx.edge_connectivity(G)==3
    return G
def exact_cover_count(G,node_limit=3000000):
    vs=list(G);idx={v:i for i,v in enumerate(vs)};n=len(vs);mask=(1<<n)-1
    N=[sum(1<<idx[u] for u in [v,*G[v]]) for v in vs]
    conflict=[]
    for m in N:
        b=0
        while m:
            bit=m&-m;m-=bit;b|=N[bit.bit_length()-1]
        conflict.append(b)
    calls=0
    def rec(uncovered,available):
        nonlocal calls;calls+=1
        if calls>node_limit:raise RuntimeError('node cap')
        if not uncovered:return 1
        u=uncovered;best=None;bc=5
        while u:
            bit=u&-u;u-=bit;col=bit.bit_length()-1;s=N[col]&available;k=s.bit_count()
            if k==0:return 0
            if k<bc:
                best=s;bc=k
                if k==1:break
        total=0
        while best:
            bit=best&-best;best-=bit;c=bit.bit_length()-1
            total+=rec(uncovered&~N[c],available&~conflict[c])
        return total
    import sys;sys.setrecursionlimit(max(3000,n+100))
    return rec(mask,mask),calls
def count_is(G):
    vs=list(G);idx={v:i for i,v in enumerate(vs)}
    E=[(1<<idx[u])|(1<<idx[v]) for u,v in G.edges]
    return sum(all(m&e!=e for e in E) for m in range(1<<len(vs)))
if __name__=='__main__':
    print('local tables',check_tables(),flush=True)
    for k in [4,6,8]:
        H=nx.circular_ladder_graph(k);G=construct(H);w=count_is(H)
        print('prism',k,'source',len(H),'output',len(G),'independent sets',w,flush=True)
        x,calls=exact_cover_count(G)
        print('literal codes',x,'search calls',calls,flush=True)
        assert x==w
