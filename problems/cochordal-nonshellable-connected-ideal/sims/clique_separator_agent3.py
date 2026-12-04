#!/usr/bin/env python3
"""Direct checks of clique-separator gluing and equality-order gap-free cases."""
from itertools import combinations
from random import Random
import networkx as nx,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"cochordal-cactus-vertex-decomposability"/"sims"))
from modular_connected_ideals_agent3 import graph, connected, bits, maskset, generators, lq, gapfree, antineighborhood_has_r
from search_shelling_agent3 import Sheller, adj_from_nx
from search_prime_cochordal_agent3 import prime, greedy_shell, elimination


def rooted_order(adj, root, k):
    n=len(adj)
    if k==0:return [0]
    if k>n-1:return []
    if not adj[root]:return []
    w=next(bits(adj[root]))
    loc=[i for i in range(n) if i!=w]
    idx={v:i for i,v in enumerate(loc)}
    def induced(contract):
        edges=[]
        for a,b in combinations(loc,2):
            yes=(adj[a]>>b)&1
            if contract and root in (a,b):
                x=b if a==root else a
                yes|=(adj[w]>>x)&1
            if yes:edges.append((idx[a],idx[b]))
        return graph(n-1,edges)
    def lift(m):return maskset(loc[i] for i in bits(m))
    first=[lift(m)|(1<<w) for m in rooted_order(induced(True),idx[root],k-1)]
    second=[lift(m) for m in rooted_order(induced(False),idx[root],k)]
    return first+second


def gluing_order(adj,r,S,H,core_order):
    n=len(adj);full=(1<<n)-1;C=S|H;O=full^C
    groups={}
    for B in generators(adj,r):
        P=B&C;X=B&O
        if X:groups.setdefault((X.bit_count(),P),set()).add(X)
    order=core_order[:]
    for (k,P),Xs in sorted(groups.items()):
        T=P&S; assert T
        outside=list(bits(O))
        m=len(outside)
        edges=[(i,j) for i,j in combinations(range(m),2) if adj[outside[i]]>>outside[j]&1]
        edges += [(i,m) for i in range(m) if adj[outside[i]]&T]
        a=graph(m+1,edges)
        suborder=[maskset(outside[i] for i in bits(x)) for x in rooted_order(a,m,k)]
        assert set(suborder)==Xs,(S,H,r,P,k,suborder,Xs)
        order += [P|x for x in suborder]
    assert set(order)==set(generators(adj,r))
    assert lq(order,n)
    return order


def clique_separator_samples():
    rng=Random(3693);count=tested=0;skips=0
    for _ in range(500):
        s=rng.randint(1,3);sizes=[rng.randint(1,4) for _ in range(rng.randint(2,3))];n=s+sum(sizes)
        edges=list(combinations(range(s),2));off=s;comps=[]
        for z in sizes:
            vertices=list(range(off,off+z));comps.append(maskset(vertices));off+=z
            for i,v in enumerate(vertices):
                if i:edges.append((v,rng.choice(vertices[:i])))
            for a,b in combinations(vertices,2):
                if (a,b) not in edges and (b,a) not in edges and rng.random()<.3:edges.append((a,b))
            for v in vertices:
                for a in range(s):
                    if rng.random()<.45:edges.append((a,v))
            if not any((a<s and b in vertices) or (b<s and a in vertices) for a,b in edges):edges.append((0,vertices[0]))
        adj=graph(n,edges);S=(1<<s)-1
        for r in range(2,min(n,7)+1):
            count+=1
            gs=generators(adj,r)
            if not gapfree(adj,gs):continue
            big=[c for c in comps if c.bit_count()>=r];assert len(big)<=1
            H=big[0] if big else 0;C=S|H
            core=[b for b in gs if b&C==b]
            if not lq(core,n):skips+=1;continue
            gluing_order(adj,r,S,H,core);tested+=1
    print('clique separator tests',count,'verified',tested,'skipped non-LQ core lex',skips,flush=True)


def equality_cases():
    rng=Random(3694)
    base=[(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(1,5),(2,6),(2,7),(3,6),(3,7)]
    extra=[(4,5),(4,6),(4,7),(5,6),(5,7)]
    count=good=0
    for m in range(32):
        edges=base+[e for i,e in enumerate(extra) if m>>i&1]
        adj=graph(8,edges)
        if any(not 3<=a.bit_count()<=4 for a in adj):continue
        if not gapfree(adj,generators(adj,2)):continue
        if not all(any(not any(adj[u]>>w&1 for u,w in combinations(L,2)) for L in combinations(bits(adj[v]),3)) for v in range(8)):continue
        if not all(antineighborhood_has_r(adj,v,3) for v in range(8)):continue
        if not prime(adj):continue
        count+=1
        shell=greedy_shell(Sheller(adj,3),rng,tries=100)
        assert shell is not None, (m,edges)
        assert lq(shell,8)
        print('equality prime gap-free r=3 mask',m,'edges',edges,'shell',shell,flush=True)
        good+=1
    print('equality cases passing necessary filters',count,'certified shellable',good,flush=True)


if __name__=='__main__':
    clique_separator_samples(); equality_cases()
