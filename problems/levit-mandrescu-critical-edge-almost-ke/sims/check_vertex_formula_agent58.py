# Exact small-graph regression; supplementary to the arbitrary-order Lean proof.
import networkx as nx

def inv(g):
    vs=list(g)
    n=len(vs)
    masks={v:1<<i for i,v in enumerate(vs)}
    nbr=[sum(masks[w] for w in g[v]) for v in vs]
    inds=[]
    for t in range(1<<n):
        u=0
        for i in range(n):
            if t>>i&1: u|=nbr[i]
        if not (t&u): inds.append((t,u))
    a=max(t.bit_count() for t,u in inds)
    m=len(nx.max_weight_matching(g,maxcardinality=True))
    d=max(t.bit_count()-u.bit_count() for t,u in inds)
    core=(1<<n)-1
    dia=0
    for t,u in inds:
        if t.bit_count()==a: core&=t
        if t.bit_count()-u.bit_count()==d: dia|=t
    nd=0
    for i in range(n):
        if dia>>i&1: nd|=nbr[i]
    return a,m,d,core,dia,nd,inds

def check(g):
    a,m,d,core,dia,nd,inds=inv(g)
    n=len(g)
    if a+m+1!=n: return None
    s=n-2*m
    assert s-d in (0,1)
    actual=0
    for i,v in enumerate(g):
        h=g.copy()
        h.remove_node(v)
        ap,mp,*_=inv(h)
        if ap+mp==n-1: actual|=1<<i
    predicted=0 if s==d else ((1<<n)-1)&~(core|nd)
    assert actual==predicted
    assert actual.bit_count()==(s-d)*(n+d-core.bit_count()-dia.bit_count())
    return s-d

if __name__=="__main__":
    counts=[0,0]
    for g in nx.graph_atlas_g():
        k=check(g)
        if k is not None: counts[k]+=1
    print("even/odd branches:",counts)
    assert counts==[79,589]
    g=nx.Graph()
    g.add_nodes_from(range(9))
    g.add_edges_from([(0,1),(0,3),(1,3),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,4)])
    a,m,d,c,b,nd,inds=inv(g)
    assert (a,m,d,c,b)==(4,4,0,4,7)
    assert check(g)==1
    print("Figure 10 G2: alpha,mu,d,core,diadem",a,m,d,c,b)
