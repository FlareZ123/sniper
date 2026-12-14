"""Signed exact-spin pins with a connected free parity reservoir.
Python 3 + NetworkX 3.x. An edge (u,v,t) requires endpoint bits xor t.
"""
from collections import Counter, defaultdict
import random
import networkx as nx


def deg(edges):
    d=Counter()
    for u,v,t in edges:d[u]+=1;d[v]+=1
    return d


def route(edges,S,F,groups,quotas):
    """Integral edge-disjoint pin paths with exact group endpoint quotas.
    Paths may transit free vertices. Splitting at every free visit turns
    the tail of each path into free/free trails, possibly connectors.
    """
    src=object();sink=object();gs=[object() for C in groups]
    G=nx.DiGraph();L=defaultdict(list)
    G.add_nodes_from(set(S)|set(F)|{src,sink}|set(gs))
    for i,(u,v,t) in enumerate(edges):
        if u!=v:L[u,v].append(i);L[v,u].append(i)
    for (u,v),ls in L.items():G.add_edge(u,v,capacity=len(ls))
    for u,s in S.items():G.add_edge(src,u,capacity=abs(s))
    for C,g,q in zip(groups,gs,quotas):
        for v in C:G.add_edge(v,g,capacity=len(edges)+1)
        G.add_edge(g,sink,capacity=q)
    total=sum(map(abs,S.values()));val,flow=nx.maximum_flow(G,src,sink)
    if val!=total:return None
    R=nx.DiGraph();R.add_nodes_from(set(S)|set(F)|set(gs)|{sink})
    for (u,v),ls in L.items():
        f=max(0,flow[u].get(v,0)-flow[v].get(u,0))
        if f:R.add_edge(u,v,ids=ls[:f])
    for C,g in zip(groups,gs):
        for v in C:
            if flow[v][g]:R.add_edge(v,g,ids=[None]*flow[v][g])
        if flow[g][sink]:R.add_edge(g,sink,ids=[None]*flow[g][sink])
    paths=[];used=set()
    for u in S:
        for _ in range(abs(S[u])):
            q=nx.shortest_path(R,u,sink);es=[]
            for a,b in zip(q,q[1:]):
                ls=R[a][b]['ids'];i=ls.pop()
                if i is not None:es.append(i);used.add(i)
                if not ls:R.remove_edge(a,b)
            q=q[:-2];assert q[-1] in F and len(q)==len(es)+1
            a=0
            for b in range(1,len(q)):
                if q[b] in F:
                    paths.append((q[a:b+1],es[a:b],u if a==0 else None));a=b
            assert a==len(es)
    return paths,used


def residual_trails(edges,ids,F):
    """Pair all residual incidences at pins; free incidences are endpoints."""
    L=defaultdict(list)
    for i in ids:
        u,v,t=edges[i];L[u].append((i,0));L[v].append((i,1))
    mate={};ends=[]
    for v,ls in L.items():
        if v in F:ends+=ls
        else:
            assert len(ls)%2==0
            for a,b in zip(ls[::2],ls[1::2]):mate[a]=b;mate[b]=a
    used=set();opened=[];closed=[]
    def walk(h):
        vs=[edges[h[0]][h[1]]];es=[]
        while h[0] not in used:
            i,j=h;used.add(i);es.append(i);vs.append(edges[i][1-j]);h=mate.get((i,1-j))
            if h is None:break
        return vs,es,None
    for h in ends:
        if h[0] not in used:opened.append(walk(h))
    for i in ids:
        if i not in used:closed.append(walk((i,0)))
    return opened,closed


def solve(edges,S,P):
    """Return incidence bits for exact signed pins S and free parities P.
    One connected free component: weak pin-cut bounds suffice.
    Two free components: strict pin-cut slack suffices.
    None means this route constructor did not apply, not infeasibility.
    Loopless multigraph only (the mathematical proof also handles loops).
    """
    F=set(P);d=deg(edges);V=set(d);assert V==set(S)|F and not set(S)&F
    assert F and all(u!=v for u,v,t in edges)
    Q=nx.Graph();Q.add_nodes_from(V);Q.add_edges_from((u,v) for u,v,t in edges)
    assert nx.is_connected(Q)
    groups=list(nx.connected_components(Q.subgraph(F)))
    if len(groups)>2:return None
    assert all(abs(s)<=d[v] and (d[v]+s)%2==0 for v,s in S.items())
    assert (sum((d[v]+s)//2 for v,s in S.items())+sum(P.values())-sum(t for u,v,t in edges))%2==0
    total=sum(map(abs,S.values()))
    if len(groups)==1:rt=route(edges,S,F,groups,[total])
    elif total:
        q1=sum(d[v] for v in groups[0])%2;rt=None
        for j in range(1-q1,total+1,2):
            rt=route(edges,S,F,groups,[j,total-j])
            if rt is not None:break
    else:
        # A connector can be reserved directly when there are no pin paths.
        vs=nx.shortest_path(Q,next(iter(groups[0])),next(iter(groups[1])))
        a=max(i for i,v in enumerate(vs) if v in groups[0]);b=next(i for i in range(a+1,len(vs)) if vs[i] in groups[1]);vs=vs[a:b+1]
        es=[next(i for i,(x,y,t) in enumerate(edges) if {x,y}=={u,v}) for u,v in zip(vs,vs[1:])]
        rt=([(vs,es,None)],set(es))
    if rt is None:return None
    opened,used=rt;more,closed=residual_trails(edges,[i for i in range(len(edges)) if i not in used],F);opened+=more
    # Splice closed trails at a common pin, preserving the open endpoints.
    while closed:
        found=False
        for i,(v,e,pin) in enumerate(opened):
            for j,(w,f,_) in enumerate(closed):
                C=set(v)&set(w[:-1]);
                if not C:continue
                x=next(iter(C));a=v.index(x);b=w.index(x)
                opened[i]=(v[:a]+w[b:-1]+w[:b+1]+v[a+1:],e[:a]+f[b:]+f[:b]+e[a:],pin)
                del closed[j];found=True;break
            if found:break
        assert found
    bits=[None]*len(edges)
    for vs,es,pin in opened:
        x=int(S[pin]>0) if pin is not None else 0
        for j,i in enumerate(es):
            u,v,t=edges[i];a,b=vs[j:j+2]
            assert bits[i] is None
            bits[i]=(x,x^t) if (a,b)==(u,v) else (x^t,x)
            x^=t^1
    assert all(b is not None for b in bits)
    r=Counter()
    for (u,v,t),(a,b) in zip(edges,bits):r[u]+=a;r[v]+=b
    # Toggle whole free/free trails along a spanning tree of the free graph.
    H=nx.Graph();H.add_nodes_from(F)
    for vs,es,pin in opened:
        if pin is None:H.add_edge(vs[0],vs[-1],ids=es)
    assert nx.is_connected(H)
    root=next(iter(F));q={v:(r[v]^P[v])&1 for v in F}
    for u,v in reversed(list(nx.bfs_edges(H,root))):
        if q[v]:
            for i in H[u][v]['ids']:
                a,b=bits[i];bits[i]=(a^1,b^1)
            q[u]^=1;q[v]=0
    assert q[root]==0
    r=Counter()
    for (u,v,t),(a,b) in zip(edges,bits):assert a^b==t;r[u]+=a;r[v]+=b
    assert all(2*r[v]-d[v]==s for v,s in S.items())
    assert all(r[v]%2==p for v,p in P.items())
    return bits


def star_targets(G,center):
    d=dict(G.degree());H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,v) for u,v in G.edges if (d[u]-d[v])%2==0)
    c=nx.bipartite.color(H);K=nx.node_connected_component(H,center)
    assert sum(c.values())%2==0 and all(len(C)%2==0 for C in nx.connected_components(H))
    assert sum(d[v]//2 for v in G)%2==1
    if c[center]==1:
        for v in K:c[v]^=1
    c[center]^=1
    P0={center}|set(H[center]);B={v:d[v]//2%2 for v in G}
    for s in ([2] if d[center]%2==0 else [1,-3]):
        other=-2 if s==2 else (-3 if s==1 else 1)
        S={v:(s if B[v]!=B[center] or v==center else other) for v in P0}
        if any(abs(S[v])>d[v] for v in S):continue
        P={v:c[v]^B[v] for v in G if v not in S}
        E=[(u,v,0) for u,v in G.edges]
        if nx.number_connected_components(G.subgraph(P))>2:continue
        bits=solve(E,S,P)
        if bits is None:continue
        r=Counter()
        for (u,v,t),(a,b) in zip(E,bits):r[u]+=a;r[v]+=b
        assert all((d[u]+2*r[u]-d[v]-2*r[v])%8!=0 for u,v in G.edges)
        return bits
    return None


def family(m,n,odd):
    # m,n >= 6 even. Add one connected exterior path through two stubs
    # at a distant root. The sole exterior cut has size 2.
    G=nx.cartesian_product(nx.cycle_graph(m),nx.cycle_graph(n))
    if odd:G=nx.cartesian_product(G,nx.path_graph(2));center=((0,0),0);w=((2,2),1)
    else:center=(0,0);w=(2,2)
    # Relabel to integers; preserve chosen center and attachment root.
    ids={v:i for i,v in enumerate(G)};center=ids[center];w=ids[w];G=nx.relabel_nodes(G,ids)
    k=len(G);G.add_edges_from((k+j,k+j+1) for j in range(3))
    G.add_edges_from([(w,k),(w,k+3)] if odd else [(w,k+1),(w,k+2)])
    assert star_targets(G,center) is not None
    return G.number_of_edges()


def main():
    rng=random.Random(2104113);ok=0;bad=0;attempts=0
    for _ in range(9000):
        p=rng.randrange(1,7);f=rng.randrange(1,5);V=list(range(p+f));Pset=set(range(p));F=set(V)-Pset
        # Connected reservoir tree, plus random signed edges.
        E=[(v,v+1,rng.randrange(2)) for v in range(p,p+f-1)]
        E += [(v,rng.randrange(p,p+f),rng.randrange(2)) for v in range(p)]
        E += [(*rng.sample(V,2),rng.randrange(2)) for j in range(rng.randrange(0,15))]
        d=deg(E);S={v:rng.randrange(-d[v],d[v]+1,2) for v in Pset};P={v:rng.randrange(2) for v in F}
        z=(sum((d[v]+s)//2 for v,s in S.items())+sum(P.values())+sum(t for u,v,t in E))%2;P[min(F)]^=z
        # Exhaustive pin-cut test independent of the max-flow routine.
        cut_ok=True
        for mask in range(1,1<<p):
            A={v for v in Pset if mask>>v&1}
            if sum((u in A)^(v in A) for u,v,t in E)<sum(abs(S[v]) for v in A):cut_ok=False;break
        bits=solve(E,S,P);assert (bits is not None)==cut_ok
        ok+=cut_ok;bad+=not cut_ok;attempts+=1
    two=0;two_strict_fail=0
    for _ in range(14000):
        p=rng.randrange(1,7);f1=rng.randrange(1,4);f2=rng.randrange(1,4)
        Pset=set(range(p));F1=set(range(p,p+f1));F2=set(range(p+f1,p+f1+f2));F=F1|F2;V=sorted(Pset|F)
        E=[(v,v+1,rng.randrange(2)) for C in [F1,F2] for v in sorted(C)[:-1]]
        E += [(v,rng.choice(sorted(F)),rng.randrange(2)) for v in Pset]
        E += [(rng.choice(sorted(Pset)),rng.choice(V),rng.randrange(2)) for j in range(rng.randrange(0,25))]
        E=[e for e in E if e[0]!=e[1]]
        Q=nx.Graph();Q.add_nodes_from(V);Q.add_edges_from((u,v) for u,v,t in E)
        if not nx.is_connected(Q):continue
        d=deg(E);S={v:rng.randrange(-d[v],d[v]+1,2) for v in Pset};P={v:rng.randrange(2) for v in F}
        z=(sum((d[v]+s)//2 for v,s in S.items())+sum(P.values())+sum(t for u,v,t in E))%2;P[min(F)]^=z
        strict=all(sum((u in A)^(v in A) for u,v,t in E)>sum(abs(S[v]) for v in A) for mask in range(1,1<<p) for A in [{v for v in Pset if mask>>v&1}])
        if not strict:two_strict_fail+=1;continue
        assert solve(E,S,P) is not None;two+=1
    fam=[family(m,n,odd) for m in range(6,19,2) for n in range(6,19,2) for odd in [False,True]]
    print(dict(seed=2104113,signed_cases=attempts,cut_pass=ok,cut_fail=bad,two_reservoir_strict_pass=two,two_reservoir_strict_fail=two_strict_fail,literal_families=len(fam),literal_edges=sum(fam)))

if __name__=='__main__':main()
