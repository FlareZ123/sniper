"""Exact diagnostics for four-vertex subdivision templates; Python + NetworkX."""
import itertools
import random
import networkx as nx

def nbmask(g):
    g=nx.convert_node_labels_to_integers(g,ordering="sorted")
    return [sum(1<<j for j in g[i]) for i in range(len(g))]
def zclosure(a,s):
    while True:
        t=s
        for i,m in enumerate(a):
            if s>>i&1:
                w=m&~s
                if w and w&(w-1)==0: t|=w
        if t==s:return s
        s=t
def minsets(g):
    a=nbmask(g); n=len(a); full=(1<<n)-1
    z=[zclosure(a,s)==full for s in range(1<<n)]
    return {s for s in range(1<<n) if z[s] and all(not z[s^(1<<i)] for i in range(n) if s>>i&1)}
def threads(g):
    core=sorted(v for v in g if g.degree(v)!=2)
    if not core:return None
    d=set(g)-set(core); th=[]
    for c in nx.connected_components(g.subgraph(d)):
        a=sorted(v for v in c if g.subgraph(c).degree(v)<=1)
        if len(c)==1:
            v=a[0]; x,y=sorted(g[v]); th.append((x,[v],y))
        else:
            assert len(a)==2
            x=next(v for v in g[a[0]] if v not in c)
            y=next(v for v in g[a[1]] if v not in c)
            th.append((x,nx.shortest_path(g.subgraph(c),a[0],a[1]),y))
    return core,th
def opts(l):
    return [()] + ([(0,)] if l==1 else [(0,),(l-1,),(0,l-1)]+[(i,i+1) for i in range(l-1) if (i,i+1)!=(0,l-1)])
def template_opts(l):
    if l<4:return [(x,1) for x in opts(l)]
    return [(x,l-3 if x==(1,2) else 1) for x in opts(4)]
def compress(g):
    c,th=threads(g); h=nx.Graph(); h.add_nodes_from(range(len(c)))
    labels={v:i for i,v in enumerate(c)}
    h.add_edges_from((labels[u],labels[v]) for u,v in g.edges if u in labels and v in labels)
    paths=[]
    for x,p,y in th:
        v=list(range(len(h),len(h)+min(4,len(p))))
        h.add_edges_from(zip([labels[x]]+v,v+[labels[y]])); paths.append((p,v))
    return h,c,paths
def realizations(p,o):
    l=len(p)
    if l>4 and o==(1,2):return [(p[i],p[i+1]) for i in range(1,l-2)]
    return [tuple(p[i] if l<=4 or i<=1 else p[l-4+i] for i in o)]
def comp_minsets(g):
    h,c,paths=compress(g); a=nbmask(h); full=(1<<len(a))-1
    ans=set(); cnt={}
    for s0 in range(1<<len(c)):
        for patterns in itertools.product(*(template_opts(len(p)) for p,v in paths)):
            s=s0; wt=1
            for (p,v),(o,m) in zip(paths,patterns):
                s|=sum(1<<v[i] for i in o);wt*=m
            if zclosure(a,s)!=full or any(zclosure(a,s^(1<<i))==full for i in range(len(a)) if s>>i&1):continue
            cnt[s.bit_count()]=cnt.get(s.bit_count(),0)+wt
            for ch in itertools.product(*(realizations(p,o) for (p,v),(o,m) in zip(paths,patterns))):
                mask=sum(1<<c[i] for i in range(len(c)) if s0>>i&1)|sum(1<<j for o in ch for j in o)
                assert mask not in ans
                ans.add(mask)
    assert sum(cnt.values())==len(ans)
    return cnt,ans
def subgraph(g,lens):
    h=nx.Graph(); h.add_nodes_from(g); v=len(g)
    for (a,b),l in zip(g.edges,lens):
        p=list(range(v,v+l));v+=l
        h.add_edges_from(zip([a]+p,p+[b]))
    return h
def allowed_count(g,B,costs):
    h,c,paths=compress(g); a=nbmask(h); full=(1<<len(a))-1
    total=0; opt=None
    for s0 in range(1<<len(c)):
        if any(s0>>i&1 and not (B>>v&1) for i,v in enumerate(c)):continue
        for patterns in itertools.product(*(template_opts(len(p)) for p,v in paths)):
            s=s0; wt=1; cost=sum(costs[v] for i,v in enumerate(c) if s0>>i&1)
            for (p,v),(o,m) in zip(paths,patterns):
                s|=sum(1<<v[i] for i in o)
                choices=[x for x in realizations(p,o) if all(B>>j&1 for j in x)]
                if not choices:wt=0;break
                wt*=len(choices);cost+=min(sum(costs[j] for j in x) for x in choices)
            if wt and zclosure(a,s)==full and all(zclosure(a,s^(1<<i))!=full for i in range(len(a)) if s>>i&1):
                total+=wt;opt=cost if opt is None else min(opt,cost)
    return total,opt
def pair_only_test(g):
    c,th=threads(g); a=nbmask(g); full=(1<<len(g))-1
    assert all(len(p)>=4 for x,p,y in th)
    assert not any(u in c and v in c for u,v in g.edges)
    leaves={v for v in c if g.degree(v)==1}
    f=lambda v:-1 if v in leaves else v
    def forest(m):
        parent={f(v):f(v) for v in c}
        def root(v):
            while parent[v]!=v:v=parent[v]
            return v
        for j,(x,p,y) in enumerate(th):
            if m>>j&1:continue
            u,v=root(f(x)),root(f(y))
            if u==v:return False
            parent[u]=v
        return True
    checks=0
    for m in range(1<<len(th)):
        s=sum((1<<p[1])|(1<<p[2]) for j,(x,p,y) in enumerate(th) if m>>j&1)
        z=zclosure(a,s)==full
        assert z==forest(m)
        if z:
            minimal=all(zclosure(a,s^(1<<i))!=full for i in range(len(a)) if s>>i&1)
            assert minimal==all(not forest(m^(1<<j)) for j in range(len(th)) if m>>j&1)
            checks+=1
    return (1<<len(th),checks)
def main():
    atlas=nx.graph_atlas_g()
    graphs=masks=sols=0
    for g in atlas:
        if len(g)==0 or not nx.is_connected(g) or all(d==2 for v,d in g.degree()):continue
        a=minsets(g); cnt,b=comp_minsets(g)
        assert a==b,(g.edges,a^b)
        graphs+=1;masks+=1<<len(g);sols+=len(a)
    print("atlas",graphs,masks,sols)
    assert (graphs,masks,sols)==(991,116894,13464)
    rng=random.Random(631);graphs2=masks2=sols2=long=0
    bases=[g for g in atlas if 2<=len(g)<=5 and nx.is_connected(g)]
    for j in range(120):
        g=rng.choice(bases);lens=[0]*g.number_of_edges()
        budget=rng.randint(3,min(10,14-len(g)))
        for _ in range(budget):lens[rng.randrange(len(lens))]+=1
        if j%2==0:
            lens=[0]*len(lens);i=rng.randrange(len(lens));lens[i]=rng.randint(5,min(9,14-len(g)))
            for _ in range(rng.randint(0,min(2,14-len(g)-sum(lens)))):lens[rng.randrange(len(lens))]+=1
        h=subgraph(g,lens)
        if threads(h) is None:continue
        a=minsets(h);cnt,b=comp_minsets(h)
        assert a==b,(list(h.edges),a^b)
        graphs2+=1;masks2+=1<<len(h);sols2+=len(a);long+=any(len(p)>4 for x,p,y in threads(h)[1])
    print("random",graphs2,masks2,sols2,long)
    assert (graphs2,masks2,sols2,long)==(104,716864,3267,69)
    rng=random.Random(632); checks=0; r=t=q=0
    for g in bases:
        if all(d==2 for v,d in g.degree()):continue
        for l in [0,5]:
            lens=[0]*g.number_of_edges();lens[0]=l
            h=subgraph(g,lens);n=len(h);exact=minsets(h)
            for _ in range(10):
                B=rng.randrange(1<<n); w=[rng.randrange(10) for _ in range(n)]
                f=[s for s in exact if s&B==s]
                assert allowed_count(h,B,w)==(len(f),min((sum(w[i] for i in range(n) if s>>i&1) for s in f),default=None))
                checks+=1
        h=subgraph(g,[4]*g.number_of_edges());u,v=pair_only_test(h);t+=u;q+=v;r+=1
    print("allowed",checks,"pair-only",r,t,"forcing/minimality",q)
    assert (checks,r,t,q)==(540,27,2376,923)
    print("PASS",nx.__version__)
if __name__=="__main__":main()
