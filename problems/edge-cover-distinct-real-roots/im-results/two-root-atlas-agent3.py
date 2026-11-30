import networkx as nx
import sympy as sp
from collections import Counter
Y=sp.Symbol('y')

def shifted(G):
    n=len(G);ids={v:i for i,v in enumerate(G)};m=G.number_of_edges();st=[0]*n
    for j,(u,v) in enumerate(G.edges()):
        st[ids[u]]|=1<<j;st[ids[v]]|=1<<j
    a=[0]*(m+1);unions=[0]*(1<<n)
    for mask in range(1<<n):
        if mask:
            bit=mask&-mask;unions[mask]=unions[mask^bit]|st[bit.bit_length()-1]
        a[m-unions[mask].bit_count()]+=(-1)**mask.bit_count()
    return sp.Poly.from_list(list(reversed(a)),Y,domain=sp.ZZ)

def family(G):
    leaves={v for v in G if G.degree(v)==1}
    support={u for v in leaves for u in G[v]}
    C=leaves|support;U=set(G)-C
    F=[(u,v) for u,v in G.edges() if G.degree(u)>1 and G.degree(v)>1]
    if not F:return 0
    if not U:return -1
    if not C:return -3 if len(G)==3 and G.number_of_edges()==3 else None
    if any(u in C and v in C for u,v in F):return None
    for K in nx.connected_components(G.subgraph(U)):
        if len(K)==1:
            v=next(iter(K))
            if G.degree(v)!=2:return None
        elif len(K)==3 and G.subgraph(K).number_of_edges()==3:
            if sorted(G.degree(v) for v in K)!=[2,2,3]:return None
        else:return None
    return -2

def actual(G,F):
    roots=F.sqf_part();d=roots.degree()
    if d==1:return 0
    if d>2:return None
    other=roots.exquo(sp.Poly(Y-1,Y))
    return -other.TC()/other.LC()-1

if __name__=='__main__':
    counts=Counter();deg_counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        F=shifted(G);p=family(G);a=actual(G,F)
        assert p==a,(nx.to_graph6_bytes(G),p,a,F)
        counts[p]+=1
        d=min(dict(G.degree()).values())
        if d in (3,4):
            R=F.sqf_part();s=R.degree()-int(R.eval(0)==0)
            assert s>=d+1,(d,F,s)
            deg_counts[d]+=1
    assert counts=={None:967,-1:11,-2:10,0:6,-3:1}
    assert deg_counts=={3:139,4:29}
    print(counts,deg_counts)
