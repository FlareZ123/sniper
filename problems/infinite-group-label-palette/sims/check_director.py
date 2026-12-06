import itertools as I
import math
import networkx as nx

def robust(G):
    root=next(v for v in G if G.degree[v]>=2)
    W={}; labels={}
    def visit(v,parent=None,c=None):
        d=G.degree[v]
        if d==1: w=[int(i==c) for i in range(3)]
        elif parent is None: w=[1,1,d-2]
        elif 0 in W[parent]:
            z=W[parent].index(0); assert z!=c
            w=[d-2]*3; w[c]=w[z]=1
        else:
            z=next(i for i in range(3) if i!=c and W[parent][i]==1)
            w=[d-1]*3; w[c]=1; w[z]=0
        W[v]=w[:]
        assert sum(w)==d and min(w)>=0
        if parent is not None:
            assert w[c]>=1; w[c]-=1
        children=[u for u in G[v] if u!=parent]
        cs=[i for i in range(3) for _ in range(w[i])]
        assert len(children)==len(cs)
        for u,i in zip(children,cs):
            labels[frozenset((u,v))]=i; visit(u,v,i)
    visit(root)
    for u,v in G.edges:
        assert any(abs(a-b)==1 for a,b in zip(W[u],W[v]))
    for v in G:
        assert W[v]==[sum(labels[frozenset((u,v))]==i for u in G[v]) for i in range(3)]

def two_dp(G,p):
    mod=lambda x:x%p if p else x
    def visit(v,parent):
        kids=[u for u in G[v] if u!=parent]
        tab=[(u,visit(u,v)) for u in kids]
        ans=set()
        for t in ([0] if parent is None else [0,1]):
            for r in set(map(mod,range(G.degree[v]+1))):
                lo=hi=0
                for u,states in tab:
                    ts={s for s,q in states if mod(G.degree[u])!=mod(G.degree[v]) or q!=r}
                    if not ts: break
                    lo+=min(ts); hi+=max(ts)
                else:
                    if any(mod(t+k)==r for k in range(lo,hi+1)): ans.add((t,r))
        return ans
    return bool(visit(next(iter(G)),None))

def literal(G,k,p):
    E=list(G.edges); idx={v:[] for v in G}
    for i,(u,v) in enumerate(E): idx[u].append(i);idx[v].append(i)
    count=0
    for a in I.product(range(k),repeat=len(E)):
        w={v:tuple((sum(a[i]==j for i in idx[v])%p if p else sum(a[i]==j for i in idx[v])) for j in range(k)) for v in G}
        count+=all(w[u]!=w[v] for u,v in E)
    return count

def coefficient(G,k,p):
    E=list(G.edges);m=len(E);M=(1<<m)-1
    inc={v:sum(1<<i for i,e in enumerate(E) if v in e) for v in G}
    bad=[]
    for s in range(M+1):
        w={v:(s&inc[v]).bit_count() for v in G}
        bad.append(sum(1<<i for i,(u,v) in enumerate(E) if (w[u]-w[v])%p==0) if p else sum(1<<i for i,(u,v) in enumerate(E) if w[u]==w[v]))
    ans=0
    for x in range(M+1):
        dp=[1]+[0]*M
        for _ in range(k):
            nd=[0]*(M+1)
            for t in range(M+1):
                s=t
                while True:
                    if bad[s]&x==x: nd[t]+=dp[t^s]
                    if not s: break
                    s=(s-1)&t
            dp=nd
        ans+=(-1)**x.bit_count()*dp[M]
    return ans

def detecting_tree(j,D):
    x=(j-2)//(D-2)+1
    G=nx.Graph();G.add_nodes_from(range(x));q=x
    for a in range(x-1):G.add_edges_from([(a,q),(q,a+1)]);q+=1
    for a in range(x):
        while G.degree[a]<D and q<2*x+j:G.add_edge(a,q);q+=1
    assert nx.is_tree(G) and len(G)==2*x+j and max(dict(G.degree()).values())<=D
    a,b=nx.bipartite.sets(G);assert abs(len(a)-len(b))==j

if __name__=='__main__':
    a=b=c=d=0
    for n in range(3,13):
        for G in nx.nonisomorphic_trees(n):
            robust(G);a+=1
            if n<=8:
                for p in (0,2,3,5,7):
                    assert two_dp(G,p)==bool(literal(G,2,p)); b+=1
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or G.number_of_edges()>5: continue
        for p in (0,2,3):
            for k in (1,2,3):
                assert coefficient(G,k,p)==literal(G,k,p);c+=1
    for j in range(2,101):
        for D in range(3,15):detecting_tree(j,D);d+=1
    print('PASS robust trees',a,'two-label DP',b,'coefficient counts',c,'optimal detection trees',d)
