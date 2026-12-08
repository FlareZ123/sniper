#!/usr/bin/env python3
"""Independent exact census and extremal-family check (networkx >= 3)."""
import collections
import itertools
import math
import networkx as nx


def parameters(n, edges):
    """Use direct include/exclude independent-set recursion. Each independent
    set is visited once, with its exact open neighborhood as an integer mask.
    Count Hilbert numerator coefficients by the integer binomial transform.
    """
    adj = [0]*n
    for a,b in edges:
        adj[a] |= 1<<b
        adj[b] |= 1<<a
    universe = (1<<n)-1
    f = [0]*(n+1)
    v = n
    def visit(remaining, neighborhood, k):
        nonlocal v
        if not remaining:
            f[k] += 1
            if k<v and all((neighborhood>>a)&1 or (neighborhood>>b)&1 for a,b in edges):
                v=k
            return
        x = remaining & -remaining
        a = x.bit_length()-1
        rem = remaining ^ x
        visit(rem, neighborhood, k)
        visit(rem & ~adj[a], neighborhood | adj[a], k+1)
    visit(universe,0,0)
    alpha=max(k for k in range(n+1) if f[k])
    h=[sum(f[j]*math.comb(alpha-j,k-j)*(-1)**(k-j) for j in range(k+1)) for k in range(alpha+1)]
    d=max(k for k,c in enumerate(h) if c)
    return v,d,alpha,tuple(h)


def tree_witness(p,j):
    H=nx.star_graph(p-1)
    for i in range(p):
        H.add_edges_from([(i,p+2*i),(p+2*i,p+2*i+1)])
    for k in range(j):
        H.add_edge(p,3*p+k)
    return H


def check(g, expected_bip=False):
    n=len(g)
    v,d,a,h=parameters(n,list(g.edges()))
    delta=n-2*v
    assert 0<=delta and n<=2*delta*delta+3*delta+2, (n,v,d)
    assert v+d<=n and d<=a
    if expected_bip or nx.is_bipartite(g):
        if n>=3:
            assert 3*v<=n
        if n>=6:
            assert 2*v+d<=n+n//3-1
    return v,d,a,h


def main():
    G=nx.Graph([(0,1),(1,2),(0,3),(3,4),(1,5),(5,6),(2,7),(7,8)])
    assert check(G)==(3,5,5,(1,4,2,-4,-2,1))
    print('Literal source counterexample PASS',check(G),flush=True)
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    maxima=collections.defaultdict(int)
    for g in atlas:
        v,d,*_=check(g)
        maxima[len(g)]=max(maxima[len(g)],2*v+d)
    print('Atlas connected n=2..7:',len(atlas),'maxima',dict(maxima),flush=True)
    # The published catalogue includes all 1,044 unlabeled 7-vertex graphs.
    # Add any nonempty neighborhood of a new vertex: this covers every
    # connected 8-vertex graph up to isomorphism. Duplicates are harmless.
    c=0
    max8=0
    for g in nx.graph_atlas_g():
        if len(g)!=7: continue
        for m in range(1,128):
            gg=g.copy()
            gg.add_edges_from((7,i) for i in range(7) if m>>i&1)
            if not nx.is_connected(gg): continue
            c+=1
            v,d,*_=check(gg)
            max8=max(max8,2*v+d)
    assert c==119980 and max8==9
    print('Independent atlas 8-extension census:',c,'max',max8,flush=True)
    for n in range(2,15):
        maxobj=0
        maxv=0
        total=0
        for g in nx.nonisomorphic_trees(n):
            v,d,*_=check(g,True)
            maxobj=max(maxobj,2*v+d)
            maxv=max(maxv,v)
            total+=1
        expected=n+1 if n<6 else n+n//3-1
        assert maxobj==expected
        assert maxv==max(1,n//3)
        print('trees',n,total,maxv,maxobj,flush=True)
    for p in range(2,9):
        for j in range(3):
            G=tree_witness(p,j)
            v,d,*_=check(G,True)
            assert (v,d)==(p,2*p+j-1)
    print('21 extremal tree family cases PASS',flush=True)

if __name__=='__main__': main()
