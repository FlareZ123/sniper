import networkx as nx
from collections import Counter
from itertools import combinations

def closure_table(G):
    n=len(G); allv=(1<<n)-1
    nb=[sum(1<<j for j in G[i]) for i in range(n)]
    def bits(s):
        while s:
            b=s&-s;s^=b;yield b.bit_length()-1
    def comp(W):
        while W:
            C=W&-W; Q=C
            while Q:
                N=0
                for i in bits(Q): N|=nb[i]
                Q=N&W&~C; C|=Q
            W^=C;yield C
    comps=[list(comp(W)) for W in range(1<<n)]
    table=[]
    for S in range(1<<n):
        B=S
        while True:
            A=B
            for C in comps[allv^B]:
                for i in bits(B):
                    X=nb[i]&C
                    if X and X&(X-1)==0:A|=X
            if A==B:break
            B=A
        table.append(B)
    return table

def matroid_check(G,T):
    n=len(G); full=(1<<n)-1
    for S,C in enumerate(T):
        if C!=S:continue
        remaining=full^C
        for x in range(n):
            if not (remaining>>x)&1:continue
            D=T[S|(1<<x)]^C
            for y in range(n):
                if (D>>y)&1 and not (T[S|(1<<y)]>>x)&1:return False
    return True

def twin_quotient(G):
    groups={}
    for v in G:
        groups.setdefault(frozenset(G[v])|{v},[]).append(v)
    groups=list(groups.values())
    Q=nx.Graph();Q.add_nodes_from(range(len(groups)))
    for i,j in combinations(Q,2):
        if G.has_edge(groups[i][0],groups[j][0]):Q.add_edge(i,j)
    return Q,[len(a) for a in groups]

def criteria(G):
    n=len(G)
    if n==1:return 0
    assert nx.is_connected(G)
    Q,m=twin_quotient(G)
    q=len(Q)
    if q==1:return 1
    J=nx.complement(Q);N={v:set(J[v]) for v in J}
    if max(map(len,N.values()))<=1:
        if any(m[v]>1 and not N[v] for v in J):return None
        return 2
    def triple_fort(T):
        T=set(T)
        return J.subgraph(T).number_of_edges()<=1 and all(len(N[v]&T)!=2 for v in J if v not in T)
    triples={frozenset(T) for T in combinations(Q,3) if triple_fort(T)}
    if not any(frozenset(T) not in triples for T in combinations(Q,3)):return None
    lines=set()
    for a,b in combinations(Q,2):
        L={a,b}|{c for c in Q if frozenset((a,b,c)) in triples}
        if any(frozenset(T) not in triples for T in combinations(L,3)):return None
        if len(L)>=3:lines.add(frozenset(L))
    if any(frozenset(T) not in triples for v in Q for T in combinations(N[v],3)):return None
    for T in combinations(Q,4):
        if all(d==2 for _,d in J.subgraph(T).degree()):return None
    if any(not any(N[v]==L for v in Q) for L in lines):return None
    for k in (2,3):
        for p in combinations(Q,k):
            P=set(p)
            if k==3 and frozenset(P) in triples:continue
            if not nx.is_connected(Q.subgraph(P)):continue
            E=set()
            for v in Q:
                if v in P:continue
                A=set(Q[v])&P
                if len(A)==1:E|=A
            assert E
            if E!=P and all(m[i]>=2 for i in E):return None
    return 3

if __name__=='__main__':
    count=Counter();false=[];blockchecks=0
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):continue
        n=len(G)
        T=closure_table(G); mat=matroid_check(G,T)
        z=min(S.bit_count() for S,C in enumerate(T) if C==(1<<n)-1)
        d=criteria(G)
        actual=n-z if mat and n-z<=3 else None
        if actual!=d:false.append((nx.to_graph6_bytes(G,header=False).decode().strip(),mat,z,d,actual))
        count[d]+=1
        blocks=[G.subgraph(B).copy() for B in nx.biconnected_components(G)]
        def blockmat(H):
            H=nx.convert_node_labels_to_integers(H);return matroid_check(H,closure_table(H))
        assert mat==all(blockmat(B) for B in blocks),(G,mat)
        blockchecks+=1
    print('atlas result',count,'blockchecks',blockchecks,'mismatches',len(false),false[:30])
    assert not false
