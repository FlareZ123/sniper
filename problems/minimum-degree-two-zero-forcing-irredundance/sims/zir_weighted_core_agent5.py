"""Finite diagnostics for the weighted-core proof of ZIR(G) >= |G|/3.
Requires networkx. Exhaustively enumerates eligible degree-constrained subgraphs
for small singly-leaf-supported graphs; uses exact zero-forcing closure.
Not used as a premise of the mathematical proof.
"""
from itertools import combinations, product
from math import comb, prod
import random
import networkx as nx

def independent(F,C):
    vs=sorted(C)
    for k in range(len(vs),-1,-1):
        for s in combinations(vs,k):
            if not any(F.has_edge(u,v) for u,v in combinations(s,2)):
                return set(s)

def profile(F,C,A):
    E=(set(C)&A)|{v for v in C if F.degree(v)>=3}
    w=len(C)+len(set(C)&A)
    if not E:
        I=independent(F,C)
        return w,len(C)//2,False,I,[],set()
    paths=[]
    for K in nx.connected_components(F.subgraph(set(C)-E)):
        ends=[(v,a) for v in K for a in F[v] if a in E]
        assert len(ends)==2
        (u,a),(v,b)=ends
        P=nx.shortest_path(F.subgraph(K),u,v)
        assert set(P)==K
        paths.append((a,b,P))
    if len(C)<=15:
        I=independent(F,C)
    else:
        I=set()
        for k in range(len(E)+1):
            for T in combinations(sorted(E),k):
                T=set(T);U=set(T)
                for u,v,P in paths:
                    P=P[int(u in T):len(P)-int(v in T)]
                    U.update(P[::2])
                if len(U)>len(I):I=U
    o=sum(len(P)%2 for _,_,P in paths);e=len(paths)-o
    r=sum((len(P)-1)//2 for _,_,P in paths)
    h=len(E-A);q=len(E);d=2*q-2*o-e
    L=r+max(o+e,q+e//2)
    assert w==2*q-h+o+2*e+2*r
    assert len(I)>=L
    assert 3*L-w==h+r+max(-d,(d-3*(d%2))//2)
    potential=h==r==0 and d==1
    assert potential or 3*L>=w
    return w,L,potential,I,paths,E

def choose_core(G):
    leaves={v for v in G if G.degree(v)==1}
    A={next(iter(G[v])) for v in leaves}
    assert len(A)==len(leaves) and not A&leaves
    H=G.subgraph(set(G)-leaves).copy()
    B=set(H)-A
    choices=[list(combinations(H[v],2)) for v in sorted(B)]
    best=None;bestF=None;bestprofiles=None;seen=set()
    for ch in product(*choices):
        es=frozenset(tuple(sorted((v,u))) for v,ns in zip(sorted(B),ch) for u in ns)
        if es in seen:continue
        seen.add(es)
        pre=(-len(es),sum(u in B and v in B for u,v in es))
        if best and pre<best[:2]:continue
        F=nx.Graph();F.add_nodes_from(H);F.add_edges_from(es)
        if any(not ((u in B and F.degree(u)==2) or (v in B and F.degree(v)==2)) for u,v in es):continue
        ps=[profile(F,C,A) for C in nx.connected_components(F)]
        obj=pre+(sum(p[1] for p in ps),-len(ps),-sum(p[0] for p in ps if p[2]),sum(len(p[3]) for p in ps))
        if best is None or obj>best:
            best=obj;bestF=F;bestprofiles=ps
    assert bestF is not None
    S=set();bad=0
    for w,L,pot,I,paths,E in bestprofiles:
        if 3*len(I)>=w:
            S|=I;continue
        bad+=1
        assert pot and len(I)==L
        J=nx.MultiGraph();J.add_nodes_from(E)
        for k,(u,v,P) in enumerate(paths):J.add_edge(u,v,key=k)
        eb=[]
        for u,v in nx.bridges(J):
            k=next(iter(J[u][v]))
            if len(paths[k][2])==2:eb.append((u,v,k))
        J.remove_edges_from(eb)
        omitted={k for u,v,k in eb}
        for C in nx.connected_components(J):
            ps=[P for k,(u,v,P) in enumerate(paths) if k not in omitted and u in C]
            assert all(len(P) in (1,2) for P in ps)
            double=next(P for P in ps if len(P)==2)
            for P in ps:
                S.update(P if P is double else P[:1])
            for P in ps:
                for v in P:
                    assert set(H[v])&A<=set(C)
                    assert set(H[v])&B==set(bestF[v])&B
    assert 3*len(S)>=len(G)
    return S,bad,len(seen)

def closure(G,S):
    S=set(S)
    while True:
        v=next((v for v in S if len(set(G[v])-S)==1),None)
        if v is None:return S
        S|=set(G[v])-S

def test(G):
    G=nx.convert_node_labels_to_integers(G)
    S,bad,c=choose_core(G)
    assert all(v not in closure(G,S-{v}) for v in S)
    return bad,c

def arithmetic():
    s=lambda d:max(-d,(d-3*(d%2))//2)
    for d in range(-100,101):
        assert s(d)>=0 or d==1
        assert s(d+1)>=s(d)-1
        if min(d,2-d)<=-2:assert s(d)+s(2-d)>=4
        if min(d,3-d)<=-1:assert s(d)+s(3-d)>=3
        for t in range(-100,101):
            z=[s(y)+s(3-y+t-2) for y in [d,3-d]]
            assert max(z)>=s(t)-1
    print('arithmetic PASS')

def main():
    arithmetic();n=bad=enum=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):continue
        L=[v for v in G if G.degree(v)==1]
        if not L or len({next(iter(G[v])) for v in L})!=len(L):continue
        a,b=test(G);n+=1;bad+=a;enum+=b
    print('atlas',n,'graphs',bad,'true deficient components',enum,'distinct subgraphs')
    R=random.Random(501);n=bad=enum=0
    for i in range(500):
        h=R.randrange(3,10);p=R.uniform(.25,.65)
        H=nx.gnp_random_graph(h,p,seed=R.randrange(2**32))
        if not nx.is_connected(H):continue
        A={v for v in H if H.degree(v)==1 or R.random()<.35}
        if not A:continue
        if prod(comb(H.degree(v),2) for v in H if v not in A)>5000:continue
        G=H.copy();G.add_edges_from((v,h+i) for i,v in enumerate(sorted(A)))
        a,b=test(G);n+=1;bad+=a;enum+=b
    print('random',n,'graphs',bad,'true deficient components',enum,'distinct subgraphs')
    for k in range(1,5):
        G=nx.Graph();A=[];j=0
        for i in range(k):
            a,b,u,v,w,l1,l2=range(j,j+7);j+=7
            G.add_edges_from([(a,u),(u,b),(a,v),(v,w),(w,b),(a,l1),(b,l2)])
            if A:G.add_edges_from([(A[-1],j),(j,j+1),(j+1,a)]);j+=2
            A.append(b)
        a,b=test(G)
        print('structured',k,len(G),'vertices',a,'true deficient components',b,'subgraphs')
if __name__=='__main__':main()
