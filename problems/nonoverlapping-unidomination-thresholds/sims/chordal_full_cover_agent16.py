import itertools as it
from math import comb
import networkx as nx

def masks(g):
    n=len(g)
    return [1<<v | sum(1<<w for w in g[v]) for v in range(n)]

def brute(g):
    N=masks(g); n=len(N); best=0
    for s in range(1,1<<n):
        c=[(s & z).bit_count() for z in N]
        if min(c): best=max(best,c.count(1))
    return best

def score(N,s):
    c=[(s & z).bit_count() for z in N]
    return c.count(1) if min(c)>0 else -1

def split_graph(m,h,rows):
    g=nx.Graph();g.add_nodes_from(range(m+h))
    g.add_edges_from(it.combinations(range(m,m+h),2))
    for i,r in enumerate(rows):
        g.add_edges_from((m+i,j) for j in range(m) if r>>j&1)
    return g

def split_formula(m,rows):
    if not rows:return m
    d=max(sum((r&~a)==0 for r in rows) for a in rows)
    if all(rows):d=max(d,sum(r.bit_count()==1 for r in rows))
    return m+d

def B(m):return comb(m,m//2)
def cap(t):
    if t<4:return t
    if t%2:return t-1+B(t-1)
    return t-2+2*B(t-2)

def greedy_certificate(g,K,u):
    K=set(K);N=masks(g);I=[]
    for x in sorted(set(g)-K,key=lambda v:(sum(w in K for w in g[v]),v)):
        if all(y not in g[x] for y in I):I.append(x)
    m=len(I)
    patterns={v:sum(1<<j for j,x in enumerate(I) if x in g[v]) for v in K}
    for v,a in patterns.items():
        s=1<<v | sum(1<<x for j,x in enumerate(I) if not a>>j&1)
        d=sum((r&~a)==0 for r in patterns.values())
        assert score(N,s)>=m+d
        assert all((s&N[x]).bit_count()==1 for x in I)
        assert all(((s&N[w]).bit_count()==1)==((patterns[w]&~a)==0) for w in K)
    assert len(K)<=(u-m)*B(m)
    return m

def main():
    ns=0;min_u={}
    for m in range(0,8):
        for h in range(0,8-m):
            if not m+h:continue
            for rows in it.product(range(1<<m),repeat=h):
                g=split_graph(m,h,rows);f=split_formula(m,rows);b=brute(g)
                assert f==b,(m,h,rows,f,b)
                if nx.is_connected(g):
                    min_u[(m,h)]=min(min_u.get((m,h),99),b)
                    assert m+h<=cap(b),(m,h,rows,b)
                ns+=1
    for (m,h),u in min_u.items():
        if m>=3 and h>=1: assert u==m+(h+B(m)-1)//B(m),(m,h,u)
        if m==2 and h>=1: assert u==m+(h+2)//2,(m,h,u)
        if m<=1: assert u==m+h
    constructs=0
    for t in range(4,16):
        m=t-1 if t%2 or t==4 else t-2; k=t-m
        layer=[sum(1<<x for x in a) for a in it.combinations(range(m),(m+1)//2)]
        rows=layer*k
        assert m+len(rows)==cap(t)
        assert split_formula(m,rows)==t
        constructs+=1
    nc=0;cl=0;ext=[]
    for g in nx.graph_atlas_g():
        n=len(g)
        if not n:continue
        g=nx.convert_node_labels_to_integers(g);u=brute(g)
        cf=all(g.has_edge(x,y) for a,b in it.combinations(g,2) if not g.has_edge(a,b) for x,y in it.combinations(set(g[a])&set(g[b]),2))
        if cf:
            for K in nx.find_cliques(g):greedy_certificate(g,K,u);cl+=1
        if nx.is_chordal(g):
            nc+=1
            assert n<=u*max((u-m)*B(m) for m in range(u))
            if nx.is_connected(g) and n>cap(u):ext.append((n,u,list(g.edges)))
    print('split presentations',ns,'larger extremal constructions',constructs,'C4-free maximal cliques',cl,'chordal atlas graphs',nc)
    print('chordal graphs exceeding split capacity',ext)

if __name__=='__main__':main()
