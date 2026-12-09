"""Exact replay of dense isolated-maximum order theorem and WOWII 361/376.
No computation is a premise of the analytic proofs. Uses NetworkX only to
enumerate nonisomorphic trees and hold adjacency lists.
"""
import argparse
import networkx as nx

def gamma_t(G):
    n=len(G); root=next(iter(G)); parent={root:None}; order=[root]
    for v in order:
        for u in G[v]:
            if u!=parent[v]:parent[u]=v;order.append(u)
    dp={}; inf=10*n
    for v in reversed(order):
        ch=[u for u in G[v] if parent[u]==v]
        tab={}
        for s in (0,1):
            a,b=0,inf
            for u in ch:
                x,y=dp[u][s,0],dp[u][s,1]
                a,b=a+x,min(b+x,b+y,a+y)
            tab[0,s]=s+b
            tab[1,s]=s+min(a,b)
        dp[v]=tab
    return min(dp[root][0,s] for s in (0,1))

def parameters(G):
    d=dict(G.degree()); delta=max(d.values()); M={v for v in G if d[v]==delta}
    Q={v for v in M if not (set(G[v])&M)}
    S={v for v in G if any(d[u]==1 for u in G[v])}
    I={v for v in S if not (set(G[v])&S)}
    return delta,len(Q),len(I)

def bound(delta,q,k):
    t=q+k
    a=min(q,(k-1)//(delta-2),(t//2-1)//(delta-1))
    return (delta-1)*t+k+a,a

def construct(delta,q,k):
    a=(k-1)//(delta-2); w=k+a; b=q-a
    assert delta>=3 and k>=1 and w<=b and q<=(delta-1)*w
    G=nx.Graph(); hubs=list(range(w));G.add_nodes_from(hubs)
    parents={i*(delta-1) for i in range(a)}
    marks=[[] for _ in hubs]
    def new(v=None):
        x=len(G);G.add_node(x)
        if v is not None:G.add_edge(v,x)
        return x
    for i in hubs:marks[i].append(new(i))
    rem=b-w
    for i in hubs:
        cap=delta-1-int(i in parents)-len(marks[i])
        for _ in range(min(cap,rem)):
            marks[i].append(new(i));rem-=1
    assert rem==0
    selected=set(hubs)|{v for L in marks for v in L}
    omitted=[]
    for i in range(a):
        p=i*(delta-1);o=new(p);omitted.append(o)
        for j in range(p+1,p+delta):
            u=new(o);G.add_edge(u,marks[j][0])
    for j in range(a*(delta-1)+1,w):
        u=new(marks[j-1][0]);v=new(u);G.add_edge(v,marks[j][0])
    for i in hubs:
        for _ in range(delta-1-G.degree(i)):new(i)
        for v in marks[i]:
            assert G.degree(v)<=delta
            for _ in range(delta-G.degree(v)):new(v)
    assert nx.is_tree(G)
    assert all(len(set(G[v])&selected)>=1 for v in G)
    assert all(len(set(G[v])&selected)==1 for v in G if v not in selected)
    assert parameters(G)[:2]==(delta,q),(delta,q,k,parameters(G))
    assert len(G)==(delta-1)*(q+k)+k+a
    assert gamma_t(G)==q+k
    return G

def check_small(nmax):
    num=eq361=eq376=0
    for n in range(3,nmax+1):
        for G in nx.nonisomorphic_trees(n):
            delta,q,i=parameters(G);t=gamma_t(G);k=t-q
            dist=[list(nx.single_source_shortest_path_length(G,v).values()) for v in G]
            ecc=[max(row) for row in dist];tot=[sum(row) for row in dist]
            c=ecc.count(min(ecc));z=tot.count(min(tot))
            assert t>=i+c and t>=q+z
            eq361+=t==i+c;eq376+=t==q+z
            if delta>=3:
                M,a=bound(delta,q,k)
                assert k>=1 and len(G)<=M and q<=(delta-1)*(k+a),(delta,q,k,n,M)
            num+=1
    print('tree checks',num,'equalities',eq361,eq376)

def check_constructions(dmax,kmax):
    num=0
    for d in range(3,dmax+1):
        for k in range(1,kmax+1):
            a=(k-1)//(d-2);w=k+a
            for q in range(k+2*a,(d-1)*w+1):
                construct(d,q,k);num+=1
    print('sharp constructions',num,'Delta<=',dmax,'k<=',kmax)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--nmax',type=int,default=15);p.add_argument('--dmax',type=int,default=8);p.add_argument('--kmax',type=int,default=14);a=p.parse_args()
    check_small(a.nmax);check_constructions(a.dmax,a.kmax)
