#!/usr/bin/env python3
"""Independent exact subset DP and gap-four inclusion-exclusion checks."""
import itertools as it
import collections
from math import comb
import networkx as nx

def masks(H):
    n=len(H); H=nx.convert_node_labels_to_integers(H)
    return [sum(1<<j for j in H[i]) for i in range(n)]
def bits(x):
    while x:
        t=x&-x;yield t.bit_length()-1;x^=t
def calc(G):
    n=len(G); A=masks(G); allmask=(1<<n)-1
    peel=[True]+[False]*allmask
    for w in range(1,1<<n):
        for v in bits(allmask^w):
            x=A[v]&w
            if x and x&(x-1)==0 and peel[w^x]:
                peel[w]=True;break
    t=min(w.bit_count() for w in range(1,1<<n) if not peel[w])
    r=max(w.bit_count() for w in range(1<<n) if peel[w])
    return t,r,peel
def classify(G):
    n=len(G)
    if n==1:return None
    if not nx.is_connected(G):
        cc=[G.subgraph(c) for c in nx.connected_components(G)]
        c=[len(C) for C in cc if len(C)>1]; s=len(cc)-len(c)
        if any(C.number_of_edges()!=comb(len(C),2) for C in cc):return None
        if len(c)==1 and s:return 1
        if len(c)==2 and not s:return 2
        return None
    A=masks(nx.complement(G)); allmask=(1<<n)-1
    twins=any((A[u]^A[v])&~((1<<u)|(1<<v))==0 for u,v in it.combinations(range(n),2))
    if twins:
        if any(A[u] for u in range(n)) and all((A[u]^A[v])&~((1<<u)|(1<<v))==0 for N in A for u,v in it.combinations(bits(N),2)):
            return 2
        return None
    c=max((A[u]&A[v]).bit_count() for u,v in it.combinations(range(n),2))
    if c<=1:return 3
    if c==2 and all(any((A[v]&w).bit_count()==2 for v in bits(allmask^w)) for S in it.combinations(range(n),3) for w in [sum(1<<i for i in S)]):return 4
    return None
def count_four(H, fullcheck=True):
    A=masks(H); n=len(A); V=(1<<n)-1; d=list(map(int.bit_count,A))
    S1=sum(comb(k,3)*(n-1-k) for k in d)
    S2=sum((d[u]-2-((A[u]>>v)&1))*(d[v]-2-((A[v]>>u)&1)) for u,v in it.combinations(range(n),2) if (A[u]&A[v]).bit_count()==2)
    S3=0
    for u,v,w in it.combinations(range(n),3):
        W=(1<<u)|(1<<v)|(1<<w)
        a,b,c=A[u]&A[v],A[u]&A[w],A[v]&A[w]
        if a.bit_count()==b.bit_count()==c.bit_count()==2 and (a&b).bit_count()==1 and not ((a|b|c)&W):S3+=1
    S4=0
    for Q in it.combinations(range(n),4):
        W=sum(1<<u for u in Q)
        X=[A[u]&A[v] for u,v in it.combinations(Q,2)]
        if not all(x.bit_count()==2 for x in X):continue
        T=0
        for x in X:T|=x
        if not T&W and T.bit_count()==4 and all((A[u]&T).bit_count()==3 for u in Q):S4+=1
    P=S1-S2+S3-S4
    if fullcheck:
        tally=collections.Counter(); good=set()
        for Q in it.combinations(range(n),4):
            w=sum(1<<u for u in Q)
            count=sum((A[v]&w).bit_count()==3 for v in bits(V^w))
            assert count<=4
            tally[count]+=1
            if count:good.add(w)
        assert P==sum(tally[j] for j in range(1,5)),(S1,S2,S3,S4,tally)
        assert [S1,S2,S3,S4]==[sum(comb(j,k)*v for j,v in tally.items() if j>=k) for k in range(1,5)]
        minimal5=0
        for Q in it.combinations(range(n),5):
            w=sum(1<<u for u in Q)
            if all(w^(1<<u) in good for u in Q):minimal5+=1
        return P,(S1,S2,S3,S4),minimal5
    return P,(S1,S2,S3,S4)
def main():
    cnt=collections.Counter(); small=collections.Counter()
    for G in nx.graph_atlas_g():
        if not len(G):continue
        t,r,peel=calc(G); q=classify(G);assert q==(t if t==r else None),(nx.to_graph6_bytes(G),q,t,r)
        cnt[(len(G),q)]+=1
        if q==4:
            P,S,m=count_four(nx.complement(G));assert P==sum(peel[w] for w in range(len(peel)) if w.bit_count()==4)
            actual=sum(not peel[w] and all(peel[w^(1<<v)] for v in bits(w)) for w in range(len(peel)) if w.bit_count()==5)
            assert actual==m;small[(len(G),m>0)]+=1
    print('atlas',sum(cnt.values()),'connected and disconnected all verified; gap4 counts',small)
    import pathlib,json
    p=pathlib.Path(__file__).with_name('gap4-certificates-agent36.json')
    certs={int(n):g for n,g in json.loads(p.read_text()).items()}
    for n,g6 in certs.items():
        H=nx.from_graph6_bytes(g6.encode());assert len(H)==n
        G=nx.complement(H);assert classify(G)==4
        P,S,m=count_four(H)
        print(n,P,S,'minimal_5_forts',m)
if __name__=='__main__':main()
