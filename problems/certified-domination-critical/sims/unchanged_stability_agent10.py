#!/usr/bin/env python3
"""Direct checks for original-graph unchanged-stability certificates.
Requires networkx; --milp additionally requires numpy and scipy.
"""
import argparse
import itertools
import random
from collections import Counter
import networkx as nx


def cert_data(g):
    n = len(g)
    adj = [sum(1 << u for u in g[v]) for v in range(n)]
    full = (1 << n) - 1
    def valid(d):
        b = full ^ d
        return all((adj[v] & b).bit_count() != 1 if d >> v & 1
                   else bool(adj[v] & d) for v in range(n))
    k = n + 1
    sets = []
    for d in range(1 << n):
        s = d.bit_count()
        if s <= k + 1 and valid(d):
            if s < k:
                k = s
                sets = [x for x in sets if x.bit_count() <= k + 1]
            sets.append(d)
    return k, [d for d in sets if d.bit_count() == k], [d for d in sets if d.bit_count() == k+1], adj


def value(g):
    return cert_data(nx.convert_node_labels_to_integers(g))[0]


def residual(g):
    L = {v for v in g if g.degree(v) == 1}
    S = {v for v in g if set(g[v]) & L}
    W = {s for s in S if len(set(g[s]) & L) == 1}
    R = set(g) - S - L
    F = {w: set(g[w]) & R for w in W}
    U = {v for v in R if not set(g[v]) & S}
    def mark(w, X):
        return int(w in W and F[w] <= X)
    T = []
    rr = sorted(R)
    for bits in range(1 << len(rr)):
        X = {v for i, v in enumerate(rr) if bits >> i & 1}
        if all((set(g[v]) | {v}) & X for v in U):
            T.append((X, len(X) + sum(mark(w, X) for w in W)))
    m = min(f for X, f in T)
    return L,S,W,R,F,T,m,mark


def leaf_drop(g,l,res):
    L,S,W,R,F,T,m,p = res
    s = next(iter(g[l]))
    t = len(set(g[s]) & L)
    if t >= 3: return 0
    if t == 2:
        if len(g) == 3: return -1
        return m-min(f+int((set(g[s]) & R) <= X) for X,f in T)
    if g.degree(s) == 2:
        v = next(u for u in g[s] if u != l)
        if v in S: return 2+max(m-f+p(v,X) for X,f in T)
        return max(2+m-f-int((set(g[v]) & R) <= X) for X,f in T if v in X)
    S0 = S-{s}
    U0 = {v for v in R if not set(g[v]) & S0}
    Q = W & set(g[s])
    A = max(m-f+p(s,X) for X,f in T)
    B = max((1+m-f+p(s,X)+sum(p(w,X) for w in Q) for X,f in T
             if all((set(g[v])|{v}) & X for v in U0) and set(g[s]) & (S0|X)),default=-len(g))
    return max(A,B)


def check(g, counts):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    if n < 3 or not nx.is_connected(g): return
    k, mins, near, a = cert_data(g)
    full = (1 << n)-1
    res = residual(g)
    assert k == len(res[1])+res[-2]
    for v in g:
        h=g.copy();h.remove_node(v);cv=value(h)
        leaves=[u for u in g[v] if g.degree(u)==1]
        if g.degree(v)==1:
            assert leaf_drop(g,v,res)==k-cv
            counts['leaf']+=1
        elif not leaves:
            def witness(D):
                return D>>v&1 and not (a[v]&D) and all(a[u]&(D^(1<<v)) for u in g[v])
            down=any(witness(D) for D in mins)
            survive=any(not D>>v&1 and all((a[u]&(full^D)).bit_count()!=2
                        for u in g[v] if D>>u&1) for D in mins)
            equal=not down and (survive or any(witness(D) for D in near))
            assert down==(cv<k) and equal==(cv==k),(g.edges(),v,k,cv)
            counts['residual']+=1
        elif len(leaves)==1:
            l=leaves[0]
            down=any(D>>l&1 for D in mins)
            survive=any(not D>>l&1 and all(D>>u&1 or a[u]&(D^(1<<v))
                        for u in g[v] if u!=l) for D in mins)
            nxt=any(D>>l&1 and not (a[v]&(full^D)) for D in near)
            assert down==(cv<k) and (not down and (survive or nxt))==(cv==k)
            counts['weak']+=1
        else:
            assert cv>=k+len(leaves)-1
            counts['strong']+=1
    for u,v in g.edges():
        h=g.copy();h.remove_edge(u,v);ce=value(h)
        if g.degree(u)==1 or g.degree(v)==1:
            l=u if g.degree(u)==1 else v
            assert ce==k+1-leaf_drop(g,l,res)
            counts['pendant']+=1
            continue
        def survive(D):
            if (D>>u&1)==(D>>v&1): return True
            d,b=(u,v) if D>>u&1 else (v,u)
            return (a[d]&(full^D)).bit_count()>=3 and (a[b]&D).bit_count()>=2
        assert ce>=k and any(survive(D) for D in mins)==(ce==k)
        counts['nonpendant']+=1
    counts['graphs']+=1


def covers(J):
    V=list(J)
    for size in range(len(V)+1):
        out=[set(X) for X in itertools.combinations(V,size) if all(u in X or v in X for u,v in J.edges())]
        if out:return size,out


def construction(J,p=None):
    """Two independent hubs; p=None uses one clone per vertex, else two except p."""
    G=nx.Graph(); hubs=[('h',i) for i in range(2)]
    private=[('z',i) for i in range(len(J)+3)]
    clones={v:[('c',v,i) for i in range(1 if p is None or v==p else 2)] for v in J}
    G.add_edges_from((h,z) for h in hubs for z in private)
    G.add_edges_from((h,c) for h in hubs for cs in clones.values() for c in cs)
    edges={}
    for i,(u,v) in enumerate(J.edges()):
        E=[('e',i,j) for j in range(3)];edges[(u,v)]=E
        G.add_edges_from((x,c) for x in E for c in clones[u]+clones[v])
    return G,hubs,private,clones,edges


def milp_value(g):
    import numpy as np
    from scipy.optimize import Bounds, LinearConstraint, milp
    from scipy.sparse import lil_matrix
    g=nx.convert_node_labels_to_integers(g);n=len(g)
    A=lil_matrix((4*n,2*n));lo=np.full(4*n,-np.inf);hi=np.full(4*n,np.inf)
    for v in g:
        N=list(g[v]);d=len(N)
        A[4*v,v]=1
        A[4*v,N]=1;lo[4*v]=1
        A[4*v+1,v]=-1;A[4*v+1,n+v]=1;hi[4*v+1]=0
        A[4*v+2,N]=1;A[4*v+2,n+v]=2;hi[4*v+2]=d
        A[4*v+3,N]=-1;A[4*v+3,v]=d;A[4*v+3,n+v]=-d;hi[4*v+3]=0
    r=milp(np.r_[np.ones(n),np.zeros(n)],integrality=np.ones(2*n),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),lo,hi),options={'mip_rel_gap':0.0})
    assert r.success and abs(r.fun-round(r.fun))<1e-6
    D={v for v in g if r.x[v]>.5}
    assert len(D)==round(r.fun) and all(len(set(g[v])-D)!=1 if v in D else bool(set(g[v])&D) for v in g)
    return len(D)


def gadget_checks():
    count=0
    for J in [nx.path_graph(4),nx.cycle_graph(4),nx.complete_bipartite_graph(2,3)]:
        k,C=covers(J)
        G,H,Z,V,E=construction(J)
        assert milp_value(G)==1+k;count+=1
        for u,v in G.edges():
            h=G.copy();h.remove_edge(u,v)
            if u[0]=='e' or v[0]=='e':
                x,c=(u,v) if u[0]=='e' else (v,u)
                other=next(w for w in G[x] if w!=c)[1]
                expect=any(other in X for X in C)
            else: expect=True
            assert (milp_value(h)==1+k)==expect;count+=1
        for p in (0,len(J)-1):
            G,H,Z,V,E=construction(J,p)
            assert milp_value(G)==1+k;count+=1
            restricted=min(len(X) for size in range(len(J)+1) for X in itertools.combinations(J,size)
                           if p not in X and all(u in X or v in X for u,v in J.edges()))
            for v in G:
                h=G.copy();h.remove_node(v)
                assert milp_value(h)==1+(restricted if v==V[p][0] else k);count+=1
    return count


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--milp',action='store_true');args=parser.parse_args()
    counts=Counter()
    for g in nx.graph_atlas_g():check(g,counts)
    rng=random.Random(1010)
    for _ in range(100):
        n=rng.randrange(8,11);g=nx.gnp_random_graph(n,rng.uniform(.15,.8),seed=rng.randrange(2**32))
        if nx.is_connected(g):check(g,counts)
    print(dict(counts))
    if args.milp:print('direct MILP gadget comparisons:',gadget_checks())
