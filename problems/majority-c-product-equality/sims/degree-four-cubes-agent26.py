#!/usr/bin/env python3
"""Exact regression checks for degree-four hypercube factors; NetworkX 3.x.
All partition scores are integer; all connected induced blocks are considered.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx

def masks(G):
    H=nx.convert_node_labels_to_integers(G)
    return [sum(1<<j for j in H[i]) for i in range(len(H))]

def bits(s):
    while s:
        a=s&-s; yield a.bit_length()-1; s-=a

def connected(A,s):
    todo=s&-s; seen=todo
    while todo:
        p=todo&-todo; todo-=p
        z=A[p.bit_length()-1]&s&~seen
        todo|=z; seen|=z
    return seen==s

def partition_scores(G,ks):
    A=masks(G); n=len(A); full=(1<<n)-1
    degree=[a.bit_count() for a in A]; opts=[[] for _ in A]
    # k=0 is M(G); for k>0 use the layer reduction, not our packing formulas.
    for s in range(1,full+1):
        if not connected(A,s): continue
        d=[(v,(A[v]&s).bit_count()) for v in bits(s)]
        vals=[]
        for k in ks:
            r=max(0,max((degree[v]+k+1)//2-i for v,i in d))
            vals.append(1<<(k-r) if r<=k else -1)
        opts[(s&-s).bit_length()-1].append((s,tuple(vals)))
    @lru_cache(None)
    def dp(s):
        if not s: return (0,)*len(ks)
        best=[-1]*len(ks)
        for b,w in opts[(s&-s).bit_length()-1]:
            if b&s!=b: continue
            other=dp(s^b)
            for i,v in enumerate(w):
                if v>=0 and other[i]>=0: best[i]=max(best[i],v+other[i])
        return tuple(best)
    return dp(full)

def alpha(G):
    A=masks(G)
    @lru_cache(None)
    def f(s):
        if not s:return 0
        v=(s&-s).bit_length()-1
        return max(f(s^(1<<v)),1+f(s&~((1<<v)|A[v])))
    return f((1<<len(A))-1)

def bicliques(G):
    A=masks(G); n=len(A); out=set()
    for a,b,c in combinations(range(n),3):
        left=(1<<a)|(1<<b)|(1<<c)
        for x,y,z in combinations(bits(A[a]&A[b]&A[c]&~left),3):
            out.add(left|(1<<x)|(1<<y)|(1<<z))
    return sorted(out)

def packing_independent(weights):
    # Independent exhaustive set packing rather than overlap-cluster rule.
    @lru_cache(None)
    def f(i,used):
        if i==len(weights):return 0
        b,w=weights[i]; v=f(i+1,used)
        if not b&used:v=max(v,w+f(i+1,used|b))
        return v
    return f(0,0)

def packing_clusters(weights):
    seen=set(); result=0
    for i,(b,w) in enumerate(weights):
        if i in seen:continue
        seen.add(i); group=[i]
        for j,(c,x) in enumerate(weights):
            if i!=j and b&c:
                assert (b&c).bit_count()>=4 and j not in seen
                seen.add(j); group.append(j)
        assert all(weights[j][0]&weights[h][0] for j,h in combinations(group,2))
        result+=max(weights[j][1] for j in group)
    return result

def stable_predictions(G):
    A=masks(G); ds=[x.bit_count() for x in A]; Bs=bicliques(G); out=[]
    for odd in (False,True):
        q=[d//2 if odd else (d+1)//2 for d in ds]
        baseline=sum(1<<(2-x) for x in q); weights=[]
        for B in Bs:
            gain=8-sum(1<<(2-q[v]) for v in bits(B))
            if gain>0:weights.append((B,gain))
        bonus=packing_clusters(weights)
        assert bonus==packing_independent(weights)
        whole=16 if (min(ds)>=3 if odd else min(ds)==4) else 0
        out.append(max(whole,baseline+bonus))
    return tuple(out)

def allowed_exact_cover(G,odd):
    A=masks(G); ds=[x.bit_count() for x in A]; n=len(A)
    blocks=[[] for _ in A]
    for i,j in combinations(range(n),2):
        eligible=(ds[i]==ds[j]==2) if odd else (ds[i]<=2 and ds[j]<=2)
        if A[i]>>j&1 and eligible:blocks[i].append((1<<i)|(1<<j))
    for vs in combinations(range(n),4):
        if not all(ds[v]==4 if odd else ds[v]>=3 for v in vs):continue
        s=sum(1<<v for v in vs)
        if all((A[v]&s).bit_count()==2 for v in vs):blocks[vs[0]].append(s)
    @lru_cache(None)
    def f(s):
        if not s:return True
        return any(b&s==b and f(s^b) for b in blocks[(s&-s).bit_length()-1])
    return f((1<<n)-1)

def stable_equality_prediction(G,odd):
    ds=list(dict(G.degree()).values()); n=len(ds)
    if n==1:return True
    if odd and any(d not in (2,4) for d in ds):return False
    if bicliques(G):return False
    q=[d//2 if odd else (d+1)//2 for d in ds]
    B=sum(1<<(2-x) for x in q)
    whole=16 if (min(ds)>=3 if odd else min(ds)==4) else 0
    return B>=whole and allowed_exact_cover(G,odd)

def star_cycle_cover_count(F):
    edges=list(F.edges()); idx={frozenset(e):i for i,e in enumerate(edges)}
    m=len(edges); blocks=[[] for _ in edges]
    def add(S):
        s=sum(1<<idx[frozenset(e)] for e in S)
        blocks[(s&-s).bit_length()-1].append(s)
    for v in F:add([(v,u) for u in F[v]])
    for k in (4,5):
        for E in combinations(edges,k):
            H=nx.Graph(E)
            if len(H)==k and all(d==2 for _,d in H.degree()) and nx.is_connected(H):add(E)
    @lru_cache(None)
    def f(s):
        if not s:return 0
        best=-100
        for b in blocks[(s&-s).bit_length()-1]:
            if b&s==b:best=max(best,1+f(s^b))
        return best
    return f((1<<m)-1)

def line_tests():
    unique=[]
    for n in (6,8,10):
        for seed in range(200):
            G=nx.random_regular_graph(3,n,seed=seed)
            if not nx.is_connected(G) or any(nx.triangles(G).values()):continue
            if not any(len(H)==n and nx.is_isomorphic(H,G) for H in unique):unique.append(G)
    for G in [nx.petersen_graph(),nx.cubical_graph(),nx.complete_bipartite_graph(3,3)]:
        if not any(len(H)==len(G) and nx.is_isomorphic(H,G) for H in unique):unique.append(G)
    for F in unique:
        n=len(F);m=F.number_of_edges(); a=alpha(F); G=nx.line_graph(F)
        M,p2,p3,p4,p5=partition_scores(G,(0,2,3,4,5))
        pi=m-n+a; stable=max(16,m+a)
        assert (p2,p3,p4,p5)==(pi,max(8,pi),stable,stable),(n,a,M,p2,p3,p4,p5,pi,stable)
        cov=star_cycle_cover_count(F)
        assert (p2==2*M)==(2*cov==pi)
        assert (p3==2*M)==(2*cov==pi and pi>=8)
        assert (p4==4*M)==(nx.is_bipartite(F) and n>=8)
        assert (p5==4*M)==(nx.is_bipartite(F) and n>=8)
        print('line',n,a,M,p2,p3,p4,flush=True)
    print('LINE PASS',len(unique),'graphs',flush=True)

def trianglefree_tests():
    count=0; rng=random.Random(261201)
    tests=[G for G in nx.graph_atlas_g() if len(G)>0 and nx.is_connected(G) and max(dict(G.degree()).values())<=4 and not any(nx.triangles(G).values())]
    for n in (8,9,10,11):
        for _ in range(20):
            G=nx.random_labeled_tree(n,seed=rng.randrange(1<<31))
            if max(dict(G.degree()).values())>4:continue
            es=list(combinations(range(n),2));rng.shuffle(es)
            for u,v in es:
                if G.has_edge(u,v) or G.degree(u)>=4 or G.degree(v)>=4 or set(G[u])&set(G[v]):continue
                if rng.randrange(3):G.add_edge(u,v)
            tests.append(G)
    tests.extend([nx.complete_bipartite_graph(3,3),nx.complete_bipartite_graph(3,4),nx.complete_bipartite_graph(4,4)])
    for G in tests:
        if len(G)==1:continue
        M,p4,p5=partition_scores(G,(0,4,5))
        pred=stable_predictions(G)
        assert (p4,p5)==pred,(list(G.edges()),M,p4,p5,pred)
        for odd,p in ((False,p4),(True,p5)):
            assert (p==4*M)==stable_equality_prediction(G,odd),(list(G.edges()),odd,M,p)
        count+=1
    print('TRIANGLEFREE PASS',count,'graphs',flush=True)

def gadget_test():
    G=nx.cubical_graph();u,v=next(iter(G.edges()))
    G.remove_edge(u,v);z=8;G.add_edges_from([(u,z),(z,v)])
    assert alpha(G)==alpha(G.subgraph(range(8)))==4
    assert 1+alpha(G.subgraph(set(range(8))-{u,v}))==4
    for F in [nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.cubical_graph()]:
        H=nx.Graph();H.add_nodes_from(F); nextv=len(F)
        for u,v in F.edges():
            a,b=nextv,nextv+1;nextv+=2;H.add_edges_from([(u,a),(a,b),(b,v)])
        assert alpha(H)==alpha(F)+F.number_of_edges()
        for v in range(len(F),nextv):
            J=nx.relabel_nodes(G,{u:u+len(H) for u in G})
            port=len(H)+8;H.add_edges_from(J.edges());H.add_edge(v,port)
        assert nx.is_connected(H) and set(dict(H.degree()).values())=={3}
        assert not any(nx.triangles(H).values())
        assert nx.check_planarity(H)[0]==nx.check_planarity(F)[0]
    print('GADGET PASS',flush=True)

if __name__=='__main__':
    import sys
    choices=sys.argv[1:] or ['gadget','trianglefree','line']
    for x in choices:{'gadget':gadget_test,'trianglefree':trianglefree_tests,'line':line_tests}[x]()
