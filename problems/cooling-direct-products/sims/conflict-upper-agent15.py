import networkx as nx
from functools import lru_cache

def cm(G):
    n=len(G);N=(1<<n)-1
    S=[1<<i for i in range(n)]
    for i,j in G.edges():S[i]|=1<<j;S[j]|=1<<i
    @lru_cache(None)
    def prop(mask):
        if not mask:return 0
        b=mask&-mask;i=b.bit_length()-1
        return S[i]|prop(mask^b)
    @lru_cache(None)
    def f(mask):
        if mask==N:return (0,0)
        y=prop(mask)
        if y==N:return (1,0)
        a=b=0;r=N^y
        while r:
            x=r&-r;r^=x
            c,m=f(y|x);a=max(a,1+c);b=max(b,1+m)
        return a,b
    return f(0)

def test(g,h):
    A=nx.convert_node_labels_to_integers(nx.strong_product(g,h))
    B=nx.convert_node_labels_to_integers(nx.tensor_product(g,h))
    c,m=cm(A);C,M=cm(B)
    assert M<=2*m and C<=2*m+c-m
    assert C>=max(3,c)
    return c,m,C,M

if __name__=='__main__':
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    small=[g for g in atlas if len(g)<=5]
    count=0
    for i,g in enumerate(small):
        for h in small[i:]:
            test(g,h);count+=1
    assert count==465
    count2=0
    for g in atlas:
        c,m=cm(g)
        B=nx.convert_node_labels_to_integers(nx.tensor_product(nx.path_graph(2),g))
        C,M=cm(B)
        # strong K2 product is adjacent twins at each vertex: M unchanged, δ=1.
        assert M<=2*m and C<=2*m+1
        count2+=1
    assert count2==995
    assert test(nx.cycle_graph(4),nx.path_graph(5))==(4,4,8,8)
    print(count,'unordered pairs and',count2,'double covers passed')
