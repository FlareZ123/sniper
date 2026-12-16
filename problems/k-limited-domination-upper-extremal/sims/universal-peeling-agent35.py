import networkx as nx
import random

def construct(F,s):
    n=len(F); N={x:set(F[x]) for x in F}
    v=max(F,key=lambda x:len(N[x])); B=N[v]
    low=[a for a in F if len(N[a])<s]
    assert 1<=min(map(len,N.values()))<s<=len(B)<n-1
    A=[a for a in low if a not in B and a!=v]
    if A:
        a=A[0]; T=N[a]; outside=T-B
        if outside:
            w0=next(iter(outside)); X={next(iter(B-N[w])) for w in T}
        else:
            w0=next(iter(T)); X=(T-{w0})|{next(iter(B-N[w0]-{w0}))}
        X|=set(list(B-X-{w0})[:s-1-len(X)])
        D=X|{a}
    else:
        a=low[0]; u=next(x for x in F if x!=v and x not in B)
        T=N[a]&N[u]
        assert len(N[u])>=s
        X={next(iter(B-N[w])) for w in T}
        X|=set(list(B-X-{a})[:s-2-len(X)])
        D=X|{a,u}
    assert len(D)==s and all(N[x]-D for x in D)
    assert not set.intersection(*(N[x] for x in D))
    return D

def witness_count(G,l):
    G=nx.convert_node_labels_to_integers(G)
    a=[sum(1<<v for v in G[u]) for u in range(len(G))]
    n=len(a); full=(1<<n)-1
    for W in range(1<<n):
        if W.bit_count()<=l:continue
        if all((a[i]&(full^W)) if W>>i&1 else (a[i]&W).bit_count()<=l for i in range(n)):
            return True
    return False

def classify(G,l):
    if not len(G) or l<=0:return True
    G=G.copy()
    while len(G):
        I=[v for v in G if G.degree(v)==0]
        if I:G.remove_nodes_from(I);continue
        U=[v for v in G if G.degree(v)==len(G)-1]
        if U:
            if len(U)>=l:return True
            l-=len(U);G.remove_nodes_from(U);continue
        break
    if not len(G):return True
    d=min(dict(G.degree()).values()); D=max(dict(G.degree()).values())
    if d<=l<D:return False
    return not witness_count(G,l)

if __name__=='__main__':
    checks=0
    for F in nx.graph_atlas_g():
        n=len(F)
        if n<3:continue
        d=min(dict(F.degree()).values()); D=max(dict(F.degree()).values())
        if not 1<=d<D<n-1:continue
        for s in range(d+1,D+1):construct(F,s);checks+=1
    print('atlas checks',checks)
    rng=random.Random(70321); checks=0
    for _ in range(20000):
        n=rng.randint(4,100)
        F=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32))
        d=min(dict(F.degree()).values()); D=max(dict(F.degree()).values())
        if not 1<=d<D<n-1:continue
        s=rng.randint(d+1,D);construct(F,s);checks+=1
    print('random checks',checks)
    cnt=0
    for G in nx.graph_atlas_g():
        for l in range(len(G)+1):
            assert classify(G,l)==(not witness_count(G,l)), (G.edges(),l)
            cnt+=1
    print('peeling identity atlas',cnt)
