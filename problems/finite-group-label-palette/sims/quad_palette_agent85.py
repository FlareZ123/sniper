#!/usr/bin/env python3
"""Exact GF(2) quadratic cycle-space diagnostics for fixed {1,3} mod 8.

Requires networkx. No floating-point ranks, no solver. Author-level companion.
"""
from fractions import Fraction
from itertools import combinations
from math import comb
import random
import networkx as nx


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length() - 1
        x ^= l


def gf2rank(rows):
    pivots = {}
    for r in rows:
        while r:
            j = r.bit_length() - 1
            if j in pivots:
                r ^= pivots[j]
            else:
                pivots[j] = r
                break
    return len(pivots)


def gauss(poly, d):
    """Sum (-1)^q over all d variables, exact integer by pair elimination."""
    c, lin, raw = poly
    rows = list(raw)
    active = (1 << d) - 1
    pairs = 0
    while True:
        i = next((i for i in bits(active) if rows[i] & active), None)
        if i is None:
            break
        j = next(bits(rows[i] & active))
        active ^= (1 << i) | (1 << j)
        a, b = rows[i] & active, rows[j] & active
        a0, b0 = (lin >> i) & 1, (lin >> j) & 1
        c ^= a0 & b0
        lin ^= (b if a0 else 0) ^ (a if b0 else 0) ^ (a & b)
        for h in bits(a):
            rows[h] ^= b
        for h in bits(b):
            rows[h] ^= a
        pairs += 1
    if lin & active:
        return 0
    return (-1 if c else 1) << (active.bit_count() + pairs)


def poly_xor(p, q):
    return p[0] ^ q[0], p[1] ^ q[1], tuple(a ^ b for a,b in zip(p[2],q[2]))


def poly_eval(p, z):
    c, lin, rows = p
    return (c + (lin & z).bit_count() + sum((rows[i] & z & ((1 << i)-1)).bit_count() for i in bits(z))) & 1


def count_targets(polys, d, target):
    """Number of z with p_i(z)=target_i, by exact Fourier inversion."""
    k = len(polys)
    p = (0,0,(0,)*d)
    total = 1 << d
    # Gray-code update of the polynomial corresponding to a subset of equations.
    old = 0
    for a in range(1,1 << k):
        s = a ^ (a >> 1)
        i = (old ^ s).bit_length() - 1
        p = poly_xor(p, polys[i])
        val = gauss(p,d)
        total += -val if (s & target).bit_count() & 1 else val
        old = s
    assert total >= 0 and total % (1 << k) == 0
    return total >> k


def edge_model(g, parity):
    """Connected graph, prescribed even-total parities, spanning-tree basis."""
    assert nx.is_connected(g) and sum(parity.values()) % 2 == 0
    edges = list(g.edges())
    eid = {frozenset(e):i for i,e in enumerate(edges)}
    inc = {u:sum(1 << eid[frozenset((u,v))] for v in g[u]) for u in g}
    root = next(iter(g)); tree = nx.dfs_tree(g,root)
    rem = parity.copy(); x0 = 0
    for v in reversed(list(nx.topological_sort(tree))):
        if v != root:
            u = next(iter(tree.predecessors(v)))
            if rem[v]:
                x0 ^= 1 << eid[frozenset((u,v))]; rem[u] ^= 1
    assert rem[root] == 0
    und = tree.to_undirected()
    basis=[]
    for i,(u,v) in enumerate(edges):
        if und.has_edge(u,v): continue
        path = nx.shortest_path(und,u,v)
        z = (1 << i) ^ sum(1 << eid[frozenset(e)] for e in zip(path,path[1:]))
        basis.append(z)
    assert len(basis) == len(edges)-len(g)+1
    assert all((inc[u] & x0).bit_count()%2 == parity[u] for u in g)
    assert all(not ((z & inc[u]).bit_count()%2) for z in basis for u in g)
    return edges,inc,x0,basis


def high(g,u,inc,x):
    return ((g.degree(u)+2*(inc[u]&x).bit_count())//4)&1


def high_poly(g,u,inc,x0,basis):
    d=len(basis); c=high(g,u,inc,x0)
    lin=sum((high(g,u,inc,x0^z)^c)<<i for i,z in enumerate(basis))
    cut=[z&inc[u] for z in basis]; rows=[0]*d
    for i in range(d):
        for j in range(i):
            if (cut[i]&cut[j]).bit_count()&1:
                rows[i] ^= 1<<j; rows[j] ^= 1<<i
    return c,lin,tuple(rows)


def cut_rank(g, S):
    """Rank of the cut-dot polar form on the cycle space, via contraction."""
    S=set(S); ids={}; n=0
    for side in (S,set(g)-S):
        for comp in nx.connected_components(g.subgraph(side)):
            for u in comp: ids[u]=n
            n+=1
    lap=[0]*n; m=0
    for u,v in g.edges():
        if (u in S)==(v in S): continue
        a,b=ids[u],ids[v]; m+=1
        lap[a]^=(1<<a)|(1<<b); lap[b]^=(1<<a)|(1<<b)
    r=m-2*n+2+gf2rank(lap)
    assert r>=0 and r%2==0
    return r


def elementary_bad(g):
    H=nx.Graph(); H.add_nodes_from(g); H.add_edges_from((u,v) for u,v in g.edges() if (g.degree(u)-g.degree(v))%2==0)
    if not nx.is_bipartite(H): return None
    c=nx.bipartite.color(H)
    if any(len(C)%2 for C in nx.connected_components(H)): return None
    if sum(c.values())%2 or sum(g.degree(u)//2 for u in g)%2==0: return None
    return H,c


def literal(g,inc,x):
    w={u:(g.degree(u)+2*(inc[u]&x).bit_count())%8 for u in g}
    return all(w[u]!=w[v] for u,v in g.edges())


def defect_model(g,H,c,v):
    p={u:c[u]^(g.degree(u)//2&1)^(u==v) for u in g}
    _,inc,x0,basis=edge_model(g,p)
    hp=high_poly(g,v,inc,x0,basis)
    N=list(H[v]); polys=[poly_xor(hp,high_poly(g,u,inc,x0,basis)) for u in N]
    return N,polys,inc,x0,basis


def bound(g,v,N):
    out=Fraction(0)
    for t in range(1,len(N)+1):
        for T in combinations(N,t):
            S=set(T)|({v} if t%2 else set())
            out += Fraction(1,1 << (cut_rank(g,S)//2))
    return out


def edge_connectivity_bound(lam,k):
    """Safe upper bound on the nontrivial Fourier sum."""
    out=Fraction(0)
    for t in range(1,k+1):
        low=Fraction((lam-4)*t+2) if t%2==0 else Fraction(((lam-2)*t+lam)*(lam-2),lam)
        half=(low.numerator+2*low.denominator-1)//(2*low.denominator)
        out+=Fraction(comb(k,t),1<<half)
    return out


def blowup_example():
    # K_{4,6}, one missing edge at each right vertex; left missing degrees 3,1,1,1.
    missing=[0,0,0,1,2,3]
    g=nx.Graph()
    g.add_nodes_from(range(30))
    for i in range(4):
        for j in range(6):
            if i!=missing[j]:
                g.add_edges_from((3*i+a,12+3*j+b) for a in range(3) for b in range(3))
    return g


def main():
    rng=random.Random(851126)
    tests=0
    for d in range(9):
        for _ in range(80):
            rows=[0]*d
            for i,j in combinations(range(d),2):
                if rng.randrange(2): rows[i]^=1<<j;rows[j]^=1<<i
            p=(rng.randrange(2),rng.randrange(1<<d),tuple(rows))
            assert gauss(p,d)==sum((-1)**poly_eval(p,z) for z in range(1<<d))
            tests+=1
    graphs=polys_checked=counts_checked=0
    # Connected graph atlas through 7 vertices. Bound dimension for literal enumeration.
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_connected(g): continue
        data=elementary_bad(g)
        if data is None: continue
        H,c=data; graphs+=1
        for v in g:
            N,P,inc,x0,basis=defect_model(g,H,c,v);d=len(basis);k=len(N)
            if d>12: continue
            q=(0,0,(0,)*d)
            for a in range(1,1<<k):
                T=[N[i] for i in bits(a)]; S=set(T)|({v} if len(T)%2 else set())
                q=(0,0,(0,)*d)
                for i in bits(a): q=poly_xor(q,P[i])
                assert gf2rank(q[2])==cut_rank(g,S)
                polys_checked+=1
            literal_count=0
            for z in range(1<<d):
                x=x0
                for i in bits(z): x^=basis[i]
                vals=all(poly_eval(q,z)==1 for q in P)
                assert vals==literal(g,inc,x)
                literal_count+=vals
            assert count_targets(P,d,(1<<k)-1)==literal_count
            if bound(g,v,N)<1: assert literal_count>0
            counts_checked+=1
    g=blowup_example(); H,c=elementary_bad(g)
    assert len(g)==30 and len(g.edges())==162 and nx.edge_connectivity(g)==9 and min(dict(g.degree()).values())==9
    assert all(len(H[u])>=9 for u in g) and all(not nx.is_connected(g.subgraph(set(g)-{u}-set(H[u]))) for u in g)
    assert len(nx.bipartite.maximum_matching(H,top_nodes=set(range(12))))<len(g)
    v=12
    N,P,inc,x0,basis=defect_model(g,H,c,v)
    B=bound(g,v,N); U=edge_connectivity_bound(9,9)
    assert B<=U<1
    # Exact count and literal witness; random sampling is diagnostic, not proof.
    C=count_targets(P,len(basis),(1<<len(N))-1)
    assert C>=Fraction(1-B)*(1<<(len(basis)-len(N)))>0
    for tries in range(1,100000):
        z=rng.getrandbits(len(basis))
        if all(poly_eval(q,z)==1 for q in P):
            x=x0
            for i in bits(z): x^=basis[i]
            assert literal(g,inc,x)
            break
    else: raise AssertionError('No witness in diagnostic sample')
    print(f'PASS gauss={tests} bad_atlas_graphs={graphs} polar_ranks={polys_checked} exact_literal_counts={counts_checked}')
    print(f'blowup n={len(g)} m={len(g.edges())} cycle_dim={len(basis)} k={len(N)} bound={B} upper={U} exact_count={C} witness_tries={tries} red_mask={x:x}')

if __name__=='__main__': main()
