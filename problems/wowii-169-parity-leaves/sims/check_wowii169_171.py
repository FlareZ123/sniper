import itertools
from fractions import Fraction
import networkx as nx

def max_leaves(G):
    n=len(G)
    if n==2: return 2
    for k in range(1,n):
        for U in itertools.combinations(G,k):
            S=set(U)
            if nx.is_connected(G.subgraph(S)) and all(v in S or any(w in S for w in G[v]) for v in G):
                return n-k
    raise AssertionError('no connected dominating set')

def parity(G):
    return [sum(d%2==0 for d in ds.values()) for _,ds in nx.all_pairs_shortest_path_length(G)]

atlas=sharp=0
for G in nx.graph_atlas_g():
    n=len(G)
    if n<2 or not nx.is_connected(G): continue
    es=parity(G); L=max_leaves(G)
    assert L>=max(2,1+max(abs(2*e-n) for e in es))>=1+max(es)-min(es)
    atlas+=1;sharp+=L==1+max(es)-min(es)
print('169 atlas:',atlas,'sharp original:',sharp)

def make(r,k,q,clique):
    G=nx.Graph();G.add_node(0)
    def arm(length):
        x=0
        for _ in range(length):
            y=len(G);G.add_edge(x,y);x=y
        return x
    u=arm(r);y=arm(r+1)
    for _ in range(q):arm(r)
    C=[]
    for _ in range(k):
        v=len(G);G.add_edge(u,v);C.append(v)
    if clique:G.add_edges_from(itertools.combinations(C,2))
    return G,u,y,C

def check(r,k,q,clique):
    G,u,y,C=make(r,k,q,clique)
    n=len(G); L=k+q+1
    assert n==2*r+2+q*r+k
    T=G.copy();T.remove_edges_from(itertools.combinations(C,2));assert nx.is_tree(T)
    leaves={v for v in T if T.degree(v)==1};assert len(leaves)==L
    assert set(nx.articulation_points(G))==set(G)-leaves
    D=dict(nx.all_pairs_shortest_path_length(G));ecc={v:max(ds.values()) for v,ds in D.items()}
    B={v for v,e in ecc.items() if e==max(ecc.values())};assert B==set(C)|{y}
    assert max(ecc.values())==2*r+2
    avg=Fraction(sum(D[v][w] for v,w in itertools.combinations(B,2)),len(B)*(len(B)-1)//2)
    want=Fraction((k-1)*(1 if clique else 2)+4*r+4,k+1)
    assert avg==want
    M=max(sum(d%2==0 for d in ds.values()) for ds in D.values())
    A=r+1+q*(r//2)+(k if r%2 else 0)
    Bsize=r+1+q*((r+1)//2)+(k if r%2==0 else 0)
    assert M==max(A,Bsize)
    return n,L,M,avg,(M-1)-L*avg

for p in [(14,33,23,False),(6,37,16,True),(6,37,17,True)]:
    ans=check(*p);assert ans[-1]>0
    print('171 witness:',p,ans)
count=0
for r in range(1,7):
    for k in range(2,7):
        for q in range(1,7):
            for clique in (False,True):
                check(r,k,q,clique);count+=1
print('171 parameter checks:',count)
