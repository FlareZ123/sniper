#!/usr/bin/env python3
"""Independent finite corroboration of cyclomatic DD2 excess; Python + NetworkX."""
from itertools import combinations
import networkx as nx

def dom_stats(g):
    g=nx.convert_node_labels_to_integers(g)
    n=len(g); adj=[0]*n
    for u,v in g.edges:
        adj[u]|=1<<v;adj[v]|=1<<u
    closed=[a|(1<<i) for i,a in enumerate(adj)]
    full=(1<<n)-1; gamma=cer=dd=None
    for k in range(n+1):
        for chosen in combinations(range(n),k):
            mask=sum(1<<i for i in chosen); cov=0
            for i in chosen: cov|=closed[i]
            if cov!=full: continue
            if gamma is None: gamma=k
            out=[(adj[i]&~mask).bit_count() for i in chosen]
            if cer is None and all(x!=1 for x in out): cer=k
            if dd is None and all(x>=2 for x in out): dd=k
            if cer is not None and dd is not None: return gamma,cer,dd
    return gamma,cer,dd

def dd2_condition(g):
    L={v for v in g if g.degree(v)==1}
    S={next(iter(g[v])) for v in L}
    return all(any(u not in L|S for u in g[s])
               for s in S if len(set(g[s])&L)==1)

def unicyclic_graphs(n):
    rooted=[[] for _ in range(n+1)]; rooted[1]=[()]
    def multiset_sum(options,target,min_i=0):
        if target==0: yield ()
        else:
            for i in range(min_i,len(options)):
                size,typ=options[i]
                if size>target: break
                for rest in multiset_sum(options,target-size,i):
                    yield (typ,)+rest
    for j in range(2,n+1):
        opts=[(size,t) for size in range(1,j) for t in rooted[size]]
        rooted[j]=list(multiset_sum(opts,j-1))
    def seqs(left,k):
        if k==0:
            if left==0: yield ()
            return
        for size in range(1,left-k+2):
            for rt in rooted[size]:
                for tail in seqs(left-size,k-1): yield (rt,)+tail
    for k in range(3,n+1):
        for s in seqs(n,k):
            rev=s[::-1]
            if s!=min([s[i:]+s[:i] for i in range(k)]
                      +[rev[i:]+rev[:i] for i in range(k)]): continue
            g=nx.cycle_graph(k)
            def add(parent,rt):
                for child in rt:
                    v=len(g);g.add_edge(parent,v);add(v,child)
            for i,rt in enumerate(s): add(i,rt)
            assert len(g)==n and g.number_of_edges()==n
            yield g

def extremal_fan(d,c):
    assert d>=1 and 0<=2*c<=d+1
    g=nx.Graph();g.add_node(0)
    def addpath(base,m):
        for _ in range(m):
            v=len(g);g.add_edge(base,v);base=v
        return base
    for _ in range(d): addpath(0,2)
    for count in [1]*(d+1-2*c)+[2]*c:
        y=len(g);g.add_edge(0,y);z=addpath(y,1)
        if count==2:
            yy=len(g);g.add_edge(0,yy);g.add_edge(yy,z)
        addpath(z,2)
    return g

def verify(g):
    n=len(g); c=g.number_of_edges()-n+1
    a,b,dd=dom_stats(g)
    assert dd is not None
    d=b-a
    if d:
        assert n>=6*d+5-3*c and a>=2*d+2-c,(n,c,d,a)
        if n==6*d+5-3*c:
            assert 2*c<=d+1 and nx.is_isomorphic(g,extremal_fan(d,c))
    return d

def main():
    atlas_n=atlas_dd=0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_connected(g): continue
        atlas_n+=1
        if not dd2_condition(g): continue
        atlas_dd+=1;verify(g)
    assert (atlas_n,atlas_dd)==(994,974)
    print("atlas",atlas_n,atlas_dd)
    expected=[(1,1),(2,2),(5,5),(13,11),(33,27),(89,69),
              (240,178),(657,460),(1806,1208)]
    for n,(want_num,want_dd) in enumerate(expected,3):
        num=ddcnt=maxgap=eq=0
        for g in unicyclic_graphs(n):
            num+=1
            if not dd2_condition(g): continue
            ddcnt+=1;d=verify(g);maxgap=max(d,maxgap)
            if d and n==6*d+2: eq+=1
        assert (num,ddcnt)==(want_num,want_dd)
        assert maxgap==(n-2)//6
        assert eq==(n==8)
        print("unicyclic",n,num,ddcnt,maxgap,eq)
    for d in range(1,4):
        for c in range((d+1)//2+1):
            g=extremal_fan(d,c)
            if len(g)>17: continue
            a,b,dd=dom_stats(g)
            assert dd is not None and a==2*d+2-c and b-a==d
            assert len(g)==6*d+5-3*c
            print("extremizer",d,c,len(g),a,b)
    print("PASS")

if __name__=="__main__":
    main()
