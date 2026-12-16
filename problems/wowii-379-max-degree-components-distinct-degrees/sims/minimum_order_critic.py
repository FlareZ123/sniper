"""Independent Critic diagnostic for WOWII 379 (requires networkx)."""
import math
import networkx as nx

def gamma(T):
    root=next(iter(T)); par={root:None}; order=[root]
    for v in order:
        for w in T[v]:
            if w!=par[v]:par[w]=v;order.append(w)
    dp={}; inf=len(T)+1
    for v in reversed(order):
        children=[w for w in T[v] if par.get(w)==v]
        for parent in (0,1):
            for selected in (0,1):
                costs=[(dp[w,selected,0],dp[w,selected,1]) for w in children]
                base=sum(min(a,b) for a,b in costs)
                if not parent:
                    base+=min((b-min(a,b) for a,b in costs),default=inf)
                dp[v,parent,selected]=min(inf,selected+base)
    return min(dp[root,0,0],dp[root,0,1])

def parameters(k):
    if k==1:return 0,1,1,3,5
    q=(1+math.isqrt(8*k-15))//2
    B=q*(q-1)//2+2;m=2*B-k;r=k+q+2
    return q,B,m,r,2+r*(r-1)//2+(m-1)*(r-1)

def construct(k):
    if k==1:return nx.Graph([(0,1),(0,2),(0,3),(1,4)])
    q,B,m,r,n=parameters(k); T=nx.path_graph(q)
    slots=[v for v in range(q) for _ in range(v+2-T.degree[v])]
    assert len(slots)==B
    target=iter(range(q+2,r)); targets=[]
    for i,v in enumerate(slots):
        a=q+2*i;b=a+1;T.add_edges_from([(v,a),(a,b)])
        targets.extend([(a,r if i<m else next(target)),(b,next(target))])
    leaf=q+2*B
    for a,d in targets:
        for _ in range(d-T.degree[a]):T.add_edge(a,leaf);leaf+=1
    return T

def metrics(T):
    d=dict(T.degree());D=max(d.values())
    m=nx.number_connected_components(T.subgraph([v for v in d if d[v]==D]))
    s=gamma(T)
    return s-m,len(set(d.values())),m

if __name__=="__main__":
    for k in range(1,101):
        T=construct(k);q,B,m,r,n=parameters(k)
        assert nx.is_tree(T) and len(T)==n and metrics(T)==(k,r,m)
    print("100 extremal constructions PASS")
    observed={};count=0
    for n in range(3,18):
        for T in nx.nonisomorphic_trees(n):
            k,r,m=metrics(T);q,B,m0,r0,n0=parameters(k)
            assert r<=r0
            if r==r0:
                assert n>=n0
                if k>1:assert m>=m0
                observed[k]=min(n,observed.get(k,n))
            count+=1
    print(count,"trees PASS; first observed extremal orders",observed)
