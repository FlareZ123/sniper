import itertools as it
from math import comb
import networkx as nx
from chordal_full_cover_agent16 import B, brute, masks, score, split_graph, split_formula

def peo_last(g,K):
    h=g.copy(); out=[];K=set(K)
    while set(h)-K:
        v=next(v for v in set(h)-K if all(h.has_edge(x,y) for x,y in it.combinations(h[v],2)))
        out.append(v);h.remove_node(v)
    return out

def certificate(g):
    h=g.copy();pref=[];T=0;cliques=[];N=masks(g)
    while len(h):
        v=next(v for v in h if all(h.has_edge(x,y) for x,y in it.combinations(h[v],2)))
        K=set(h[v])|{v};order=peo_last(h,K);I=[]
        for x in order:
            if all(y not in h[x] for y in I):I.append(x)
        H=h.subgraph(set(h)-K)
        a_H=max((len(c) for c in nx.find_cliques(nx.complement(H))),default=0)
        assert len(I)==a_H
        pats={w:set(h[w])&set(I) for w in K}
        for w in K:
            D=pref+[w]+[x for x in I if x not in pats[w]]
            s=sum(1<<x for x in D)
            b=score(N,s);assert b>=len(pref)+len(I)+sum(A<=pats[w] for A in pats.values())
            T=max(T,b)
        cliques.append(len(K));pref.append(v);h.remove_nodes_from(K)
    a=len(pref)
    assert a==max(map(len,nx.find_cliques(nx.complement(g))))
    assert len(g)<=a+(T-a)*sum(B(j) for j in range(a))
    for i,k in enumerate(cliques):assert k<=1+(T-a)*B(a-i-1)
    return T,a

def pad(m):
    rows=[sum(1<<x for x in s) for s in it.combinations(range(m),(m+1)//2)]*2
    return split_graph(m,len(rows),rows)

def port(h0,h1,L):
    p=3 if len(h0)==9 else 0
    g=nx.disjoint_union(h0,h1);v=len(h0);a=len(g);g.add_edges_from([(a,p),(a,v)])
    for j in range(L):g.add_edges_from([(a,a+1+2*j),(a+1+2*j,a+2+2*j)])
    assert nx.is_chordal(g)
    return g

def main():
    count=0
    for g in nx.graph_atlas_g():
        if len(g) and nx.is_chordal(g):
            T,a=certificate(g);u=brute(g)
            assert T<=u and len(g)<=a+(u-a)*sum(B(j) for j in range(a))
            if g.number_of_edges():assert T>=a+1
            count+=1
    for a in range(1,201):
        s=sum(B(j) for j in range(a));c=sum(comb(2*r,r)//(r+1) for r in range(1,(a-1)//2+1))
        assert s==B(a)+c and a*s<=(a+4)*B(a)
    h0=pad(3);assert brute(h0)==5
    ports=0
    for h in [nx.empty_graph(1),nx.path_graph(2),nx.path_graph(3),nx.complete_graph(3)]:
        g=port(nx.complete_graph(2),h,h.degree(0)+2)
        assert brute(g)==2+brute(h)+2*(h.degree(0)+2)+1
        ports+=1
    g=port(h0,nx.empty_graph(1),2);assert brute(g)==5+1+5;ports+=1
    rows=[3,5,6];H=split_graph(3,3,rows);assert brute(H)==4
    G=nx.disjoint_union(H,H);G.add_edges_from([(12,x) for x in range(6)]+[(13,x) for x in range(6,12)]+[(12,13)])
    N=masks(G);u=brute(G);iv=max(score(N,s) for s in range(1,1<<len(G)) if all((N[i]&s).bit_count()==1 for i in range(len(G)) if s>>i&1))
    assert nx.is_chordal(G) and (u,iv)==(12,11)
    print('constructive alpha-sensitive atlas certificates',count,'Catalan arithmetic',200,'transparent ports',ports,'cone gap',(u,iv))
if __name__=='__main__':main()
