import itertools
import networkx as nx

def gamma_brute(G):
    n=len(G); nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    masks=[sum(1<<idx[w] for w in G[v]) for v in nodes]
    for k in range(2,n+1):
        for comb in itertools.combinations(range(n),k):
            m=0
            for i in comb: m |= masks[i]
            if m==(1<<n)-1:return k

def gamma_tree(G):
    root=next(iter(G)); parent={root:None}; order=[root]
    for v in order:
        for w in G[v]:
            if w!=parent[v]:parent[w]=v;order.append(w)
    dp={}
    inf=len(G)+1
    for v in reversed(order):
        kids=[w for w in G[v] if parent[w]==v]
        for a,b in itertools.product(range(2),repeat=2):
            vals=[(dp[w,a,0],dp[w,a,1]) for w in kids]
            val=sum(min(x,y) for x,y in vals)
            if b==0:
                val+=min((y-min(x,y) for x,y in vals),default=inf)
            dp[v,b,a]=a+val
    return min(dp[root,0,a] for a in range(2))

def stats(G,g):
    d2={v for v in G if G.degree(v)==2}
    X={w for v in d2 for w in G[v]}-d2
    S={v for v in G if any(G.degree(w)==1 for w in G[v])}
    I={v for v in S if not S.intersection(G[v])}
    return len(X),g-len(I),G.subgraph(d2).number_of_edges()

def graph365(k,mu,mode,t=1):
    G=nx.Graph(); b=0;G.add_node(b)
    def path(n,cycle=False):
        p=[b]+list(range(len(G),len(G)+n-(1 if cycle else 0)))
        if cycle:p.append(b)
        nx.add_path(G,p)
    for _ in range(t):path(1)
    for j in range(k-1):path(6 if mode=='long' and j==0 else 5)
    for j in range(mu):path(4 if mode=='cycle' and j==0 else 3,True)
    if mode=='short':path(3)
    return G

def graph348(s,mu):
    G=nx.Graph(); D=set(); B=[]
    def new():v=len(G);G.add_node(v);return v
    for j in range(s//2):
        b=new();B.append(b);D.add(b)
        for _ in range(1+int(j==0 and s%2==1)):
            a=new();D.add(a);G.add_edge(a,b);G.add_edge(a,new())
        G.add_edge(b,new());G.add_edge(b,new())
    b=B[0]; L=B[1:]+[b]*mu
    q,r=divmod(len(L),3)
    for j in range(q):
        i,h,l=L[3*j:3*j+3];x,y,z,w=(new() for _ in range(4))
        G.add_edges_from([(b,x),(x,z),(z,i),(x,y),(y,h),(y,w),(w,l)])
    if r==1:
        i=L[-1];z=new();G.add_edge(b,z)
        if i==b:w=new();G.add_edges_from([(z,w),(w,b)])
        else:G.add_edge(z,i)
    if r==2:
        i,h=L[-2:];x,z,w=(new() for _ in range(3));G.add_edges_from([(b,x),(x,z),(z,i),(x,w),(w,h)])
    assert nx.is_connected(G) and G.number_of_edges()-len(G)+1==mu
    assert all(D.intersection(G[v]) for v in G)
    assert all(any(G.degree(w)==1 for w in G[v]) for v in D)
    return G

def canonical365(G,k,mu):
    if mu==0 and k<=2:return nx.is_isomorphic(G,nx.path_graph(5 if k==1 else 8))
    for mode in ('short','long','cycle'):
        if (mode=='long' and k<2) or (mode=='cycle' and not mu):continue
        base=graph365(k,mu,mode)
        t=len(G)-len(base)+1
        if t>=1 and nx.is_isomorphic(G,graph365(k,mu,mode,t)):return True
    return False

ncheck=ext=atlas=ae=0
for n in range(3,18):
    for G in nx.nonisomorphic_trees(n):
        g=gamma_tree(G)
        if n<=9:assert g==gamma_brute(G)
        X,k,m=stats(G,g)
        assert X<=g+2*(g//2-1)//3
        b=3*k-(1 if k<=2 else 2)
        assert m<=b
        if m==b:
            assert canonical365(G,k,0),(n,k,m,nx.to_graph6_bytes(G))
            ext+=1
        ncheck+=1
for G in nx.graph_atlas_g():
    if len(G)<3 or not nx.is_connected(G):continue
    mu=G.number_of_edges()-len(G)+1;g=gamma_brute(G);X,k,m=stats(G,g)
    assert X<=g+2*(g//2-1+mu)//3
    b=3*k+mu-(1 if mu==0 and k<=2 else 2)
    assert m<=b
    if m==b:
        assert canonical365(G,k,mu),(len(G),k,mu,m,nx.to_graph6_bytes(G))
        ae+=1
    atlas+=1
for s in range(2,31):
    for mu in range(31):
        G=graph348(s,mu); X,k,m=stats(G,s)
        assert X==s+2*(s//2-1+mu)//3
for k in range(1,31):
    for mu in range(31):
        if mu==0 and k<=2:continue
        for mode in ('short','long','cycle'):
            if (mode=='long' and k<2) or (mode=='cycle' and not mu):continue
            G=graph365(k,mu,mode)
            S={v for v in G if any(G.degree(w)==1 for w in G[v])}
            D=set(S)
            b=0
            for v in S-{b}:
                D.update(w for w in G[v] if G.degree(w)!=1)
            if not D.intersection(G[b]):
                w=2 if mode=='long' else 2+5*(k-1)
                D.add(w)
            assert len(D)==len(S)+k,(k,mu,mode,len(D),len(S))
            assert all(D.intersection(G[v]) for v in G),(k,mu,mode)
            X,kk,m=stats(G,len(D));assert kk==k and m==3*k-2+mu
            assert nx.is_connected(G) and G.number_of_edges()-len(G)+1==mu
print('PASS',ncheck,'trees,',ext,'tree extremizers;',atlas,'connected atlas graphs,',ae,'atlas extremizers; construction grids passed')
