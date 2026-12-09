"""Replay the weighted cotree and loop-decorated tree classification."""
import functools,random,time,math,networkx as nx,itertools
def nbmask(g):
    g=nx.convert_node_labels_to_integers(g,ordering="sorted")
    return [sum(1<<j for j in g[i]) for i in range(len(g))]
def zclosure(a,s):
    while True:
        t=s
        for i,m in enumerate(a):
            if s>>i&1:
                w=m&~s
                if w and w&(w-1)==0:t|=w
        if t==s:return s
        s=t
def loop_tree_graph(t,loops,lengths=None):
    e=list(t.edges())+[(u,u) for u,k in sorted(loops.items()) for _ in range(k)]
    if lengths is None:lengths=[4]*len(e)
    g=nx.Graph();g.add_nodes_from(t.nodes);paths=[]
    for (u,v),l in zip(e,lengths):
        p=list(range(len(g),len(g)+l));g.add_edges_from(zip([u]+p,p+[v]));paths.append(p)
    return g,e,paths
def tree_chains(t):
    if t.number_of_edges()==0:return []
    out=[];seen=set()
    for u in t:
        if t.degree(u)==2:continue
        for v in t[u]:
            edge=frozenset((u,v))
            if edge in seen:continue
            path=[u,v];seen.add(edge)
            while t.degree(path[-1])==2:
                w=next(w for w in t[path[-1]] if w!=path[-2])
                seen.add(frozenset((path[-1],w)));path.append(w)
            out.append(path)
    assert len(seen)==t.number_of_edges()
    return out
def chain_index(t,e):
    return [[next(i for i,f in enumerate(e) if frozenset(f)==frozenset((u,v))) for u,v in zip(p,p[1:])] for p in tree_chains(t)]
def check_loop_tree(t,loops):
    g,e,paths=loop_tree_graph(t,loops);b=len(t);m=t.number_of_edges()
    a=nbmask(g);full=(1<<len(g))-1
    @functools.lru_cache(maxsize=None)
    def f(s):return zclosure(a,s)==full
    opts=[0,1,8,9,3,12,6]
    choices=[[sum(1<<p[j] for j in range(4) if x>>j&1) for x in opts] for p in paths]
    ch=chain_index(t,e);cnt=0;counts={}
    for core in range(1<<b):
        for pat in itertools.product(range(7),repeat=len(e)):
            s=core
            for i,j in enumerate(pat):s|=choices[i][j]
            if not f(s):continue
            ss=s
            while ss:
                low=ss&-ss;ss-=low
                if f(s^low):break
            else:
                cnt+=1
                assert all(sum(pat[i]==6 for i in c)<=1 for c in ch)
                strict=sum(1<<i for i,j in enumerate(pat) if j==6)
                counts[strict]=counts.get(strict,0)+1
    rng=random.Random(3104+b+len(e));checks=0
    for _ in range(10):
        w=[rng.randint(2,20) for _ in e]
        total=sum(mult*math.prod(w[i] for i in range(len(e)) if p>>i&1) for p,mult in counts.items())
        upper=2**b*math.prod(w[i]+6 for i in range(m,len(e)))*6**m*math.prod(1+sum(w[i] for i in c) for c in ch)
        assert total<=upper
        assert total>=math.prod(w[m:])
        checks+=1
    return (cnt,len(counts),f.cache_info().currsize,checks)
def leaf_quotient(t,edges):
    leaves={v for v in t if t.degree(v)==1}
    f=lambda v:-1 if v in leaves else v
    return set(f(v) for v in t),[(f(u),f(v)) for u,v in edges]
def is_tree_subset(nodes,edges,chosen):
    par={v:v for v in nodes}
    def root(v):
        while par[v]!=v:v=par[v]
        return v
    for i in chosen:
        u,v=edges[i];u,v=root(u),root(v)
        if u==v:return False
        par[u]=v
    return len(chosen)==len(nodes)-1
def cotrees(nodes,edges):
    m=len(edges)
    return [set(range(m))-set(p) for p in itertools.combinations(range(m),len(nodes)-1) if is_tree_subset(nodes,edges,p)]
def check_tree_cotree(t,loops,rng):
    e=list(t.edges());m=len(e);ch=chain_index(t,e)
    lens=[rng.randint(5,9) for _ in range(m+sum(loops.values()))]
    g,es,p=loop_tree_graph(t,loops,lens);a=nbmask(g);full=(1<<len(g))-1
    s0=sum(1<<p[j][0] for j in range(m,len(es)))
    masks=[(1<<p[j][1])|(1<<p[j][2]) for j in range(m)]
    nodes,es0=leaf_quotient(t,e)
    cots=cotrees(nodes,es0);ms={sum(1<<i for i in P) for P in cots}
    mincount=0
    for mask in range(1<<m):
        s=s0|sum(masks[i] for i in range(m) if mask>>i&1)
        if zclosure(a,s)!=full:continue
        minimal=all(zclosure(a,s^(1<<i))!=full for i in range(len(g)) if s>>i&1)
        assert minimal==(mask in ms)
        mincount+=minimal
    assert mincount==len(cots)
    w=[x-3 for x in lens];re=[(c[0],c[-1]) for c in tree_chains(t)]
    red=nx.Graph();red.add_edges_from(re);rn,ree=leaf_quotient(red,re)
    rcots=cotrees(rn,ree)
    W=[sum(w[i] for i in C) for C in ch]
    assert sum(math.prod(w[i] for i in P) for P in cots)==sum(math.prod(W[i] for i in P) for P in rcots)
    best=max(math.prod(W[i] for i in P) for P in rcots)
    assert best**3>=math.prod(W)
    fixed=set(range(len(g)))-set(x for j in range(m,len(es)) for x in p[j])
    s=sum(1<<x for x in fixed)+sum((1<<p[j][1])|(1<<p[j][2]) for j in range(m,len(es)))
    assert zclosure(a,s)==full
    for j in range(m,len(es)):
        for q in p[j][1:3]:assert zclosure(a,s^(1<<q))!=full
    return 1<<m,len(cots),2*(len(es)-m)
def check_weighted_cotree(nodes,e,w):
    def connected(rem):
        h=nx.Graph();h.add_nodes_from(nodes);h.add_edges_from(f for j,f in enumerate(e) if j not in rem)
        return nx.number_connected_components(h)
    assert connected(set())==1
    order=sorted(range(len(e)),key=lambda i:-w[i]);rem=set();pref=set()
    for i in order:
        pref.add(i)
        if connected(rem|{i})==1:rem.add(i)
        assert len(rem)==len(pref)+1-connected(pref)
        assert 3*len(rem)>=len(pref)
    assert math.prod(w[i] for i in rem)**3>=math.prod(w)
    assert math.prod(w[i] for i in rem)==max(math.prod(w[i] for i in P) for P in cotrees(nodes,e))
    return len(e)
if __name__=="__main__":
    cases=[]
    for n in range(1,5):
        trees=[nx.empty_graph(1)] if n==1 else list(nx.nonisomorphic_trees(n))
        for t in trees:
            t=nx.convert_node_labels_to_integers(t)
            for bits in range(1<<n):
                loops={v:1 for v in t if bits>>v&1}
                if n==1 and not loops:continue
                if any(t.degree(v)==2 and not loops.get(v) for v in t):continue
                if t.number_of_edges()+sum(loops.values())>4:continue
                cases.append((t.copy(),loops))
    cases.append((nx.path_graph(3),{0:1,1:1,2:1}))
    tot=[0]*4
    for t,l in cases:tot=[a+b for a,b in zip(tot,check_loop_tree(t,l))]
    print("template cases",len(cases),tot)
    assert (len(cases),tot)==(14,[1026,100,345464,140])
    rng=random.Random(3106);counts=[0,0,0];nt=0
    for n in range(2,9):
        for t in nx.nonisomorphic_trees(n):
            t=nx.convert_node_labels_to_integers(t)
            loops={v:rng.randint(1,2) for v in t if t.degree(v)==2 or rng.random()<0.3}
            x=check_tree_cotree(t,loops,rng);counts=[a+b for a,b in zip(counts,x)];nt+=1
    print("cotree cases",nt,counts)
    assert (nt,counts)==(47,[3910,531,438])
    rng=random.Random(3107);nt=checks=0
    for g in nx.graph_atlas_g():
        if len(g)<4 or len(g)>6 or not nx.is_connected(g) or nx.edge_connectivity(g)<3:continue
        e=list(g.edges());w=[rng.randint(2,30) for _ in e]
        checks+=check_weighted_cotree(set(g),e,w);nt+=1
    for nodes,e in [({0},[(0,0)]*4),({0,1},[(0,1)]*3+[(0,0),(1,1)]),({0,1,2},[(0,1)]*2+[(1,2)]*2+[(0,2)]*2)]:
        checks+=check_weighted_cotree(nodes,e,[rng.randint(2,30) for _ in e]);nt+=1
    print("weighted greedy",nt,checks)
    assert (nt,checks)==(26,264)
