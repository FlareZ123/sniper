"""Four simultaneous colors on subquartic graphs with interior high-degree graph a matching.
Requires networkx and independent_degree4_palette.py (same directory).
"""
from collections import defaultdict
from itertools import combinations
from random import Random
import networkx as nx
from independent_degree4_palette import robust_palette, verify_robust


def boundary_admissible(G):
    if max(dict(G.degree()).values(),default=0)>4:return False
    if any(len(C)==2 for C in nx.connected_components(G)):return False
    H={v for v in G if G.degree(v)==4}
    A={v for v in H if all(u in H for u in G[v])}
    return all(sum(u in A for u in G[v])<=1 for v in A)


def saturate_interior(G,A,B,rng=None):
    """P3 packing in A-B edges saturating A, by alternating leaf exchange."""
    from collections import deque
    P=[]
    while True:
        used={v:i for i,p in enumerate(P) for v in p}
        unseen=[a for a in A if a not in used]
        if not unseen:return P
        root=unseen[0];Q=deque([root]);prev={root:None};seen_centers=set();goal=None
        while Q and goal is None:
            a=Q.popleft();nb=[b for b in G[a] if b in B]
            assert len(nb)>=3
            free=[b for b in nb if b not in used]
            if len(free)>=2:goal=(a,'free',free[:2]);break
            for b in nb:
                if b not in used:continue
                i=used[b];p=P[i]
                if p[1]!=b:
                    goal=(a,'endpoint',(i,b));break
                if i in seen_centers:continue
                seen_centers.add(i)
                for c in (p[0],p[2]):
                    if c not in prev:prev[c]=(a,i);Q.append(c)
        assert goal is not None, (list(G.edges),A,B,P,root,prev)
        a,kind,info=goal;chain=[];z=a
        while prev[z] is not None:
            w,i=prev[z];chain.append((w,i,z));z=w
        for w,i,z in reversed(chain):
            x,b,y=P[i]
            if x==z:P[i]=(w,b,y)
            else:assert y==z;P[i]=(x,b,w)
        if kind=='free':P.append((info[0],a,info[1]))
        else:
            i,b=info;old=P[i];P[i]=(a,b,old[1])
        assert len({v for p in P for v in p})==3*len(P)
        assert all(G.has_edge(x,y) and G.has_edge(y,z) for x,y,z in P)


def marker_paths(G, rng=None, initial=None):
    """Return vertex-disjoint P3s with the certified residual property."""
    assert max(dict(G.degree()).values(),default=0)<=4
    assert all(len(C)!=2 for C in nx.connected_components(G))
    H={v for v in G if G.degree(v)==4}; L=set(G)-H
    A={v for v in H if all(u in H for u in G[v])}
    if initial is None:
        assert boundary_admissible(G)
        paths=saturate_interior(G,A,H-A,rng)
    else:
        paths=list(initial)
        assert all(set(p)<=H and G.has_edge(p[0],p[1]) and G.has_edge(p[1],p[2]) for p in paths)
        assert len({v for p in paths for v in p})==3*len(paths)
    U=set(H)-{v for p in paths for v in p}
    order=list(G)
    if rng:rng.shuffle(order)
    # Greedy maximal packing entirely inside the original degree-four graph.
    for v in order:
        if v not in U:continue
        nb=[w for w in G[v] if w in U]
        if rng:rng.shuffle(nb)
        if len(nb)>=2:
            a,b=nb[:2]; paths.append((a,v,b)); U.difference_update((a,v,b))
    # Every remaining high is boundary; a skipped vertex cannot gain neighbors.
    assert all(sum(w in U for w in G[v])<=1 for v in U)
    jobs=[(u,v) for u,v in G.edges if u in U and v in U]
    hdeg={v:sum(w in H for w in G[v]) for v in L}
    group={}; caps=[]; members=[]
    def add(vs,cap):
        i=len(caps);caps.append(cap);members.append(tuple(vs))
        for v in vs:assert v not in group;group[v]=i
    # Potential residual K2 conflicts of two low leaves or two low centers.
    for u,v in G.edges:
        if u not in L or v not in L:continue
        if G.degree(u)==G.degree(v)==2 and hdeg[u]==hdeg[v]==1:
            add((u,v),1)
        elif G.degree(u)==G.degree(v)==3 and hdeg[u]==hdeg[v]==2:
            add((u,v),2)
    for v in L:
        if v in group:continue
        # A low center with a pendant low leaf would leave marker gap two.
        cap=1 if G.degree(v)==3 and hdeg[v]==2 and any(G.degree(w)==1 for w in G[v]) else min(2,hdeg[v])
        add((v,),cap)
    # Every group's total high incidence is at most twice its capacity.
    assert all(sum(hdeg[v] for v in vs)<=2*cap for vs,cap in zip(members,caps))
    net=nx.DiGraph(); src=('s',);sink=('t',);net.add_nodes_from((src,sink))
    options={}
    for j,(u,v) in enumerate(jobs):
        net.add_edge(src,('j',j),capacity=1)
        opts=defaultdict(list)
        for a,b in ((u,v),(v,u)):
            for w in G[a]:
                if w in L:opts[group[w]].append((b,a,w))
        assert sum(map(len,opts.values()))>=2
        for i,ls in opts.items():
            net.add_edge(('j',j),('r',i),capacity=1);options[j,i]=ls
    for i,cap in enumerate(caps):net.add_edge(('r',i),sink,capacity=cap)
    val,fl=nx.maximum_flow(net,src,sink)
    assert val==len(jobs)
    assigned=defaultdict(list)
    for j in range(len(jobs)):
        i=next(i for (_,i),f in fl[('j',j)].items() if f)
        opts=options[j,i]
        if rng:triple=rng.choice(opts)
        else:triple=opts[0]
        assigned[triple[2]].append(triple)
    for w,ls in assigned.items():
        assert len(ls)<=2
        if len(ls)==1:paths.append(ls[0])
        else:paths.append((ls[0][1],w,ls[1][1]))
    assert len({v for path in paths for v in path})==3*len(paths)
    R=G.copy();d={v:0 for v in G}
    for a,b,c in paths:
        R.remove_edge(a,b);R.remove_edge(b,c)
        d[a]+=1;d[b]+=2;d[c]+=1
    assert all(not(R.degree(u)==R.degree(v)==4) for u,v in R.edges)
    for u,v in R.edges:
        if R.degree(u)==R.degree(v)==1:
            assert abs(d[u]-d[v])==1,(list(G.edges),paths,(u,v))
    return paths,R,d


def palette4(G,rng=None,initial=None):
    paths,R,d=marker_paths(G,rng,initial); colors={}
    for a,b,c in paths:
        colors[frozenset((a,b))]=4;colors[frozenset((b,c))]=4
    for vs in nx.connected_components(R):
        if len(vs)==1:continue
        if len(vs)==2:
            colors[frozenset(vs)]=1
        else:colors.update(robust_palette(R.subgraph(vs).copy(),rng))
    from math import gcd
    cnt={v:[0]*4 for v in G}
    for u,v in G.edges:
        c=colors[frozenset((u,v))];cnt[u][c-1]+=1;cnt[v][c-1]+=1
    assert len(colors)==G.number_of_edges()
    assert all(gcd(*(a-b for a,b in zip(cnt[u],cnt[v])))==1 for u,v in G.edges)
    return colors


def random_graph(rng,n):
    G=nx.Graph();G.add_nodes_from(range(n))
    for v in range(1,n):
        opts=[w for w in range(v) if G.degree(w)<4];rng.shuffle(opts)
        for u in opts:
            G.add_edge(u,v)
            if boundary_admissible(G) or v==1:break
            G.remove_edge(u,v)
        else:raise AssertionError("no tree extension")
    es=list(combinations(G,2));rng.shuffle(es)
    for u,v in es:
        if G.has_edge(u,v) or G.degree(u)>=4 or G.degree(v)>=4:continue
        if rng.random()<.6:
            G.add_edge(u,v)
            if not boundary_admissible(G):G.remove_edge(u,v)
    assert boundary_admissible(G)
    return G


def high_graph_with_low(rng,n):
    # Cubic high-degree core (arbitrary connected or disconnected), one
    # extra low incidence at each high. Partition core vertices into groups
    # of 1, 2, 3 to realize shared low vertices, with optional low-low edges.
    G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32));vs=list(G);rng.shuffle(vs)
    i=n;low=[]
    while vs:
        k=min(len(vs),rng.choice((1,2,2,3)))
        group=vs[:k];vs=vs[k:];G.add_node(i);low.append(i)
        G.add_edges_from((i,v) for v in group);i+=1
    rng.shuffle(low)
    for a,b in zip(low[::2],low[1::2]):
        if G.degree(a)<3 and G.degree(b)<3 and rng.random()<.7:G.add_edge(a,b)
    assert boundary_admissible(G)
    return G


def interior_matching_graph(rng,n):
    # 3-regular simple bipartite high graph, plus a matching in A.
    # Every A vertex is interior and the interior induced graph is a matching.
    assert n>=4 and n%2==0
    G=nx.Graph();A=list(range(n));B=list(range(n,2*n));G.add_nodes_from(A+B)
    for i in range(n):
        for j in (0,1,2):G.add_edge(i,n+(i+j)%n)
    for _ in range(10*n):
        (a,b),(c,d)=rng.sample(list(G.edges),2)
        if a>=n:a,b=b,a
        if c>=n:c,d=d,c
        if a!=c and b!=d and not G.has_edge(a,d) and not G.has_edge(c,b):
            G.remove_edge(a,b);G.remove_edge(c,d);G.add_edge(a,d);G.add_edge(c,b)
    rng.shuffle(A)
    for a,c in zip(A[::2],A[1::2]):G.add_edge(a,c)
    rng.shuffle(B);i=2*n
    while B:
        k=min(len(B),rng.choice((1,2,3)));group=B[:k];B=B[k:]
        G.add_edges_from((i,b) for b in group);i+=1
    assert boundary_admissible(G)
    return G


def test():
    rng=Random(341209);n=ne=hi=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or not boundary_admissible(G):continue
        palette4(G,rng);n+=1;ne+=G.number_of_edges();hi+=any(G.degree(u)==G.degree(v)==4 for u,v in G.edges)
    print('atlas',n,'edges',ne,'adjacent high',hi,flush=True)
    n=ne=0
    for k in range(8,51):
        for _ in range(12):
            G=random_graph(rng,k);palette4(G,rng);n+=1;ne+=G.number_of_edges()
    print('random',n,'edges',ne,flush=True)
    n=ne=0
    for k in range(4,51,2):
        for _ in range(20):
            G=high_graph_with_low(rng,k);palette4(G,rng);n+=1;ne+=G.number_of_edges()
    print('cubic high core',n,'edges',ne,flush=True)
    n=ne=0
    for k in range(4,31,2):
        for _ in range(20):
            G=interior_matching_graph(rng,k);palette4(G,rng);n+=1;ne+=G.number_of_edges()
    print('interior matching core',n,'edges',ne,flush=True)

if __name__=='__main__':test()
