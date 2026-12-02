import random
from collections import deque
import networkx as nx

def exact(g):
    n=len(g); adj=[sum(1<<j for j in g[i]) for i in range(n)]; full=(1<<n)-1
    unions=[0]*(1<<n); best=-1;cor=core=H=0;crit=-n-1;critnum=-1;t=n
    for s in range(1<<n):
        if s:
            b=s&-s; unions[s]=unions[s^b]|adj[b.bit_length()-1]
        u=unions[s]; k=s.bit_count()
        if u==full: t=min(t,k)
        if s&u: continue
        if k>best: best=k;cor=core=s
        elif k==best: cor|=s;core&=s
        d=k-u.bit_count()
        if d>crit or (d==crit and k>critnum): crit=d;critnum=k;H=s
        elif d==crit and k==critnum: H|=s
    as_set=lambda b:{i for i in range(n) if b>>i&1}
    return t,best,as_set(cor),as_set(core),as_set(H)

def alpha(g):
    if not len(g): return 0
    return exact(nx.convert_node_labels_to_integers(g))[1]

def matching(g):
    return nx.max_weight_matching(g,maxcardinality=True)

def forest_tds(g,A,B,match):
    mate={b:a for a,b in match}; roots=A-set(mate.values())
    seen=set(roots); queue=deque(roots); parent={}; F=nx.Graph(); F.add_nodes_from(A)
    while queue:
        a=queue.popleft()
        for b in sorted(set(g[a])&B):
            c=mate[b]
            if c in seen: continue
            seen.add(c);queue.append(c);parent[b]=a;F.add_edge(a,c,b=b)
    assert seen==A and set(parent)==B and nx.is_forest(F)
    I=set(nx.isolates(F)); Fn=F.subgraph(A-I).copy()
    fm=matching(Fn); colors=nx.bipartite.color(Fn); left={a for a in Fn if colors[a]==0}
    mm={x:y for a,b in fm for x,y in [(a,b),(b,a)]}
    X=nx.algorithms.bipartite.to_vertex_cover(Fn,mm,top_nodes=left) if len(Fn) else set()
    assert len(X)==len(fm)
    E={frozenset((a,b)) for a,b in fm}
    for a in Fn:
        if a not in mm: E.add(frozenset((a,next(iter(Fn[a])))))
    Y={F.edges[tuple(e)]['b'] for e in E}
    Y.update(next(iter(set(g[a])&B)) for a in I)
    assert len(X|Y)<=len(A)
    assert all(set(g[v])&(X|Y) for v in A|B)
    return X|Y

def alternating(g,cor,core):
    M=matching(g); S=set(next(I for I in nx.find_cliques(nx.complement(g)) if len(I)==len(g)-len(M)))
    B=set(g)-S; mates={a:b for x,y in M for a,b in [(x,y),(y,x)]}; assert B<=set(mates)
    A0=S-set(mates); reached=set(A0); R=set(); q=deque(A0)
    while q:
        a=q.popleft()
        for b in set(g[a])&B:
            if b in R:continue
            R.add(b); c=mates[b]
            if c not in reached: reached.add(c);q.append(c)
    assert reached==core and R==set(g)-cor
    W=cor-core
    assert all(set(g[v])&W for v in W)
    D=forest_tds(g,core,R,{(mates[b],b) for b in R}) if core else set()
    assert len(D|W)<=len(cor) and all(set(g[v])&(D|W) for v in g)

def test(g):
    g=nx.convert_node_labels_to_integers(g); t,a,H,C,crit=exact(g)
    P={v for v in g if g.degree(v)==1}; S={next(iter(g[v])) for v in P}; N=lambda A:set().union(*(set(g[v]) for v in A))
    k=max(map(len,nx.connected_components(g.subgraph(S))),default=0)
    assert P<=crit and len(crit)>=k
    ke=a+len(matching(g))==len(g)
    if ke:
        assert crit==H
        A2={v for v in g if g.degree(v)==2}
        assert len(H)>=k+alpha(g.subgraph(set(g)-N(S)))
        assert len(H)>=k+alpha(g.subgraph(A2))
    bip=nx.is_bipartite(g)
    if bip:
        assert ke
        assert t<=len(H)
        T=g.subgraph(N(S)); assert len(H)>=1+max(dict(T.degree()).values(),default=0)
        Q=g.subgraph(set(g)-S); assert len(H)>=len(matching(Q))+nx.number_connected_components(Q)
        alternating(g,H,C)
    return int(ke),int(bip)

def verify():
    counts=[0,0,0]
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_connected(g):
            ke,bip=test(g);counts[0]+=1;counts[1]+=ke;counts[2]+=bip
    print('atlas total, KE, bipartite',counts,flush=True)
    rng=random.Random(412); counts=[0,0,0]
    for i in range(1200):
        n=rng.randrange(3,14); a=rng.randrange(1,n);p=rng.uniform(.15,.95)
        if i%2: g=nx.bipartite.random_graph(a,n-a,p,seed=rng.randrange(2**32))
        else:g=nx.gnp_random_graph(n,p,seed=rng.randrange(2**32))
        if nx.is_connected(g):
            ke,bip=test(g);counts[0]+=1;counts[1]+=ke;counts[2]+=bip
    print('random total, KE, bipartite',counts,flush=True)
    for n in range(2,31):
        F=nx.random_labeled_tree(n,seed=rng.randrange(2**32))
        G=nx.Graph();G.add_nodes_from(F)
        for i,(a,b) in enumerate(F.edges(),n):G.add_edges_from([(a,i),(i,b)])
        A=set(F);B=set(G)-A;M=matching(G);mate={x:y for a,b in M for x,y in [(a,b),(b,a)]}
        D=forest_tds(G,A,B,{(mate[b],b) for b in B});assert len(D)==n
    print('29 subdivision sharpness constructions PASS')
if __name__=='__main__':verify()
