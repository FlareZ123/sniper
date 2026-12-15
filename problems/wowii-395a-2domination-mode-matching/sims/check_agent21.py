"""Exact regression for Agent21 bounds; deterministic marked-core search.
Not an exhaustive original-conjecture census beyond the Graph Atlas."""
import itertools, random, networkx as nx

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask

def model(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G); full=(1<<n)-1
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    deg=[a.bit_count() for a in N]
    good=[]
    for S in range(1<<n):
        bad=sum(1<<v for v in range(n) if not S>>v&1 and (N[v]&S).bit_count()<2)
        good.append(bad)
    return G,n,full,N,deg,good

def mu(G):
    return len(nx.max_weight_matching(G,maxcardinality=True))

def induced(G,S):
    return G.subgraph(i for i in G if S>>i&1)

def check_atlas():
    total=forced=repairs=0
    for Q in nx.graph_atlas_g():
        if len(Q)<3 or not nx.is_connected(Q): continue
        G,n,full,N,deg,good=model(Q)
        total+=1
        g2=min(S.bit_count() for S in range(1<<n) if good[S]==0)
        delta=min(deg)
        A=sum(1<<i for i in range(n) if deg[i]==delta)
        A2=sum(1<<i for i in range(n) if deg[i]==2)
        B=0
        for i in range(n):
            if A2>>i&1:B|=N[i]
        mB=mu(induced(G,B))
        H=induced(G,full^A)
        mH=mu(H)
        # Exact Tutte-Berge minimizers, and the repair bound for each.
        for U in subsets(full^A):
            C=list(nx.connected_components(induced(G,full^(A|U))))
            if U.bit_count()+sum(len(c)//2 for c in C)!=mH:continue
            add=0
            for c in C:
                k=sum(deg[i]==2 and N[i]&(A|U)==0 and N[i]&A2==0 for i in c)
                add+=(k+len(c)%2)//2
            assert g2<=A.bit_count()+mH+mB+add,(n,list(G.edges()),U)
            repairs+=1
        for S in range(1<<n):
            if any(not S>>v&1 and not (deg[v]>=3 or deg[v]==2 and N[v]&S) for v in range(n)):continue
            best=min((S|T).bit_count() for T in subsets(full^S) if not good[S|T])
            assert best<=S.bit_count()+mu(induced(G,full^S)),(n,list(G.edges()),S)
            forced+=1
    print("ATLAS",total,"forced-set cases",forced,"barrier repairs",repairs,flush=True)

def marked_core(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G); N=[sum(1<<j for j in G[i]) for i in range(n)]
    deg=[a.bit_count() for a in N]
    B=set().union(*(set(G[i]) for i in range(n) if deg[i]==2))
    m=mu(G); b=mu(G.subgraph(B)); k=m+b
    if k>=n:return None,False
    full=(1<<n)-1
    exempt=one_external=0
    for rem in itertools.combinations(range(n),n-k):
        S=full^sum(1<<i for i in rem)
        bad=-1; count=2
        for i in rem:
            c=(N[i]&S).bit_count()
            if c<2:
                if bad>=0:break
                bad=i; count=c
        else:
            if bad<0:return None,False
            exempt|=1<<bad
            if count:one_external|=1<<bad
            if one_external==full:return None,True
    if one_external!=full:
        roots=[i for i in range(n) if not one_external>>i&1]
        print("MARKED WITNESS",n,"matching",m,"neighbor matching",b,
              "root-exempt failures",[i for i in range(n) if not exempt>>i&1],
              "one-external failures",roots,"edges",list(G.edges()),flush=True)
        return (G,roots,exempt),True
    return None,True

def check_q():
    G=nx.complete_bipartite_graph(3,3)
    G.remove_edge(0,3);G.add_edges_from([(0,6),(6,3)])
    _,n,full,N,deg,good=model(G)
    assert min(S.bit_count() for S in range(1<<n) if not good[S])==4
    assert mu(G)==3 and mu(G.subgraph([0,3]))==0
    assert all(min(S.bit_count() for S in range(1<<n) if good[S]&~(1<<r)==0)==3 for r in G)
    print("K33 subdivision and all seven exempt roots verified",flush=True)

def search():
    rng=random.Random(921); total=raw=0
    for n in range(6,19,2):
        for j in range(200):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
            if not nx.is_connected(G):continue
            E=list(G.edges());rng.shuffle(E)
            for t in (1,2,3):
                H=G.copy();used=set(); count=0
                for a,b in E:
                    if a in used or b in used or any(G.has_edge(x,y) for x in (a,b) for y in used):continue
                    H.remove_edge(a,b);H.add_edge(a,n+count);H.add_edge(b,n+count)
                    used.update((a,b));count+=1
                    if count==t:break
                if count!=t:continue
                total+=1
                witness,gap=marked_core(H);raw+=gap
                if witness:return
        print("CUBIC",n,"tested",total,"raw gaps",raw,flush=True)
    print("No marked obstruction in this deterministic finite sample",total,raw,flush=True)

if __name__=="__main__":
    check_atlas(); check_q(); search()
