#!/usr/bin/env python3
"""Exact finite-field diagnostic for the net-free symbolic-square theorem.
Tests monomial-coordinate row spaces directly (not via block lemma), and
constructs the block peeling of arbitrary random ordinary-square annihilators.
Only Python 3, numpy, networkx required. All ranks computed modulo primes.
"""
from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement, product
from random import Random
import networkx as nx
import numpy as np

rng = Random(7205)
stats = Counter()


def maskset(xs):
    return sum(1 << x for x in xs)


def masks(n, k):
    return [maskset(c) for c in combinations(range(n), k)]


def component_masks(G, omit=None):
    return [maskset(C) for C in nx.connected_components(G.subgraph(set(G) - ({omit} if omit is not None else set())))]


def rank_rows(rows, n, p, kernel=False):
    """Row echelon, with optional uniformly random element of right kernel."""
    if p == 2:
        basis = {}
        for row in rows:
            if not isinstance(row, int):
                row = sum(1 << i for i,v in enumerate(row) if v % 2)
            while row:
                i = row.bit_length() - 1
                if i not in basis:
                    basis[i] = row
                    break
                row ^= basis[i]
        if not kernel:
            return len(basis)
        z = 0
        for i in range(n):
            v = ((basis[i] & z).bit_count() & 1) if i in basis else rng.randrange(2)
            z |= v << i
        return len(basis), [(z >> i) & 1 for i in range(n)]
    basis = {}
    for row in rows:
        a = np.array(row, dtype=np.int64) % p
        while np.any(a):
            i = int(np.flatnonzero(a)[-1])
            if i not in basis:
                a = a * pow(int(a[i]), -1, p) % p
                basis[i] = a
                break
            a = (a - a[i] * basis[i]) % p
    if not kernel:
        return len(basis)
    z = np.zeros(n, dtype=np.int64)
    for i in range(n):
        z[i] = (-np.dot(basis[i], z)) % p if i in basis else rng.randrange(p)
    return len(basis), list(map(int,z))


def row_from_terms(terms, n, p):
    if p == 2:
        row = 0
        for i,c in terms:
            if c % 2: row ^= 1 << i
        return row
    row = [0]*n
    for i,c in terms: row[i] = (row[i]+c)%p
    return row


def multiaffine_rows(G, k, p):
    n = len(G)
    S = masks(n,k)
    ind = {s:i for i,s in enumerate(S)}
    N = len(S)
    def ordinary():
        for (u,v),(x,y) in combinations(G.edges,2):
            if len({u,v,x,y}) != 4: continue
            W = set(range(n))-{u,v,x,y}
            if not 0 <= k-2 <= len(W): continue
            for b in combinations(W,k-2):
                a = maskset(b)
                terms = [(ind[a|(1<<i)|(1<<j)],c) for i,ci in ((u,1),(v,-1))
                         for j,cj in ((x,1),(y,-1)) for c in (ci*cj,)]
                yield row_from_terms(terms,N,p)
    def differential():
        C = component_masks(G)
        groups = defaultdict(list)
        for i,s in enumerate(S): groups[tuple((s&c).bit_count() for c in C)].append((i,1))
        for terms in groups.values(): yield row_from_terms(terms,N,p)
        for v in G:
            C = component_masks(G,v)
            groups = defaultdict(list)
            for i,s in enumerate(S):
                groups[((s>>v)&1,)+tuple((s&c).bit_count() for c in C)].append((i,1))
            for terms in groups.values(): yield row_from_terms(terms,N,p)
    return S, ordinary(), differential()


def net_free(G):
    for W in combinations(G,6):
        H = G.subgraph(W)
        if sorted(dict(H.degree()).values()) != [1,1,1,3,3,3]: continue
        core = {v for v in H if H.degree(v)==3}
        if H.subgraph(core).number_of_edges()==3 and all(sum(v in core for v in H[u])==1 for u in set(H)-core):
            return False
    return True


def bad_triangles(G):
    cuts = set(nx.articulation_points(G))
    return [set(B) for B in nx.biconnected_components(G) if len(B)==3 and set(B)<=cuts]


def symmetric(S, f, W):
    groups={}
    for s,a in zip(S,f):
        key=(s&~W,(s&W).bit_count())
        if key in groups and groups[key]!=a: return False
        groups[key]=a
    return True


def peel(G, k, p, S, f):
    """Construct endpoint potentials independently by state-graph traversal."""
    n=len(G)
    if n<=1 or not 0<k<n: return
    blocks=[set(B) for B in nx.biconnected_components(G)]
    cuts=set(nx.articulation_points(G))
    T=nx.Graph();T.add_nodes_from(('B',i) for i in range(len(blocks)))
    for i,B in enumerate(blocks):
        for v in B&cuts:T.add_edge(('B',i),('v',v))
    root=('B',rng.randrange(len(blocks)))
    parent={v:u for u,v in nx.bfs_edges(T,root)}
    order=[node[1] for node in nx.dfs_postorder_nodes(T,root) if node[0]=='B']
    processed={}
    ind={s:i for i,s in enumerate(S)}
    for i in order:
        B=blocks[i];v0=parent[('B',i)][1] if ('B',i) in parent else None
        bmask=maskset(B)
        R={};Q={};groups={};sizes={}
        for u in B:
            comps=component_masks(G,u)
            main=next(c for c in comps if c & (bmask^(1<<u)))
            assert (main & (bmask^(1<<u))) == (bmask^(1<<u))
            external=[c for c in comps if c!=main]
            R[u]=(1<<u)|sum(external)
            if u!=v0:Q[u]=R[u]
            else:
                q=1<<u
                for j,W in processed.items():
                    if parent.get(('B',j))==('v',u):q|=W
                assert q & ~R[u]==0
                Q[u]=q
            assert symmetric(S,f,Q[u]),('symmetry entry',G.edges,i,u,Q[u])
            groups[u]=[Q[u]^(1<<u)]+[c for c in external if not c&Q[u]]
            assert sum(groups[u])==(R[u]^(1<<u))
            sizes[u]=tuple(c.bit_count() for c in groups[u])
        assert sum(R.values()) == (1<<n)-1
        H=nx.Graph();H.add_nodes_from(B)
        for u,v in G.subgraph(B).edges:
            if len(B)==2 or nx.is_connected(G.subgraph(B-{u,v})):H.add_edge(u,v)
        if len(B)>2:assert nx.node_connectivity(H)>=2
        A=nx.Graph();delta={}
        for u,v in H.edges:
            for s in S:
                if not(s>>u&1) or s>>v&1: continue
                a=tuple((s&c).bit_count() for c in groups[u]);b=tuple((s&c).bit_count() for c in groups[v])
                val=(f[ind[s]]-f[ind[s^(1<<u)^(1<<v)]])%p
                x=(u,a);y=(v,b)
                if (x,y) in delta:assert delta[x,y]==val,('nonlocal gradient',G.edges,i,u,v,a,b)
                delta[x,y]=val;delta[y,x]=-val%p;A.add_edge(x,y)
        potential={}
        for C in nx.connected_components(A):
            start=next(iter(C));potential[start]=0
            for x,y in nx.bfs_edges(A,start):potential[y]=(potential[x]-delta[x,y])%p
        for x,y in A.edges:
            assert (potential[x]-potential[y])%p==delta[x,y],('state graph inconsistency',G.edges,k,p,i,x,y)
        for u in B:
            table={}
            for beta in product(*(range(c+1) for c in sizes[u][1:])):
                v=0
                for t in range(sizes[u][0]+2):
                    table[t,beta]=v
                    v=(v+potential.get((u,(t,)+beta),0))%p
            for j,s in enumerate(S):
                t=(s&Q[u]).bit_count();beta=tuple((s&c).bit_count() for c in groups[u][1:])
                f[j]=(f[j]-table[t,beta])%p
        W=0
        for u in B: W |= Q[u]
        assert symmetric(S,f,W),('block symmetry exit',G.edges,i,W)
        W0=0
        for u in B: W0 |= R[u] if u!=v0 else 1<<u
        processed[i]=W0
        assert all(symmetric(S,f,C) for C in processed.values()),('lost earlier symmetry',G.edges,i)
        stats['peeled_blocks']+=1
        stats['state_gradient_edges']+=len(A.edges)
    assert len(set(f))==1
    stats['peeling_runs']+=1


def check_multiaffine(G, p, all_k=True, do_peel=True):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G);good=not bad_triangles(G)
    ks=range(n//2+1) if all_k else [rng.randrange(n+1)]
    for k in ks:
        S,ordinary,diff=multiaffine_rows(G,k,p)
        r,f=rank_rows(ordinary,len(S),p,kernel=True)
        s=rank_rows(diff,len(S),p)
        assert r+s<=len(S)
        if good:assert r+s==len(S),('rank counterexample',G.edges,k,p,r,s,len(S))
        else:stats['bad_triangle_sectors']+=1;stats['bad_triangle_defects']+=int(r+s<len(S))
        stats['multiaffine_sectors']+=1
        stats['multiaffine_coordinates']+=len(S)
        if good and do_peel and nx.is_connected(G):peel(G,k,p,S,f)


def bounded_vectors(caps,k):
    if not caps:
        if k==0:yield ()
        return
    for a in range(max(0,k-sum(caps[1:])),min(caps[0],k)+1):
        for b in bounded_vectors(caps[1:],k-a):yield (a,)+b


def capacity_rows(G, d, k, p):
    n=len(G);S=list(bounded_vectors(d,k));ind={a:i for i,a in enumerate(S)};N=len(S)
    def ordinary():
        for (u,v),(x,y) in combinations_with_replacement(G.edges,2):
            cap=list(d)
            for i in (u,v,x,y):cap[i]-=1
            if min(cap)<0 or not 0<=k-2<=sum(cap):continue
            for b in bounded_vectors(tuple(cap),k-2):
                terms=[]
                for i,ci in ((u,1),(v,-1)):
                    for j,cj in ((x,1),(y,-1)):
                        a=list(b);a[i]+=1;a[j]+=1;terms.append((ind[tuple(a)],ci*cj))
                yield row_from_terms(terms,N,p)
    def differential():
        C=list(nx.connected_components(G));groups=defaultdict(list)
        for i,a in enumerate(S):groups[tuple(sum(a[v] for v in c) for c in C)].append((i,1))
        for terms in groups.values():yield row_from_terms(terms,N,p)
        for v in G:
            if d[v]==0:continue
            H=G.subgraph(set(G)-({v} if d[v]==1 else set()));C=list(nx.connected_components(H))
            for y in (0,1):
                groups=defaultdict(list)
                for i,a in enumerate(S):
                    coef=a[v] if y else d[v]-a[v]
                    if not coef%p:continue
                    b=list(a);b[v]-=y
                    groups[tuple(sum(b[w] for w in c) for c in C)].append((i,coef))
                for terms in groups.values():yield row_from_terms(terms,N,p)
    return S,ordinary(),differential()


def check_capacity(G,d,k,p):
    S,ordinary,diff=capacity_rows(G,d,k,p)
    a=rank_rows(ordinary,len(S),p);b=rank_rows(diff,len(S),p)
    assert a+b<=len(S)
    if net_free(G):assert a+b==len(S),('capacity counterexample',G.edges,d,k,p,a,b,len(S))
    stats['capacity_sectors']+=1;stats['capacity_coordinates']+=len(S)


def block_tree_graph(n):
    G=nx.Graph();G.add_node(0)
    while len(G)<n:
        u=rng.choice(list(G));s=min(rng.randint(1,5),n-len(G));V=[u]+list(range(len(G),len(G)+s))
        if s==1:G.add_edge(*V)
        else:
            G.add_edges_from(zip(V,V[1:]+V[:1]));G.add_edges_from((x,y) for x,y in combinations(V,2) if rng.random()<0.20)
    return G


def main():
    for G in nx.graph_atlas_g():
        n=len(G)
        if n==0:continue
        assert not bad_triangles(G) or not net_free(G)
        for p in (2,3,5):check_multiaffine(G,p,all_k=True)
        stats['atlas_graphs']+=1
    print('atlas PASS',dict(stats),flush=True)
    for trial in range(120):
        n=rng.randrange(8,13);G=block_tree_graph(n)
        check_multiaffine(G,rng.choice((2,3,5,7)),all_k=False)
        stats['random_block_graphs']+=1
    print('blocks PASS',dict(stats),flush=True)
    atlas=[G for G in nx.graph_atlas_g() if 2<=len(G)<=6 and net_free(G)]
    for trial in range(240):
        G=rng.choice(atlas);n=len(G);p=rng.choice((2,3,5,7));d=[1]*n
        for _ in range(rng.randrange(1,6)):d[rng.randrange(n)]+=1
        k=rng.randrange(sum(d)+1);check_capacity(G,tuple(d),k,p)
    N=nx.Graph([(0,1),(1,2),(2,0),(0,3),(1,4),(2,5)])
    for p in (2,3,5,7):
        S,ordinary,diff=multiaffine_rows(N,3,p)
        assert rank_rows(ordinary,len(S),p)+rank_rows(diff,len(S),p)<len(S)
        stats['net_field_witnesses']+=1
    print('PASS',dict(stats),flush=True)

if __name__=='__main__':main()
