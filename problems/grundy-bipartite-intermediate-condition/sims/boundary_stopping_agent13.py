import networkx as nx
from functools import lru_cache

def data(G):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    N=[sum(1<<idx[w] for w in G[v]) for v in V]
    return N,[x|1<<i for i,x in enumerate(N)]

def optimum(C):
    @lru_cache(None)
    def f(U):
        return max((1+f(U|c) for c in C if c&~U),default=0)
    return f(0)

def subsets(S):
    J=S
    while True:
        yield J
        if J==0:break
        J=(J-1)&S

def independent(N):
    return [I for I in range(1<<len(N)) if all(not(I&N[i]) for i in range(len(N)) if I>>i&1)]

def union(N,S):
    U=0
    for i in range(len(N)):
        if S>>i&1:U|=N[i]
    return U

def closed_peel(C,S):
    while S:
        D=0
        for x in C:
            y=x&S
            if y and not(y&(y-1)):D|=y
        if not D:return False
        S^=D&-D
    return True

def boundary(N,C,A):
    B=((1<<len(N))-1)^A
    for W in subsets(B):
        if not W:continue
        K=union(N,W)&A
        for U in subsets(K):
            if U.bit_count()!=W.bit_count():continue
            X=K^U
            if union(N,U)&~(union(N,X)|W) and closed_peel(C,W|X):return False
    return True

def props(N,A):
    B=((1<<len(N))-1)^A;H=T=Ts=True
    for W in subsets(B):
        if not W:continue
        K=union(N,W)
        if W.bit_count()<A.bit_count() and K.bit_count()<W.bit_count()+1:H=False
        K&=A
        for U in subsets(K):
            if U.bit_count()!=W.bit_count():continue
            if union(N,U)&~union(N,K^U):
                Ts=False
                if W.bit_count()==1:T=False
    return H,T,Ts

if __name__=='__main__':
    cnt=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or not nx.is_bipartite(G):continue
        N,C=data(G);A0,B0=nx.bipartite.sets(G);idx={v:i for i,v in enumerate(G)}
        A=sum(1<<idx[v] for v in max([A0,B0],key=len))
        a=max(I.bit_count() for I in independent(N));g=optimum(C)
        assert (g==a)==(a==A.bit_count() and boundary(N,C,A))
        if a==A.bit_count():
            H,T,Ts=props(N,A)
            assert not Ts or boundary(N,C,A)
        cnt+=1
    print('atlas',cnt)
    G=nx.Graph();G.add_nodes_from(range(8));G.add_edges_from([(0,1),*[(0,i) for i in range(2,5)],*[(1,i) for i in range(5,8)]])
    N,C=data(G);A=sum(1<<i for i in range(2,8));a=max(I.bit_count() for I in independent(N))
    assert a==6 and optimum(C)==7
    assert [I for I in independent(N) if I.bit_count()==a]==[A]
    assert props(N,A)==(True,True,True)
    G=nx.Graph();G.add_nodes_from(range(7));G.add_edges_from([(0,3),(0,4),(0,6),(1,3),(1,4),(2,3),(2,4),(2,5)])
    N,C=data(G);A=120
    assert props(N,A)[:2]==(True,True) and not boundary(N,C,A) and optimum(C)==5
    G=nx.complete_bipartite_graph(4,4);G.remove_edges_from((i,i+4) for i in range(4))
    N,C=data(G);A=15
    assert props(N,A)==(True,True,False) and boundary(N,C,A) and optimum(C)==4
    print('all strictness and literal witnesses checked')
