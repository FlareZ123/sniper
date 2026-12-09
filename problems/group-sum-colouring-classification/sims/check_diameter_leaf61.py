#!/usr/bin/env python3
"""Independent exact diagnostics for diameter/leaf-budget tree detection.
Requires Python 3 and NetworkX. The analytical theorem does not depend on
these finite tests. Run with --max-order 16 (default)."""
from argparse import ArgumentParser
from functools import lru_cache
from itertools import product
from math import gcd, prod
import random
import networkx as nx


def geom(q, t):
    return sum(q**i for i in range(t))


def level_plan(D, r, E):
    """Return center B? and all minority-level counts, for radius <=r."""
    assert D >= 3 and r >= 1 and E >= 0
    q = D-1
    if r % 2:
        counts = [1]
        for i in range(r//2):
            base = D if i == 0 else q*counts[-1]
            z = min(q*base, base+E)
            E -= z-base
            counts.append(z)
        return True, counts
    z = min(D, 2+E)
    E -= z-2
    counts = [z]
    for _ in range(r//2-1):
        base = q*counts[-1]
        z = min(q*base, base+E)
        E -= z-base
        counts.append(z)
    return False, counts


def capacity(D, r, E):
    return sum(level_plan(D, r, E)[1])


def pieces(D, r):
    q = D-1
    s = r//2
    if r % 2:
        base = 1+D*geom(q, s)
        caps = [(q-1)*D*q**(2*i) for i in range(s)]
    else:
        base = 2*geom(q, s)
        caps = [q-1]+[(q-1)*D*q**(2*i-1) for i in range(1,s)]
    weights = [geom(q, len(caps)-i) for i in range(len(caps))]
    return base, list(zip(caps, weights))


def piece_capacity(D, r, E):
    total, pw = pieces(D,r)
    for c,w in pw:
        e=min(E,c)
        total+=e*w
        E-=e
    return total


def min_fuel(D, r, b):
    base, pw = pieces(D,r)
    if b<=base:
        return 0
    deficit=b-base
    spent=0
    for c,w in pw:
        if deficit<=c*w:
            return spent+(deficit+w-1)//w
        deficit-=c*w
        spent+=c
    return None


def bmin(D,j):
    return (j-2)//(D-2)+1


def min_radius(D,j):
    r,p=0,1
    while p<j:
        p*=D-1
        r+=1
    return r


@lru_cache(None)
def brute_tail(q, b, t, E):
    """All relaxed level counts and all cost allocations, not greedy."""
    if t==0:
        return b
    m=q*b
    return b+max(brute_tail(q,z,t-1,E-e)
                 for e in range(E+1)
                 for z in range(min(q*m,m+e)+1))


def brute_both(D,r,E):
    q=D-1
    s=r//2
    # A-centered: floor(r/2) B levels
    aa=0 if s==0 else max(brute_tail(q,z,s-1,E-e)
                         for e in range(E+1)
                         for z in range(min(D,2+e)+1))
    # B-centered: floor((r-1)/2) transitions
    t=(r-1)//2
    bb=1 if t==0 else 1+max(brute_tail(q,z,t-1,E-e)
                            for e in range(E+1)
                            for z in range(min(q*D,D+e)+1))
    return max(aa,bb)


def build(D,r,j,E):
    """Construct an optimal-order literal tree, keeping only needed B nodes."""
    q=D-1
    b=bmin(D,j)
    is_B, counts=level_plan(D,r,E)
    assert sum(counts)>=b
    T=nx.Graph()
    root=0
    T.add_node(root,side=int(is_B))
    B=[]
    remaining=b
    def child(v,side):
        w=len(T)
        T.add_node(w,side=side)
        T.add_edge(v,w)
        return w
    if is_B:
        current=[root]
        B.append(root)
        remaining-=1
    else:
        current=[child(root,1) for _ in range(min(remaining,counts[0]))]
        remaining-=len(current)
        B.extend(current)
    for i in range(len(counts)):
        slots=[]
        for v in current:
            slots.extend(child(v,0) for _ in range(D if v==root else q))
        if remaining==0:
            break
        want=min(remaining,counts[i+1])
        nxt=[]
        # Every available slot takes one child before any paid extra children.
        for a in range(q):
            for v in slots:
                if len(nxt)==want:
                    break
                nxt.append(child(v,1))
            if len(nxt)==want:
                break
        assert len(nxt)==want
        B.extend(nxt)
        remaining-=want
        current=nxt
    assert remaining==0 and len(B)==b
    trim=(D-2)*b+1-j
    v=B[-1]
    leaves=[w for w in T[v] if T.degree[w]==1 and T.nodes[w]['side']==0]
    assert len(leaves)>=trim
    T.remove_nodes_from(leaves[:trim])
    return T


def diameter(T):
    v=next(iter(T))
    a=max(nx.single_source_shortest_path_length(T,v).items(),key=lambda z:z[1])[0]
    return max(nx.single_source_shortest_path_length(T,a).values())


def verify(T,D,r,j,E):
    assert nx.is_tree(T)
    assert len(T)==j+2*bmin(D,j)
    sides=nx.bipartite.color(T)
    assert abs(sum(1 if s else -1 for s in sides.values()))==j
    assert max(dict(T.degree()).values())<=D
    assert diameter(T)<=2*r
    A=[v for v in T if T.nodes[v]['side']==0]
    B=[v for v in T if T.nodes[v]['side']==1]
    assert len(A)-len(B)==j
    assert all(T.degree[v]>=2 for v in B)
    leaf=sum(T.degree[v]==1 for v in T)
    surplus=sum(max(0,T.degree[v]-2) for v in A)
    assert leaf==j+1+surplus<=j+1+E
    return leaf


def brute_unlabelled(max_n, max_D=9):
    minima={}
    checked=0
    for n in range(3,max_n+1):
        for T in nx.nonisomorphic_trees(n):
            checked+=1
            D0=max(3,max(dict(T.degree()).values()))
            if D0>max_D:
                continue
            j=abs(sum(1 if s else -1 for s in nx.bipartite.color(T).values()))
            if j<2:
                continue
            r0=diameter(T)//2
            L=sum(T.degree[v]==1 for v in T)
            for D in range(D0,max_D+1):
                b=bmin(D,j)
                assert n>=j+2*b
                assert j<= (D-1)**r0
                assert L>=j+1
                assert capacity(D,r0,L-j-1)>=b
                if n==j+2*b:
                    for r in range(r0,max_n//2+1):
                        key=D,j,r
                        minima[key]=min(minima.get(key,L),L)
    tests=0
    for D in range(3,max_D+1):
        for j in range(2,max_n):
            b=bmin(D,j)
            if j+2*b>max_n:
                continue
            for r in range(1,max_n//2+1):
                E=min_fuel(D,r,b)
                predicted=None if E is None else j+1+E
                assert minima.get((D,j,r))==predicted,(D,j,r,predicted,minima.get((D,j,r)))
                tests+=1
    return checked,tests


def torsion(d,group):
    return prod(gcd(d,n) for n in group)


def ie_diff(T,H,K):
    V=list(T); edges=list(T.edges()); h=prod(H)
    assert h==prod(K)
    col=nx.bipartite.color(T)
    G=nx.Graph(); G.add_nodes_from(V)
    ans=0
    for mask in range(1<<len(edges)):
        G.remove_edges_from(list(G.edges()))
        G.add_edges_from(e for i,e in enumerate(edges) if mask>>i&1)
        components=list(nx.connected_components(G))
        g=0
        for C in components:
            g=gcd(g,abs(sum(1 if col[v] else -1 for v in C)))
        ans+=(-1)**mask.bit_count()*h**(len(components)-1)*(torsion(g,H)-torsion(g,K))
    return ans


def literal_count(T,group):
    edges=list(T.edges()); V=list(T)
    h=prod(group); labels=list(product(*(range(n) for n in group)))
    idx={v:[] for v in V}
    for i,(u,v) in enumerate(edges):
        idx[u].append(i);idx[v].append(i)
    total=0
    for lab in product(labels,repeat=len(edges)):
        w={v:tuple(sum(lab[i][a] for i in idx[v])%n for a,n in enumerate(group)) for v in V}
        total+=all(w[u]!=w[v] for u,v in edges)
    return total


def main():
    ap=ArgumentParser(); ap.add_argument('--max-order',type=int,default=16); args=ap.parse_args()
    relaxed=0
    for D in range(3,7):
        for r in range(1,6):
            for E in range(0,13):
                assert brute_both(D,r,E)==capacity(D,r,E)
                relaxed+=1
    print('relaxed exact comparisons',relaxed,'cache',brute_tail.cache_info(),flush=True)
    formulas=0
    for D in range(3,31):
        for r in range(1,17):
            base,pw=pieces(D,r)
            assert base+sum(c*w for c,w in pw)==geom(D-1,r)
            Efull=sum(c for c,w in pw)
            for E in [0,1,3,Efull//3,Efull//2,Efull,max(0,Efull-1),Efull+1]:
                assert capacity(D,r,E)==piece_capacity(D,r,E)
                formulas+=1
    print('piece/geometric comparisons',formulas,flush=True)
    rng=random.Random(6107)
    nbuild=0; maxsize=0
    for _ in range(3000):
        D=rng.randint(3,20);j=rng.randint(2,500)
        r=min_radius(D,j)+rng.randint(0,5)
        b=bmin(D,j);E=min_fuel(D,r,b)
        assert E is not None and capacity(D,r,E)>=b
        if E:
            assert capacity(D,r,E-1)<b
        T=build(D,r,j,E)
        leaf=verify(T,D,r,j,E)
        assert leaf==j+1+E
        nbuild+=1; maxsize=max(maxsize,len(T))
    print('literal optimal trees',nbuild,'max order',maxsize,flush=True)
    count, tests=brute_unlabelled(args.max_order)
    print('unlabelled trees',count,'exact Pareto cells',tests,flush=True)
    ie=0;lit=0
    for H,K in [((4,),(2,2)),((8,2),(4,4)),((9,),(3,3)),((25,),(5,5)),((27,3),(9,9))]:
        h=prod(H);j=next(d for d in range(1,h+1) if torsion(d,H)!=torsion(d,K))
        for D in range(3,8):
            r=min_radius(D,j);E=min_fuel(D,r,bmin(D,j));T=build(D,r,j,E)
            if len(T)>17: continue
            expected=(-1)**(len(T)-1)*(torsion(j,H)-torsion(j,K))
            assert ie_diff(T,H,K)==expected
            ie+=1
            if h**(len(T)-1)<=100000:
                assert literal_count(T,H)-literal_count(T,K)==expected
                lit+=1
    print('exact IE group pairs',ie,'literal enumeration',lit,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    main()
