import networkx as nx
from collections import Counter
from math import comb

def deletion(G):
    n=len(G);ids={v:i for i,v in enumerate(G)};m=G.number_of_edges();st=[0]*n
    for j,(u,v) in enumerate(G.edges()):
        st[ids[u]]|=1<<j;st[ids[v]]|=1<<j
    a=[0]*(m+1);unions=[0]*(1<<n)
    for mask in range(1<<n):
        if mask:
            bit=mask&-mask;unions[mask]=unions[mask^bit]|st[bit.bit_length()-1]
        a[m-unions[mask].bit_count()]+=(-1)**mask.bit_count()
    p=[sum(a[j]*comb(j,i) for j in range(i,m+1)) for i in range(m+1)]
    while p and not p[0]:p.pop(0)
    return tuple(reversed(p))

def candidates(n):
    if n==2:return [nx.path_graph(2)]
    if n==3:return [nx.path_graph(3),nx.disjoint_union(nx.path_graph(2),nx.path_graph(2))]
    result=[];cycles=[];d=n-1
    while True:
        L=d-2;base=[nx.path_graph(L+3)]
        if L>=3:
            G=nx.cycle_graph(L);G.add_edges_from([(0,L),(0,L+1)]);base.append(G)
            G=nx.cycle_graph(L);G.add_edge(0,L);base.append(nx.disjoint_union(G,nx.path_graph(2)))
        for G in base:
            result.append(nx.disjoint_union_all([G]+[nx.cycle_graph(c) for c in cycles]))
        if d%2 or d//2<3:break
        d//=2;cycles.append(d)
    return result

def check():
    hist=Counter();N=0
    for G in nx.graph_atlas_g():
        if not len(G) or min(dict(G.degree()).values())==0:continue
        n=G.number_of_edges()+1;actual=deletion(G)==deletion(nx.path_graph(n));pred=any(nx.is_isomorphic(G,H) for H in candidates(n));assert actual==pred,(G,n,actual,pred)
        N+=1
        if actual:hist[n]+=1
    print('atlas graphs without isolates:',N,'equivalent counts:',sorted(hist.items()))
    for n in range(2,101):
        cs=candidates(n);assert len(cs)==sum(1 for i,G in enumerate(cs) if not any(nx.is_isomorphic(G,H) for H in cs[:i]))
        if n<12: assert all(deletion(G)==deletion(nx.path_graph(n)) for G in cs)
    print('candidate nonisomorphism checks through n=100 and exact polynomial equality through n=11 passed')
if __name__=='__main__':check()
