#!/usr/bin/env python3
"""Constructive checks for the all-skeleton large-blowup WOWII40 theorem.
Dependency: networkx >= 3.2. Run python blowup_matching_agent42.py.
Checks exact witnesses, not a purported proof by finite enumeration.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
import networkx as nx


def matching_data(g, X, Y):
    X, Y = set(X), set(Y)
    mat = nx.bipartite.maximum_matching(g, top_nodes=X)
    pairs = [(x, mat[x]) for x in sorted(X) if x in mat]
    m = len(pairs)
    xidx = {x:i for i,(x,y) in enumerate(pairs)}
    yidx = {y:i for i,(x,y) in enumerate(pairs)}
    ux, uy = X-set(xidx), Y-set(yidx)
    dig = nx.DiGraph()
    dig.add_nodes_from(range(m))
    dig.add_edges_from((i,yidx[y]) for i,(x,_) in enumerate(pairs)
                       for y in g[x] if y in yidx)
    s, z = -1, -2
    ext = dig.copy()
    ext.add_nodes_from([s,z])
    ext.add_edges_from((s,yidx[y]) for x in ux for y in g[x] if y in yidx)
    ext.add_edges_from((xidx[x],z) for y in uy for x in g[y] if x in xidx)
    assert not nx.has_path(ext,s,z)
    R = nx.descendants(ext,s)
    Q = nx.ancestors(ext,z)
    assert not R&Q
    F = set(dig)-R-Q
    free = dig.subgraph(F).copy()
    cond = nx.condensation(free)
    tc = nx.transitive_closure_dag(cond)
    # Chain partition by bipartite matching on the strict poset order.
    P = nx.Graph()
    P.add_nodes_from((0,i) for i in tc)
    P.add_nodes_from((1,i) for i in tc)
    P.add_edges_from(((0,i),(1,j)) for i,j in tc.edges)
    pm = nx.bipartite.maximum_matching(P, top_nodes={(0,i) for i in tc})
    chains=[]
    for i in tc:
        if (1,i) not in pm:
            chain=[i]
            while (0,chain[-1]) in pm: chain.append(pm[(0,chain[-1])][1])
            chains.append(chain)
    ant = max(nx.antichains(tc),key=len,default=[])
    assert len(chains)==len(ant)
    assert sorted(i for chain in chains for i in chain)==sorted(tc)
    return dict(g=g,X=X,Y=Y,pairs=pairs,ux=ux,uy=uy,dig=dig,ext=ext,
                R=R,Q=Q,F=F,cond=cond,tc=tc,chains=chains,ant=ant)


def check_cover(g, t, paths):
    seen=Counter(v for path in paths for v in path)
    assert seen==Counter({v:t for v in g}), (seen,t)
    for path in paths:
        assert path
        assert all(g.has_edge(a,b) for a,b in zip(path,path[1:])),path
    # Each occurrence is assigned a distinct twin in its vertex class.


def bipartite_paths(d,t):
    g,pairs,ext=d['g'],d['pairs'],d['ext']
    assert t>=len(pairs) and t>=1
    walks=[] # [optional unmatched left, matched index walk, optional unmatched right]
    for i in sorted(d['R']):
        walk=nx.shortest_path(ext,-1,i)[1:]
        x=next(x for x in sorted(d['ux']) if g.has_edge(x,pairs[walk[0]][1]))
        walks.append([x,walk,None])
    for i in sorted(d['Q']):
        walk=nx.shortest_path(ext,i,-2)[:-1]
        y=next(y for y in sorted(d['uy']) if g.has_edge(pairs[walk[-1]][0],y))
        walks.append([None,walk,y])
    free=d['dig'].subgraph(d['F'])
    for chain in d['chains']:
        targets=[i for c in chain for i in sorted(d['cond'].nodes[c]['members'])]
        walk=[targets[0]]
        for i in targets[1:]:walk.extend(nx.shortest_path(free,walk[-1],i)[1:])
        walks.append([None,walk,None])
    count=Counter(i for _,walk,_ in walks for i in walk)
    assert all(1<=count[i]<=len(pairs) for i in range(len(pairs)))
    # Every matched pair can be repeated in place via its matching-edge loop.
    for i in range(len(pairs)):
        walk=next(w for _,w,_ in walks if i in w)
        pos=walk.index(i)
        walk[pos:pos]=[i]*(t-count[i])
    paths=[]
    for x,walk,y in walks:
        p=[] if x is None else [x]
        for i in walk:
            a,b=pairs[i];p.extend([b,a])
        if y is not None:p.append(y)
        paths.append(p)
    used=Counter(v for p in paths for v in p)
    for v in d['ux']|d['uy']:
        assert used[v]<=t
        paths.extend([[v]]*(t-used[v]))
    check_cover(g,t,paths)
    assert len(paths)==t*(len(g)-2*len(pairs))+len(d['ant'])
    return paths


def bipartite_independent(d, plus=False):
    U=set(d['R'])
    for c in d['ant']:
        for q in d['tc'].successors(c):U.update(d['cond'].nodes[q]['members'])
        if plus:U.update(d['cond'].nodes[c]['members'])
    L=d['ux']|{x for i,(x,y) in enumerate(d['pairs']) if i in U}
    R=d['uy']|{y for i,(x,y) in enumerate(d['pairs']) if i not in U}
    assert not any(d['g'].has_edge(x,y) for x in L for y in R)
    assert len(L)+len(R)==len(d['g'])-len(d['pairs'])
    return L,R


def max_bipartite(g):
    vs=list(g)
    for k in range(len(g),0,-1):
        for s in combinations(vs,k):
            h=g.subgraph(s)
            if nx.is_bipartite(h):
                c=nx.bipartite.color(h)
                return {v for v in h if c[v]==0},{v for v in h if c[v]==1}
    raise AssertionError('empty graph')


def independent_number(g):
    for k in range(len(g),0,-1):
        for I in combinations(g,k):
            if g.subgraph(I).number_of_edges()==0:return k
    return 0


def forest_certificate(g,I,J):
    assert not I&J and not g.subgraph(I).number_of_edges()
    assert all(sum(g.has_edge(x,y) for y in J)<=1 for x in I)
    assert not J or nx.is_forest(g.subgraph(J))
    # Taking every twin of I and one twin of J gives a forest.


def double_cover(g):
    B=nx.Graph()
    X={(0,v) for v in g};Y={(1,v) for v in g}
    B.add_nodes_from(X|Y)
    B.add_edges_from(((0,u),(1,v)) for u,v in g.edges)
    B.add_edges_from(((0,v),(1,u)) for u,v in g.edges)
    return matching_data(B,X,Y)


def equality_forest(g,d,X0,Y0,alpha,delta):
    B0=X0|Y0;T=set(g)-B0;w=len(d['ant'])
    options=[]
    for plus in [False,True]:
        Lt,Rt=bipartite_independent(d,plus)
        L={v for _,v in Lt};R={v for _,v in Rt}
        C=L&R;D=set(g)-(L|R)
        assert D=={v for u in C for v in g[u]} and len(C)-len(D)==delta
        assert C|D<=B0
        W=set(g)-(C|D)
        # Left extras with strict successors; right extras with weak successors.
        side=1 if plus else 0
        selected=L if plus else R
        other=R if plus else L
        candidates=[]
        for c in d['ant']:
            nodes=d['cond'].nodes[c]['members']
            choices=sorted(d['pairs'][i][side][1] for i in nodes)
            # Include an outside-B0 representative whenever possible.
            v=next((v for v in choices if v in T),choices[0])
            candidates.append(v)
        assert len(set(candidates))==w
        for i,X in enumerate([X0,Y0]):
            I=C|(W&X)
            assert len(I)==alpha
            J={v for v in candidates if (v in D and v in X)
                    or (v not in D and v not in I)}
            forest_certificate(g,I,J)
            # Outside B0 in opposite selected-copy class: no overlap with candidate leaves.
            extras=T&(other-selected)
            if extras:
                z=min(extras)
                forest_certificate(g,I,J|{z})
                J.add(z)
            options.append((I,J))
    I,J=max(options,key=lambda p:len(p[1]))
    assert 2*len(J)>=w+int(bool(T)), (len(J),w,list(g.edges))
    return I,J


def directed_matching_components(g,d):
    perm=nx.DiGraph()
    perm.add_nodes_from(g)
    perm.add_edges_from((x[1],y[1]) for x,y in d['pairs'])
    paths=[];cycles=[]
    for S in nx.weakly_connected_components(perm):
        h=perm.subgraph(S)
        start=next((v for v in S if h.in_degree(v)==0),None)
        cyc=start is None
        if cyc:start=min(S)
        seq=[start]
        while h.out_degree(seq[-1]):
            v=next(iter(h.successors(seq[-1])))
            if v==start:break
            seq.append(v)
        assert set(seq)==S
        (cycles if cyc else paths).append(seq)
    assert len(paths)==len(g)-len(d['pairs'])
    return paths,cycles


def extend_one(g,paths,base_paths,cycles,t):
    paths=[list(p) for p in paths]
    for cyc in cycles:
        v=cyc[0]
        p=next(p for p in paths if v in p)
        j=p.index(v);p[j:j]=cyc
    paths.extend(list(p) for p in base_paths)
    check_cover(g,t+1,paths)
    return paths


def test(g):
    n=len(g);alpha=independent_number(g);X0,Y0=max_bipartite(g);b=len(X0|Y0)
    d=double_cover(g);m=len(d['pairs']);delta=n-m;w=len(d['ant'])
    assert 2*alpha-b>=delta
    t=2*m
    paths=[[v for side,v in p] for p in bipartite_paths(d,m)]
    check_cover(g,t,paths)
    assert len(paths)==t*delta+w
    base,cycles=directed_matching_components(g,d)
    p1=extend_one(g,paths,base,cycles,t)
    assert len(p1)==(t+1)*delta+w
    if 2*alpha-b==delta:
        I,J=equality_forest(g,d,X0,Y0,alpha,delta)
        if b<n:
            assert t*delta+w <= 2*(t*alpha+len(J))-t*b-1
            assert (t+1)*delta+w <= 2*((t+1)*alpha+len(J))-(t+1)*b-1
        else:
            # The direct bipartite construction is sharper than the double cover.
            bd=matching_data(g,X0,Y0);z=len(bd['pairs']);bw=len(bd['ant'])
            p=bipartite_paths(bd,z)
            L,R=bipartite_independent(bd,False);I=L|R
            J={bd['pairs'][min(bd['cond'].nodes[c]['members'])][0] for c in bd['ant']}
            if not J:J={next(v for v in g if v not in I)}
            forest_certificate(g,I,J)
            assert len(I)==alpha and len(p)<=2*(z*alpha+len(J))-z*n-1
    else:
        assert 2*(t*alpha+1)-t*b-1>=t*delta+w # t>=2m >=w
        assert len(base)+len(cycles)==delta+len(cycles)
    return (nx.is_bipartite(g),2*alpha-b==delta)


def main():
    counts=Counter()
    for g in nx.graph_atlas_g():
        if len(g)>=2 and nx.is_connected(g):counts[test(g)]+=1
    print('atlas',sum(counts.values()),dict(counts))
    rng=random.Random(421204)
    counts=Counter()
    for n in range(8,12):
        for _ in range(100):
            g=nx.gnp_random_graph(n,rng.uniform(.15,.80),seed=rng)
            if nx.is_connected(g):counts[test(g)]+=1
    print('random',sum(counts.values()),dict(counts))
    print('PASS all constructed covers and forests')

if __name__=='__main__':main()
