import networkx as nx, itertools, collections

def make(lengths):
    g=nx.Graph();g.add_nodes_from(range(4));k=4
    for (u,v),l in zip(itertools.combinations(range(4),2),lengths):
        path=[u]+list(range(k,k+2*l))+[v];g.add_edges_from(zip(path,path[1:]));k+=2*l
    return g

def comps(n,k):
    if k==1:yield (n,);return
    for j in range(n+1):
        for t in comps(n-j,k-1):yield (j,)+t

def critical_cover(g):
    V=list(g); n=len(V);alpha=n//2-1; covered=set(); sizes=[]
    masks=[sum(1<<j for j in g[i]) for i in V]
    for u,v in g.edges():
        ms=masks.copy();ms[u]^=1<<v;ms[v]^=1<<u
        common=(1<<n)-1;ct=0
        for T in itertools.combinations(V,alpha+1):
            s=sum(1<<i for i in T)
            if any(ms[i]&s for i in T):continue
            ct+=1;common&=s
        assert ct
        sizes.append(ct)
        covered.update(itertools.combinations([i for i in V if common>>i&1],2))
    return set(nx.non_edges(g))-covered,collections.Counter(sizes)

for k in range(6):
    stat=collections.Counter(); examples=[]
    for ls in comps(k,6):
        g=make(ls); missing,hist=critical_cover(g);stat.update(hist)
        if missing:examples.append((ls,sorted(missing)))
    print('k',k,'missing',len(examples),'hist',stat,'examples',examples[:4],flush=True)
