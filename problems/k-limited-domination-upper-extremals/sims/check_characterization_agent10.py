"""Exact graph atlas validation (NetworkX), independent of proof."""
import itertools as it
import networkx as nx

def masks(g):
    g=nx.convert_node_labels_to_integers(g)
    return [sum(1<<j for j in g[i]) for i in g]

def feasible(a,w,k):
    d=((1<<len(a))-1)^w
    return all((a[i]&d)!=0 if w>>i&1 else (a[i]&w).bit_count()<=k for i in range(len(a)))

def closure(a,w,k):
    while True:
        v=w
        for i,b in enumerate(a):
            if not (w>>i&1) and (b&w).bit_count()>k:v|=1<<i
        if v==w:return w
        w=v

def seedtest(g,k):
    a=masks(g)
    return not any(feasible(a,closure(a,sum(1<<j for j in s),k),k) for s in it.combinations(range(len(a)),k+1))

def classify(g,k):
    n=len(g); deg=dict(g.degree())
    if min(deg.values())>k:return seedtest(g,k)
    U={v for v in g if deg[v]==n-1};t=len(U)
    if not t:return False
    if t>=k:return True
    ell=k-t
    h=g.subgraph(set(g)-U)
    comps=[h.subgraph(c) for c in nx.connected_components(h) if len(c)>1]
    high=[c for c in comps if max(dict(c.degree()).values())>ell]
    if high:return len(comps)==1 and classify(high[0],ell)
    if sum(map(len,comps))>2*ell:return False
    def leaves(c):
        a=masks(c);return max(w.bit_count() for w in range(1<<len(a)) if feasible(a,w,ell))
    return sum(map(leaves,comps))<=ell

def witness(g,k):
    V=set(g);x=next(v for v in g if g.degree(v)>k);v=next(v for v in g if g.degree(v)<=k)
    f=nx.complement(g)
    W={v}|(set(g[v])-{x})
    if x in g[v]:W.add(next(iter(f[x])))
    def dom(W):return all(set(f[z])&W for z in V-W)
    for t in list(W):
        if dom(W-{t}):W.remove(t)
    assert dom(W) and x not in W and len(W)<=k+1
    R=V-W
    bad=[w for w in W if not set(g[w])&R]
    if bad:
        w=bad[0]; S=W-{w}; B={y for y in R-{x} if set(g[y])&R}; I=R-{x}-B
        assert S and B and all(g.has_edge(y,z) for y,z in it.combinations(W,2))
        pair=next(((y,t) for y in B for t in S if not g.has_edge(y,t)),None)
        if pair:
            y,t=pair;W=(W-{t})|{y}
        else:
            A={y:set(g[y])&S for y in I}
            assert all(A.values())
            inc=next(((y,z) for y,z in it.combinations(I,2) if A[y]-A[z] and A[z]-A[y]),None)
            if inc:
                y,z=inc;t=next(iter(A[z]-A[y]));u=next(iter(A[y]-A[z]));W=(W-{t,u})|{y,z}
            else:
                t=next(iter(set.intersection(S,*A.values())));assert not g.has_edge(t,x);W=(W-{t})|{x};x=t
    assert dom(W) and x not in W and g.degree(x)>k
    assert all(set(g[w])&(V-W) for w in W)
    protected={next(iter(set(g[w])-W)) for w in W if w not in g[x]}
    add=set(g[x])-W-protected
    assert len(add)>=k+1-len(W)
    W|=set(sorted(add)[:k+1-len(W)])
    assert len(W)==k+1 and all(set(g[w])&(V-W) for w in W) and all(len(set(g[z])&W)<=k for z in V-W)

if __name__=='__main__':
    total=low=extremal=constructive=0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_connected(g):continue
        a=masks(g);degs=[x.bit_count() for x in a]
        for k in range(1,max(degs)):
            total+=1
            actual=max(w.bit_count() for w in range(1<<len(a)) if feasible(a,w,k))==k
            assert classify(g,k)==actual,(g.edges(),k)
            extremal+=actual
            if min(degs)<=k:
                low+=1
                if max(degs)<len(g)-1:
                    witness(g,k);constructive+=1
    print(dict(total=total,low=low,extremal=extremal,constructive=constructive))
