#!/usr/bin/env python3
"""Linear-time certified-domination deletion profiles on pseudoforests.
Run --check for direct subset-enumeration and structural classification diagnostics.
"""
import argparse
import random
from collections import Counter
import networkx as nx

INF=10**12
EMPTY=((0,INF,INF),(0,INF,INF))
I=tuple(tuple(0 if i==j else INF for j in range(4)) for i in range(4))

def valid(a,k): return k>=1 if a==0 else k!=1

def conv(p,q):
    p0,p1,p2=p;q0,q1,q2=q
    return (min(INF,p0+q0),min(INF,p0+q1,p1+q0),
            min(INF,p2+min(q),p1+min(q1,q2),p0+q2))

def comb(P,Q): return tuple(conv(P[a],Q[a]) for a in (0,1))

def incoming(msg): return tuple((msg[a][a],msg[1-a][a],INF) for a in (0,1))

def pre_suf(v,ns,m):
    pre=[EMPTY];suf=[None]*(len(ns)+1);suf[-1]=EMPTY
    for u in ns:pre.append(comb(pre[-1],incoming(m[u,v])))
    for i in reversed(range(len(ns))):suf[i]=comb(incoming(m[ns[i],v]),suf[i+1])
    return pre,suf

def local(P,a,extra):
    return min(INF,a+min(P[a][k] for k in range(3) if valid(a,min(2,k+extra))))

def finish(P): return tuple(tuple(local(P,a,a!=b) for b in (0,1)) for a in (0,1))

def free(m): return min(m[0][0],m[1][1])

def mul(A,B):
    return tuple(tuple(min(INF,*(A[i][k]+B[k][j] for k in range(4))) for j in range(4)) for i in range(4))

def matrix(P):
    return tuple(tuple(local(P,i%2,(i//2!=i%2)+(j%2!=i%2)) if i%2==j//2 else INF
                       for j in range(4)) for i in range(4))

def pathcost(A): return min(A[i][j] for i in (0,3) for j in (0,3))

def connected_profile(g):
    n=len(g);e=g.number_of_edges()
    if n==0:return 0,{},{}
    if e==n-1:cycle=[];roots=[next(iter(g))]
    elif e==n:cycle=nx.cycle_basis(g)[0];roots=cycle
    else:raise ValueError('not a connected pseudoforest component')
    parent={u:None for u in roots};order=list(roots);children={u:[] for u in g}
    for u in order:
        for v in g[u]:
            if v not in parent:
                parent[v]=u;children[u].append(v);order.append(v)
    m={}
    for u in reversed(order):
        if parent[u] is not None:
            P,_=pre_suf(u,children[u],m);m[u,parent[u]]=finish(P[-1])
    ed={};vd={}
    if not cycle:
        root=roots[0];P,_=pre_suf(root,children[root],m);k=free(finish(P[-1]))
    else:
        mats=[];br=[]
        for u in cycle:
            p,s=pre_suf(u,children[u],m);br.append((p,s));mats.append(matrix(p[-1]))
        c=len(cycle);pre=[I];suf=[None]*(c+1);suf[-1]=I
        for M in mats:pre.append(mul(pre[-1],M))
        for i in reversed(range(c)):suf[i]=mul(mats[i],suf[i+1])
        k=min(pre[-1][i][i] for i in range(4))
        for i,u in enumerate(cycle):
            Q=mul(suf[i+1],pre[i])
            vd[u]=pathcost(Q)+sum(free(m[w,u]) for w in children[u])
            ed[frozenset((u,cycle[(i+1)%c]))]=pathcost(mul(suf[i+1],pre[i+1]))
            p,s=br[i]
            for j,w in enumerate(children[u]):
                P=comb(p[j],s[j+1])
                m[u,w]=tuple(tuple(min(INF,*(local(P,a,(x!=a)+(y!=a)+(b!=a))+Q[2*a+y][2*x+a]
                                      for x in (0,1) for y in (0,1))) for b in (0,1)) for a in (0,1))
    for u in order:
        if cycle and parent[u] is None:continue
        ns=list(g[u]);pre,suf=pre_suf(u,ns,m)
        for i,w in enumerate(ns):
            if parent[w]==u:m[u,w]=finish(comb(pre[i],suf[i+1]))
    for u in g:
        if u not in vd:vd[u]=sum(free(m[v,u]) for v in g[u])
        for v in children[u]:ed[frozenset((u,v))]=free(m[u,v])+free(m[v,u])
    return k,ed,vd

def profiles(g):
    parts=[connected_profile(g.subgraph(C)) for C in nx.connected_components(g)]
    total=sum(k for k,_,_ in parts);ed={};vd={}
    for k,E,V in parts:
        ed.update({e:total-k+x for e,x in E.items()})
        vd.update({v:total-k+x for v,x in V.items()})
    return total,ed,vd

def brute(g):
    g=nx.convert_node_labels_to_integers(g);n=len(g);a=[sum(1<<u for u in g[v]) for v in g];full=(1<<n)-1
    best=n
    for d in range(1<<n):
        if d.bit_count()>=best:continue
        if all((a[v]&(full^d)).bit_count()!=1 if d>>v&1 else a[v]&d for v in g):best=d.bit_count()
    return best

def class_expected(g):
    n=len(g)
    if g.number_of_edges()==n-1:return n<=2,False
    core=nx.k_core(g,k=2);m=len(core)
    leaves=set(g)-set(core)
    if not leaves:return m!=4,m>=6 and m%3!=1
    if any(g.degree(v)!=1 for v in leaves):return False,False
    S={next(iter(g[v])) for v in leaves}
    alternate=(len(S)*2==m and len(S)==len(leaves) and all((u in S)!=(v in S) for u,v in core.edges()))
    return False,alternate

def check_full(g,counts):
    k,E,V=profiles(g)
    assert k==brute(g)
    for u,v in g.edges():
        h=g.copy();h.remove_edge(u,v);assert E[frozenset((u,v))]==brute(h)
        counts['direct_edges']+=1
    for u in g:
        h=g.copy();h.remove_node(u);assert V[u]==brute(h)
        counts['direct_vertices']+=1
    counts['direct_graphs']+=1

def check_class(g,counts):
    k,E,V=profiles(g);got=(all(x==k for x in E.values()),all(x==k for x in V.values()))
    assert got==class_expected(g),(g.edges(),k,got,class_expected(g))
    counts['class_graphs']+=1
    counts['edge_stable']+=got[0];counts['vertex_stable']+=got[1]

def run_checks():
    counts=Counter();rng=random.Random(10102026)
    for g in nx.graph_atlas_g():
        if all(g.subgraph(C).number_of_edges()<=len(C) for C in nx.connected_components(g)):
            check_full(g,counts)
            if len(g) and nx.is_connected(g):check_class(g,counts)
    for _ in range(200):
        n=rng.randrange(5,12);g=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        if rng.randrange(2):g.add_edge(*rng.choice(list(nx.non_edges(g))))
        check_full(g,counts);check_class(g,counts)
    for n in range(2,13):
        for g in nx.nonisomorphic_trees(n):check_class(g,counts)
    for m in range(3,10):
        for mask in range(1<<m):
            g=nx.cycle_graph(m)
            for i in range(m):
                if mask>>i&1:g.add_edge(i,len(g))
            check_class(g,counts)
    for _ in range(200):
        n=rng.randrange(10,40);g=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        g.add_edge(*rng.choice(list(nx.non_edges(g))));check_class(g,counts)
    print(dict(counts))

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    if args.check:run_checks()
