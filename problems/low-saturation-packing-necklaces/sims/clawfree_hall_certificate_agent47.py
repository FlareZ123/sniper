"""Constructive exact (1,1,2)-packing criterion on claw-free subcubic graphs.
Python 3.10+ and networkx 3.x. Vertices must be integers 0,...,n-1.
selection(g) returns the radius-two class, or None iff no coloring exists.
For an accepted graph, nx.bipartite.color(g.subgraph(set(g)-S)) supplies
the two radius-one classes. See the accompanying analytic proof.
"""
import itertools, random
import networkx as nx

def blocks(g):
    ts=[frozenset(c) for c in nx.enumerate_all_cliques(g) if len(c)==3]
    seen=set(); B=[]
    for t in ts:
        if t in seen:continue
        hits=[q for q in ts if q!=t and t&q]
        if not hits: B.append(('T',tuple(sorted(t))));seen.add(t)
        elif len(hits)==1 and len(t|hits[0])==4:
            q=hits[0];B.append(('D',tuple(sorted(t&q))+tuple(sorted(t^q))));seen|={t,q}
        else: raise ValueError('K4 or invalid')
    return B

def valid(g):
    return max(dict(g.degree()).values(),default=0)<=3 and all(
        any(g.has_edge(u,w) for u,w in itertools.combinations(g[v],2))
        for v in g if g.degree(v)==3)

def selection(g):
    if set(g)!=set(range(len(g))) or not valid(g):
        raise ValueError('expected indexed claw-free subcubic graph')
    if any(len(C)==4 and g.subgraph(C).number_of_edges()==6 for C in nx.connected_components(g)):
        return None
    B=blocks(g); owner={x:i for i,(_,t) in enumerate(B) for x in t}
    core=nx.MultiGraph();core.add_nodes_from(range(len(B)))
    ports={};used=set(); stubs=[]
    for i,(_,t) in enumerate(B):
        for u in t:
            for v in g[u]:
                if v in t: continue
                if frozenset((u,v)) in used:continue
                route=[u,v];used.add(frozenset((u,v)))
                while v not in owner and g.degree(v)==2:
                    w=next(w for w in g[v] if w!=route[-2]);route.append(w);used.add(frozenset((v,w)));v=w
                j=owner[v] if v in owner else len(B)+len(stubs)
                if v not in owner: stubs.append(v)
                e=core.add_edge(i,j,route=route)
                ports[i,u]=(i,j,e)
                if v in owner:ports[j,v]=(i,j,e)
    opts={};forced={};matching=nx.Graph(); full=[]
    for i,(kind,t) in enumerate(B):
        if kind=='D':
            forced[i]=t[0];continue
        opts[i]={}
        if all(g.degree(u)==3 for u in t):full.append(i)
        for u in t:
            if (i,u) not in ports:continue
            e=ports[i,u];a,b,_=e;route=core.edges[e]['route'];L=len(route)-1
            j=b if a==i else a
            if j<len(B) and L==1:continue
            shared=(L==2 and j<len(B) and B[j][0]=='T' and a!=b)
            s=('slot',*e,0 if shared else u+1)
            opts[i][u]=s
            matching.add_edge(('T',i),s)
    left={('T',i) for i in full}
    M=matching.subgraph(left|{v for v in matching if v[0]=='slot'}).copy()
    M.add_nodes_from(left)
    mate=nx.algorithms.bipartite.maximum_matching(M,top_nodes=left)
    if any(v not in mate for v in left): return None
    X=dict(forced)
    for i,(kind,t) in enumerate(B):
        if kind=='D':continue
        X[i]=next(u for u,s in opts[i].items() if s==mate['T',i]) if i in full else next(u for u in t if g.degree(u)==2)
    def residual():
        R=core.copy()
        for i,u in X.items():
            if B[i][0]=='T' and (i,u) in ports:
                e=ports[i,u]
                if R.has_edge(*e):R.remove_edge(*e)
        return R
    while True:
        R=residual();change=False
        for C in nx.connected_components(R):
            if all(R.degree(v)==2 for v in C):
                for i in C:
                    if i>=len(B) or B[i][0]!='T':continue
                    for u,s in opts[i].items():
                        if R.has_edge(*ports[i,u]):X[i]=u;change=True;break
                    if change:break
                if change:break
        if not change:break
    S=set(X.values())
    R=g.copy();R.remove_nodes_from(S)
    for C in nx.connected_components(R):
        if not nx.is_bipartite(R.subgraph(C)):
            # An odd rigid cycle is breakable exactly when it has a
            # connector of length >=4 (or is a block-free component).
            forbidden=set(S)
            for x in S:
                forbidden.update(g[x]);forbidden.update(w for v in g[x] for w in g[v])
            candidates=C-forbidden
            if not candidates:return None
            S.add(min(candidates))
    return S

def check(g,S):
    return S is not None and nx.is_bipartite(g.subgraph(set(g)-S)) and all(
        nx.shortest_path_length(g,u,v)>2 for u,v in itertools.combinations(S,2) if nx.has_path(g,u,v))

def sat(g):
    heavy={v for v in g if g.degree(v)==3 and all(g.degree(u)==3 for u in g[v])}
    return not any(u in heavy and v in heavy for u,v in g.edges())

# Independent small-instance exhaustive test: enumerate every 2-packing
# and check whether its complement is bipartite, with no core assumptions.
def brute(g):
    close={u:set(nx.single_source_shortest_path_length(g,u,cutoff=2)) for u in g}
    def go(S,remaining):
        if nx.is_bipartite(g.subgraph(set(g)-S)):return True
        while remaining:
            u=min(remaining);remaining=remaining-{u}
            if go(S|{u},remaining-close[u]):return True
        return False
    return go(set(),set(g))

if __name__=='__main__':
    c1=c2=0
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_connected(g) or not valid(g):continue
        S=selection(g);ans=brute(g)
        assert ans==(S is not None),(g.edges(),S,ans)
        if S is not None:assert check(g,S)
        c1+=1
        if sat(g):
            assert check(g,S),(g.edges(),S);c2+=1
    assert (c1,c2)==(48,38)
    print('atlas all claw-free',c1,'(3,0)',c2)
