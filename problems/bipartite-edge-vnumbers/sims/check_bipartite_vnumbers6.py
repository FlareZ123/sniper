#!/usr/bin/env python3
"""Independent finite checks for bipartite v-number formula and matching-power gap.

Python >=3.10; optional --atlas uses networkx (not needed for exhaustive labeled
bipartite checks). All finite checks are diagnostics; proofs are analytic.
"""
import argparse
from itertools import combinations, product
from functools import lru_cache

def edge_masks(edges):
    return tuple((1 << u) | (1 << v) for u, v in edges)

def neighbors(n, edges):
    adj = [0]*n
    for u,v in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    return adj

def bits(s):
    while s:
        b = s & -s
        yield b.bit_length()-1
        s ^= b

def is_cover(C, E):
    return all(C & e for e in E)

def minimal_covers(n, E):
    return [C for C in range(1<<n) if is_cover(C,E)
            and all(not is_cover(C^(1<<i),E) for i in bits(C))]

def connected_components(mask, adj):
    count=0
    while mask:
        count+=1
        front=mask & -mask
        mask ^= front
        while front:
            u=front.bit_length()-1
            front ^= 1<<u
            z=adj[u]&mask
            front |= z
            mask ^= z
    return count

def formula_all(n, edges, m):
    E=edge_masks(edges)
    adj=neighbors(n,edges)
    result={}
    for S in range(1,1<<n):
        if any((e&S)==e for e in E): continue
        if any(adj[i]==0 for i in bits(S)): continue
        C=0
        for i in bits(S): C |= adj[i]
        if not is_cover(C,E): continue
        inc=[(adj[i]&C if S>>i&1 else adj[i]&S if C>>i&1 else 0)
             for i in range(n)]
        c=connected_components(S|C,inc)
        val=2*m+max(c,S.bit_count()-m)
        if val<result.get(C,10**9): result[C]=val
    return result

def compositions(n, d):
    if n==1:
        yield (d,)
    else:
        for i in range(d+1):
            for q in compositions(n-1,d-i):
                yield (i,)+q

def literal_weighted(n,edges,m):
    C=minimal_covers(n,edge_masks(edges))
    lists=[tuple(bits(c)) for c in C]
    out={}
    for d in range(2*m+1,2*m+n+1):
        for a in compositions(n,d):
            vals=[sum(a[i] for i in c) for c in lists]
            if min(vals)==m and vals.count(m)==1:
                out.setdefault(C[vals.index(m)],d)
        if len(out)==len(C): return out
    raise AssertionError((n,edges,m,C,out))

def ordinary_generators(n,edges,k):
    E=[tuple(int(i in e) for i in range(n)) for e in edges]
    out={(0,)*n}
    for _ in range(k):
        out={tuple(x+y for x,y in zip(a,b)) for a in out for b in E}
    return out

def literal_colon(gens,a):
    n=len(a)
    divs=[tuple(max(0,x-y) for x,y in zip(g,a)) for g in gens]
    if (0,)*n in divs: return None
    P={i for i in range(n) if tuple(int(j==i) for j in range(n)) in divs}
    if not P or any(not any(d[i] for i in P) for d in divs): return None
    return sum(1<<i for i in P)

def matching_supports(n,edges):
    E=edge_masks(edges)
    levels=[{0}]
    while True:
        z={a|e for a in levels[-1] for e in E if not (a&e)}
        if not z: return levels
        levels.append(z)

def literal_squarefree(n,levels,k):
    gens=levels[k]
    # Every witness A is an (k-1)-matching support plus unmatched seeds.
    for r in range(1,n-2*(k-1)+1):
        seen=set()
        for W in levels[k-1]:
            for B in combinations(tuple(i for i in range(n) if not W>>i&1),r):
                A=W|sum(1<<i for i in B)
                if A in seen: continue
                seen.add(A)
                if any(A&g==g for g in gens):continue
                P=0
                rem=[]
                for g in gens:
                    x=g&~A
                    if x&(x-1)==0:P|=x
                    rem.append(x)
                if P and all(P&x for x in rem):
                    return 2*(k-1)+r
    raise AssertionError("nonzero squarefree ideal without witness")

def branchstar(q,d):
    E=[];idx=1
    for _ in range(q):
        s=idx;idx+=1; E.append((0,s))
        for _ in range(d):
            c,l=idx,idx+1;idx+=2
            E.extend(((s,c),(c,l)))
    return idx,tuple(E)

def run(atlas=False):
    count=0; powers=0; local=0; direct=0; sqcount=0
    def check(n,E,do_direct=False,max_k=None):
        nonlocal count,powers,local,direct,sqcount
        if not E:return
        adj=neighbors(n,E)
        c=connected_components(sum(1<<i for i in range(n) if adj[i]),adj)
        L=matching_supports(n,E)
        count+=1
        kmax=max_k or min(3,len(L))
        for k in range(1,kmax+1):
            m=k-1
            f=formula_all(n,E,m)
            g=literal_weighted(n,E,m)
            assert f==g,(n,E,k,f,g)
            powers+=1;local+=len(g)
            if k<len(L):
                sq=literal_squarefree(n,L,k)
                assert min(f.values()) <= sq+c-1,(n,E,k,f,sq,c)
                sqcount+=1
            if do_direct:
                gens=ordinary_generators(n,E,k)
                # Compare directly against monomial colon for every tested weight
                # of degrees from the degree lower bound through the largest
                # local optimum. No weighted-cover use inside this oracle.
                h={}
                for d in range(2*m+1,max(f.values())+1):
                    for a in compositions(n,d):
                        P=literal_colon(gens,a)
                        if P is not None:h.setdefault(P,d)
                        direct+=1
                assert h==f,(n,E,k,h,f)
    # All edge subsets of all contiguous bipartitions for n<=6.
    for n in range(2,7):
        for a in range(1,n):
            edges=list(product(range(a),range(a,n)))
            for mask in range(1,1<<len(edges)):
                E=tuple(edges[i] for i in bits(mask))
                check(n,E,n<=4)
    if atlas:
        import networkx as nx
        for G in nx.graph_atlas_g():
            if len(G)>6 and G.number_of_edges() and nx.is_bipartite(G):
                check(len(G),tuple(G.edges),False,max_k=3)
        for n in range(8,10):
            for G in nx.nonisomorphic_trees(n):
                check(n,tuple(G.edges),False,max_k=3)
    # Explicit unbounded-gap family's first nontrivial instances.
    # q=3,d=3,m=2: 22 vertices; literal squarefree matching supports.
    for q,d in [(2,3),(3,3)]:
        n,E=branchstar(q,d)
        L=matching_supports(n,E)
        for k in range(2,q+1):
            assert literal_squarefree(n,L,k)==2*(k-1)+q-1
    print("PASS graphs",count,"powers",powers,"local values",local,
          "literal monomial colon checks",direct,"squarefree comparisons",sqcount,
          "branchstar cases 3")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--atlas",action="store_true")
    run(p.parse_args().atlas)
