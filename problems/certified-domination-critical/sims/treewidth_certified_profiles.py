#!/usr/bin/env python3
"""All certified-domination deletion values from a nice tree decomposition.
The included decomposition constructor uses NetworkX's min-fill heuristic;
the complexity theorem concerns the supplied nice decomposition, not this heuristic.
"""
from collections import defaultdict, Counter
from itertools import product
import argparse, random
import networkx as nx

ABS=6
INF=10**12

def status(x):return x//3

def valid(x):
    return x!=ABS and (x%3>=1 if status(x)==0 else x%3!=1)

def combine(a,b):
    if status(a)!=status(b):return None
    if a==ABS:return ABS
    return 3*status(a)+min(2,a%3+b%3)

def combine_states(a,b):return tuple(combine(x,y) for x,y in zip(a,b))

def sig(a):return tuple(map(status,a))

def upd(d,k,x):
    if x<d.get(k,INF):d[k]=x

def allstates(b):return product(range(7),repeat=len(b))

def ordinary_edge(q,i,j):
    x,y=q[i],q[j]
    if x==ABS or y==ABS or status(x)==status(y):return q
    r=list(q);r[i]=3*status(x)+min(2,x%3+1);r[j]=3*status(y)+min(2,y%3+1)
    return tuple(r)

class Nice:
    def __init__(self):self.nodes=[]
    def node(self,kind,bag,children=(),data=None):
        i=len(self.nodes);self.nodes.append((kind,tuple(sorted(bag)),tuple(children),data));return i
    def bag(self,i):return self.nodes[i][1]
    def change(self,i,bag):
        bag=set(bag);b=set(self.bag(i))
        for v in sorted(b-bag):b.remove(v);i=self.node('forget',b,[i],v)
        for v in sorted(bag-b):b.add(v);i=self.node('intro',b,[i],v)
        return i

def nice_from_decomp(G,TD):
    """Convert an arbitrary valid tree decomposition, with integer graph labels."""
    N=Nice()
    root=next(iter(TD));order=[root];par={root:None};children=defaultdict(list)
    for B in order:
        for C in TD[B]:
            if C not in par:par[C]=B;children[B].append(C);order.append(C)
    owner={}
    for B in order:
        for u in B:
            for v in G[u]:
                if u<v and v in B:owner.setdefault((u,v),B)
    assert len(owner)==G.number_of_edges()
    edges=defaultdict(list)
    for e,B in owner.items():edges[B].append(e)
    at={}
    for B in reversed(order):
        cs=[N.change(at[C],B) for C in children[B]]
        if not cs:cs=[N.change(N.node('leaf',()),B)]
        i=cs[0]
        for j in cs[1:]:i=N.node('join',B,[i,j])
        for e in edges[B]:i=N.node('edge',B,[i],e)
        at[B]=i
    top=N.change(at[root],())
    assert top==len(N.nodes)-1
    assert Counter(d for k,b,c,d in N.nodes if k=='forget')==Counter({v:1 for v in G})
    return N

def solve(N):
    """Inside/outside no-event costs; score one exceptional local transition."""
    F=[]
    for kind,b,cs,d in N.nodes:
        T={}
        if kind=='leaf':T[()]=0
        elif kind=='intro':
            i=b.index(d)
            for q,c in F[cs[0]].items():
                for x in (0,3,ABS):upd(T,q[:i]+(x,)+q[i:],c)
        elif kind=='forget':
            i=N.bag(cs[0]).index(d)
            for q,c in F[cs[0]].items():
                if valid(q[i]):upd(T,q[:i]+q[i+1:],c+status(q[i]))
        elif kind=='edge':
            i,j=map(b.index,d)
            for q,c in F[cs[0]].items():upd(T,ordinary_edge(q,i,j),c)
        elif kind=='join':
            by=defaultdict(list)
            for q,c in F[cs[1]].items():by[sig(q)].append((q,c))
            for q,c in F[cs[0]].items():
                for r,z in by[sig(q)]:upd(T,combine_states(q,r),c+z)
        else:raise ValueError(kind)
        F.append(T)
    k=F[-1][()];B=[None]*len(F);B[-1]={():0};E={};V={}
    # Outside costs for EVERY potentially feasible child state, not just reachable inside states.
    for a in reversed(range(len(F))):
        kind,b,cs,d=N.nodes[a];T=B[a]
        if kind=='leaf':continue
        if kind=='intro':
            i=b.index(d);U={}
            for q in allstates(N.bag(cs[0])):
                z=min(T.get(q[:i]+(x,)+q[i:],INF) for x in (0,3,ABS))
                if z<INF:U[q]=z
            B[cs[0]]=U
        elif kind=='forget':
            i=N.bag(cs[0]).index(d);U={};best=INF
            for q in allstates(N.bag(cs[0])):
                r=q[:i]+q[i+1:];z=T.get(r,INF)
                if valid(q[i]) and z<INF:U[q]=z+status(q[i])
                elif q[i]==ABS:best=min(best,z+F[cs[0]].get(q,INF))
            B[cs[0]]=U;V[d]=best
        elif kind=='edge':
            i,j=map(b.index,d);U={};best=INF
            for q in allstates(b):
                z=T.get(ordinary_edge(q,i,j),INF)
                if z<INF:U[q]=z
                if q[i]!=ABS and q[j]!=ABS:best=min(best,T.get(q,INF)+F[cs[0]].get(q,INF))
            B[cs[0]]=U;E[frozenset(d)]=best
        elif kind=='join':
            for child,sibling in ((cs[0],cs[1]),(cs[1],cs[0])):
                by=defaultdict(list)
                for q,c in F[sibling].items():by[sig(q)].append((q,c))
                U={}
                for q in allstates(b):
                    z=min((c+T.get(combine_states(q,r),INF) for r,c in by[sig(q)]),default=INF)
                    if z<INF:U[q]=z
                B[child]=U
        else:raise ValueError(kind)
    assert all(x<INF for x in E.values()) and all(x<INF for x in V.values())
    return k,E,V

def profiles(G):
    if not len(G):return 0,{},{}
    _,TD=nx.algorithms.approximation.treewidth_min_fill_in(G)
    return solve(nice_from_decomp(G,TD))

def brute(g):
    g=nx.convert_node_labels_to_integers(g);n=len(g);a=[sum(1<<u for u in g[v]) for v in g];full=(1<<n)-1
    best=n
    for d in range(1<<n):
        if d.bit_count()>=best:continue
        if all((a[v]&(full^d)).bit_count()!=1 if d>>v&1 else a[v]&d for v in g):best=d.bit_count()
    return best

def check(g,counts):
    k,E,V=profiles(g);assert k==brute(g),(g.edges(),k,brute(g))
    for u,v in g.edges():
        h=g.copy();h.remove_edge(u,v);assert E[frozenset((u,v))]==brute(h),(g.edges(),u,v,E,brute(h));counts['edges']+=1
    for u in g:
        h=g.copy();h.remove_node(u);assert V[u]==brute(h),(g.edges(),u,V,brute(h));counts['vertices']+=1
    counts['graphs']+=1

def run_checks():
    cnt=Counter();rng=random.Random(10102026)
    for g in nx.graph_atlas_g():
        if len(g)<=5:check(g,cnt)
    for _ in range(60):
        n=rng.randrange(6,11);g=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        for _ in range(rng.randrange(1,5)):
            h=g.copy();h.add_edge(*rng.choice(list(nx.non_edges(g))))
            if nx.algorithms.approximation.treewidth_min_fill_in(h)[0]<=3:g=h
        check(g,cnt)
    for n in (3,4,5):
        check(nx.complete_bipartite_graph(2,n),cnt)
        check(nx.circular_ladder_graph(n),cnt)
    print(dict(cnt))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true');args=p.parse_args()
    if args.check:run_checks()
