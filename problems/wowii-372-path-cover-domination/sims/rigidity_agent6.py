import networkx as nx

def params(g):
    def f(v,p):
        ch=[f(w,v) for w in g[v] if w!=p]
        fs=[]
        for k in (1,2):
            b=sum(x[0][k-1][0] for x in ch)
            gs=sorted((1+x[0][k-1][1]-x[0][k-1][0] for x in ch),reverse=True)
            fs.append([b+sum(max(0,z) for z in gs[:k-q]) for q in (0,1)])
        d=[[float('inf')]*2 for _ in range(2)]
        for s in (0,1):
            a=[0,float('inf')]
            for x in ch:
                c=x[1][s]
                a=[a[0]+c[0],min(a[0]+c[1],a[1]+min(c))]
            d[0][s]=s+a[1];d[1][s]=s+min(a)
        return fs,d
    a,d=f(0,None)
    return len(g)-a[1][0],min(d[0]),a[0][0]

def family(p,h):
    G=nx.Graph();N=0;ds=[]
    for i in range(p-1):
        u,v,a,b=range(N,N+4);N+=4;ds.append((u,v));G.add_edges_from([(u,v),(u,a),(v,b)])
    for i in range(p-2):
        a,b=N,N+1;N+=2;G.add_edges_from([(ds[i][1],a),(a,b),(b,ds[i+1][0])])
    if h>=1:G.add_edge(ds[0][0],N);N+=1
    if h>=2:G.add_edge(ds[-1][1],N);N+=1
    return G

counts={};total=0;equal=0;rigid=0
for n in range(2,18):
    ct=0
    for G in nx.nonisomorphic_trees(n):
        p,t,m=params(G);total+=1
        assert m<=t+min(max(0,p-2),t//2-1)
        if p>=3 and m-t==p-2:
            equal+=1
            assert t>=2*p-2 and n>=6*p-8
            if t==2*p-2:
                h=n-(6*p-8);assert 0<=h<=2 and nx.is_isomorphic(G,family(p,h)),(n,p,t,m,list(G.edges()))
                ct+=1;rigid+=1
    counts[n]=ct
    print(n,ct,flush=True)
for p in range(3,31):
    for h in range(3):
        G=family(p,h);assert params(G)==(p,2*p-2,3*p-4)
print('PASS',total,'unlabelled; additive equality',equal,'minimal-t rigidity',rigid,'by order',counts,'84 explicit rigidity witnesses')
