"""Constructive signed bipartite weighting and binary odd-prime pseudoforest certificates.
Requires networkx; run directly for deterministic diagnostics.
"""
from collections import defaultdict, deque
from itertools import product
import random
import networkx as nx

def key(u,v): return frozenset((u,v))

def check_signed(g,w):
    z={v:sum(w[key(v,u)] for u in g[v]) for v in g}
    assert all(abs(t)<=2 for t in z.values())
    assert all(abs(z[u]-z[v]) in (1,2) for u,v in g.edges())
    assert all(t in (-1,0,1) for t in w.values())
    return z

def signed_bipartite(g):
    """Connected simple bipartite graph, >=3 vertices. Non-tree edges get 0."""
    assert len(g)>=3 and nx.is_connected(g) and nx.is_bipartite(g)
    a,b=map(set,nx.bipartite.sets(g)); t=nx.bfs_tree(g,next(iter(g))).to_undirected()
    w={key(u,v):0 for u,v in g.edges()}
    if len(a)%2 and len(b)%2 and all(t.degree(v)%2 for v in t):
        extra=next(((u,v) for u,v in g.edges() if not t.has_edge(u,v)),None)
        if extra is None:
            # All-odd tree: prune sibling leaves in pairs, then restore.
            q=t.copy(); history=[]; leaves={v:{u for u in q[v] if q.degree(u)==1} for v in q}
            ready=deque(v for v in q if len(leaves[v])>=2)
            while len(q)>4:
                while ready and (ready[0] not in q or len(leaves[ready[0]])<2): ready.popleft()
                assert ready
                v=ready.popleft(); x,y=leaves[v].pop(),leaves[v].pop()
                q.remove_nodes_from((x,y)); history.append((v,x,y))
                if len(leaves[v])>=2:ready.append(v)
                if q.degree(v)==1:
                    u=next(iter(q[v]));leaves[u].add(v)
                    if len(leaves[u])>=2:ready.append(u)
            c=next(v for v in q if q.degree(v)==3); x,y=list(q[c])[:2]
            w[key(c,x)]=w[key(c,y)]=1
            z={v:sum(w[key(v,u)] for u in q[v]) for v in q}
            for v,x,y in reversed(history):
                wx,wy=(1,-1) if z[v]==0 else (0,0)
                w[key(v,x)],w[key(v,y)]=wx,wy; z[x],z[y]=wx,wy
            check_signed(g,w);return w
        u,v=extra; path=nx.shortest_path(t,u,v); t.remove_edge(path[0],path[1]);t.add_edge(u,v)
        assert any(t.degree(v)%2==0 for v in t)
    special=None
    if len(a)%2 and len(b)%2:
        q=next(v for v in t if t.degree(v)%2==0)
        if q in a:a,b=b,a
        root=next(iter(t));par={root:None};order=[root]
        for v in order:
            for u in t[v]:
                if u not in par:par[u]=v;order.append(u)
        cnt={v:int(v in a) for v in t}
        for v in reversed(order[1:]):cnt[par[v]]+=cnt[v]
        def oddbranches(v):return sum((cnt[u] if par[u]==v else len(a)-cnt[v])%2 for u in t[v])
        special=next(v for v in a if oddbranches(v)>=2); targets=a-{special}
    else: targets=a if len(a)%2==0 else b
    # Unique parity subforest of the tree.
    root=next(iter(t));par={root:None};order=[root]
    for v in order:
        for u in t[v]:
            if u not in par:par[u]=v;order.append(u)
    res={v:int(v in targets) for v in t}; f=nx.Graph();f.add_nodes_from(t)
    for v in reversed(order[1:]):
        if res[v]:f.add_edge(v,par[v]);res[par[v]]^=1
    assert res[root]==0
    # Pair halfedges locally, leave target endpoints and two at special.
    mate={}; starts=[]
    for v in f:
        ns=list(f[v]);k=2 if v==special else int(v in targets)
        assert len(ns)>=k and (len(ns)-k)%2==0
        for u in ns[:k]:starts.append((v,u))
        for i in range(k,len(ns),2):
            x,y=ns[i:i+2];mate[v,x]=y;mate[v,y]=x
    # Start special paths first to give both weight +1 at special.
    starts=[vu for vu in starts if vu[0]==special]+[vu for vu in starts if vu[0]!=special]
    used=set()
    for v,u in starts:
        if key(v,u) in used:continue
        sign=1
        while True:
            e=key(v,u);assert e not in used;used.add(e);w[e]=sign
            nxt=mate.get((u,v))
            if nxt is None:break
            v,u=u,nxt;sign=-sign
    assert len(used)==f.number_of_edges()
    check_signed(g,w);return w

def rooted(g,roots):
    par={v:None for v in roots};order=list(roots)
    for v in order:
        for u in g[v]:
            if u not in par:par[u]=v;order.append(u)
    children={v:[] for v in g}
    for v in order:
        if par[v] is not None:children[par[v]].append(v)
    return children,order

def binary_odd(g,p):
    """Connected tree or unicyclic; odd prime p. None exactly for bad pure cycles."""
    assert p>=3 and len(g)>=3 and nx.is_connected(g)
    cycle=nx.cycle_basis(g)
    assert len(cycle)<=1
    C=cycle[0] if cycle else [next(v for v in g if g.degree(v)>=2)]
    if cycle and len(C)==len(g) and len(C)%4:return None
    children,order=rooted(g,C)
    w={};target={}
    roots=set(C)
    def options(v,s):
        # Sufficient constant-size residue lists; no loop over p.
        m=len(children[v]);q=g.degree(v)%p
        if m==0:return [s%p]
        if v not in roots:
            return [s,2] if q==1 else [s%p,(s+1)%p]
        if not cycle:return [2] if q==1 else [0]
        if m==1:return [s%p,(s+1)%p]
        if q!=1:return [(s+i)%p for i in range(3)]
        if p>=5:return [2,3,4]
        return [0,1,2] if s==1 else [2]
    if not cycle:
        target[C[0]]=options(C[0],0)[0]
    else:
        L=len(C); z=[not children[v] for v in C]
        r=[p==3 and len(children[v])>=2 and g.degree(v)%3==1 for v in C]
        d=nx.Graph();d.add_nodes_from(range(L));red=[]
        for i in range(L):
            if z[i] and z[(i+1)%L]:d.add_edge((i-1)%L,(i+1)%L,kind='Z')
        for i in range(L):
            if r[i]:
                e=((i-1)%L,i);red.append((i,e));d.add_edge(*e,kind='R')
        bad=None
        if not nx.is_bipartite(d):
            cc=next(c for c in nx.connected_components(d) if not nx.is_bipartite(d.subgraph(c)))
            bad,e=next((i,e) for i,e in red if e[0] in cc and e[1] in cc)
            d.remove_edge(*e);assert nx.is_bipartite(d)
        b=nx.bipartite.color(d)
        if L%2 and all(len(children[v])==1 for v in C):b={i:int(i==0) for i in range(L)}
        for i,v in enumerate(C):w[key(v,C[(i+1)%L])]=b[i]
        lists=[options(v,b[(i-1)%L]+b[i]) for i,v in enumerate(C)]
        for i,v in enumerate(C):
            if z[i]:target[v]=lists[i][0]
            elif i==bad:assert 2 in lists[i];target[v]=2
        small={i for i,v in enumerate(C) if len(children[v])==1}
        H=nx.Graph();H.add_nodes_from(small);H.add_edges_from((i,(i+1)%L) for i in small if (i+1)%L in small)
        for comp in nx.connected_components(H):
            if len(comp)==L:
                if L%2:
                    j=next(i for i in comp if set(lists[i])!=set(lists[(i-1)%L]));seq=[(j+k)%L for k in range(L)]
                    target[C[j]]=next(x for x in lists[j] if x not in lists[(j-1)%L]);seq=seq[1:]
                else:seq=list(range(L))
            else:
                j=next(i for i in comp if H.degree(i)<=1);seq=list(nx.dfs_preorder_nodes(H,j))
            for i in seq:
                v=C[i];avoid={target[C[j]] for j in H[i] if C[j] in target}
                target[v]=next(x for x in lists[i] if x not in avoid)
        for i,v in enumerate(C):
            if v in target:continue
            assert len(lists[i])>=3
            avoid={target[u] for u in (C[(i-1)%L],C[(i+1)%L]) if u in target and g.degree(u)%p==g.degree(v)%p}
            target[v]=next(x for x in lists[i] if x not in avoid)
    # Extend all branches; the child profile is computed before its parent edge constraint.
    for v in order:
        if v not in target:
            par=next(u for u in g[v] if key(v,u) in w)
            s=w[key(v,par)];a=options(v,s)
            target[v]=next(x for x in a if g.degree(v)%p!=g.degree(par)%p or x!=target[par])
        s=sum(w[key(v,u)] for u in g[v] if key(v,u) in w)
        x=target[v];fixed=[];free=[]
        for u in children[v]:
            if not children[u] and g.degree(v)%p==1 and x in (0,1):fixed.append((u,1-x))
            else:free.append(u)
        L=sum(b for _,b in fixed);need=(x-s-L)%p
        assert need<=len(free)
        for u,b in fixed:w[key(v,u)]=b
        for j,u in enumerate(free):w[key(v,u)]=int(j<need)
        for u in children[v]:
            if children[u]:assert len(options(u,w[key(u,v)]))>=2
    counts={v:sum(w[key(v,u)] for u in g[v]) for v in g}
    assert all(g.degree(u)%p!=g.degree(v)%p or counts[u]%p!=counts[v]%p for u,v in g.edges())
    return w

def exhaustive_binary(g,p):
    es=list(g.edges()); rows=[]
    for u,v in es:
        if g.degree(u)%p!=g.degree(v)%p:continue
        rows.append([(i,int(u in e)-int(v in e)) for i,e in enumerate(es) if (u in e)!=(v in e)])
    return any(all(sum(x[i]*s for i,s in row)%p for row in rows) for x in ((0,)+tail for tail in product((0,1),repeat=len(es)-1)))

if __name__=='__main__':
    rng=random.Random(62); signed=tree=uni=exact=0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_connected(g):continue
        if nx.is_bipartite(g):signed_bipartite(g);signed+=1
        if g.number_of_edges() not in (len(g)-1,len(g)):continue
        for p in (3,5,7,11):
            z=binary_odd(g,p);assert (z is not None)==exhaustive_binary(g,p);exact+=1
    for n in range(3,14):
        for g in nx.nonisomorphic_trees(n):
            signed_bipartite(g);signed+=1
            for p in (3,5,7):binary_odd(g,p);tree+=1
            pairs=[(u,v) for u in g for v in g if u<v and not g.has_edge(u,v)]
            if pairs:
                u,v=rng.choice(pairs);g.add_edge(u,v)
                for p in (3,5,7):binary_odd(g,p);uni+=1
                if nx.is_bipartite(g):signed_bipartite(g);signed+=1
    for n in range(3,101):
        for _ in range(10):
            a=rng.randrange(1,n);g=nx.bipartite.random_graph(a,n-a,rng.uniform(.05,1),seed=rng.randrange(1<<32))
            if nx.is_connected(g):signed_bipartite(g);signed+=1
    for _ in range(500):
        n=rng.randrange(4,101);g=nx.random_labeled_tree(n,seed=rng.randrange(1<<32));signed_bipartite(g);signed+=1
        u,v=rng.choice(list(nx.non_edges(g)));g.add_edge(u,v)
        for p in (3,5,7,11,13):binary_odd(g,p);uni+=1
    print(f'PASS signed={signed}, odd-tree-primes={tree}, odd-unicyclic-primes={uni}, exhaustive={exact}')
