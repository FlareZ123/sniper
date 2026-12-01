#!/usr/bin/env python3
"""Independent exact regression for Agent 44's liminal-special extension.
Requires Python 3 and NetworkX. The proofs do not depend on these tests.
"""
from itertools import product, combinations
from functools import lru_cache
from math import factorial, prod
import networkx as nx


def count_cover(n, blocks):
    incident = [[] for _ in range(n)]
    for block in blocks:
        mask = sum(1 << x for x in block)
        for x in block:
            incident[x].append(mask)
    @lru_cache(None)
    def go(mask):
        if not mask:
            return 1
        opts = None
        remaining = mask
        while remaining:
            bit = remaining & -remaining
            v = bit.bit_length() - 1
            candidates = [b for b in incident[v] if b & mask == b]
            if not candidates:
                return 0
            if opts is None or len(candidates) < len(opts):
                opts = candidates
                if len(opts) == 1:
                    break
            remaining ^= bit
        return sum(go(mask ^ b) for b in opts)
    return go((1 << n) - 1)


def split_occurrences(q, triples):
    """Return 3-partite elements and triples, or None if isolated element."""
    old = [(i,j) for i in range(3) for j in range(q)]
    colors, new, fill = {}, {}, []
    for v in old:
        i = v[0]
        occ = [j for j,T in enumerate(triples) if T[i] == v]
        if not occ:
            return None
        copies = [(v,j) for j in occ]
        for j,c in zip(occ,copies):
            colors[c] = i
            new[j,i] = c
        for z,(a,b) in enumerate(zip(copies,copies[1:])):
            x,y = (v,'x',z),(v,'y',z)
            colors[x],colors[y] = (i+1)%3,(i+2)%3
            fill += [(a,x,y),(b,x,y)]
    T = [tuple(new[j,i] for i in range(3)) for j in range(len(triples))] + fill
    T = [tuple(sorted(t,key=colors.get)) for t in T]
    assert len(set(T)) == len(T)
    assert len(set(sum(c==i for c in colors.values()) for i in range(3))) == 1
    assert max(sum(v in t for t in T) for v in colors) <= 3
    return colors,T


def triangles_graph(colors, triples):
    G=nx.Graph(); G.add_nodes_from(colors)
    colors=dict(colors)
    for j,T in enumerate(triples):
        A=[('a',j,i) for i in range(3)]; B=[('b',j,i) for i in range(3)]
        for i in range(3):
            colors[A[i]]=(i+1)%3; colors[B[i]]=(i+2)%3
        G.add_edges_from(combinations(A,2)); G.add_edges_from(combinations(B,2))
        for i in range(3):
            assert colors[T[i]]==i
            G.add_edges_from([(A[i],B[i]),(T[i],A[i]),(T[i],B[i])])
    assert all(colors[u]!=colors[v] for u,v in G.edges)
    return G,colors


def blow_up(G,colors,k,colors_original):
    w=[k//3 + (i<k%3) for i in range(3)]
    H=nx.Graph()
    C={v:[(v,i) for i in range(w[colors[v]])] for v in G}
    for P in C.values():
        H.add_nodes_from(P); H.add_edges_from(combinations(P,2))
    for u,v in G.edges:
        H.add_edges_from(product(C[u],C[v]))
    # Use distinct low-degree gadget vertices when connecting components.
    comps=list(nx.connected_components(H))
    ports=[]
    for comp in comps:
        p=[v for v in comp if v[0] not in colors_original]
        assert len(p)>=2
        ports.append(p[:2])
    for i in range(len(ports)-1):
        H.add_edge(ports[i][1],ports[i+1][0])
    assert nx.is_connected(H)
    assert max(dict(H.degree()).values()) <= 3*k-2*(k//3)-1
    return H


def count_factors(G,k):
    ids={v:i for i,v in enumerate(G)}
    # All cliques of size k, including when a larger maximal clique exists.
    blocks=set()
    for maximal in nx.find_cliques(G):
        if len(maximal)>=k:
            blocks.update(tuple(sorted(ids[v] for v in C)) for C in combinations(maximal,k))
    return count_cover(len(G),blocks)


def attach(G,v,k,d):
    t=d//2; s=(d-1)//2; c=k-1-t
    stem=[v]
    for j in range(s):
        x=(v,'stem',j); G.add_edge(stem[-1],x); stem.append(x)
    pools=[]; branches=[]; parts=[stem[i:i+c] for i in range(0,len(stem),c)]
    for i,P in enumerate(parts):
        branch=[]; last=stem[-1]
        for j in range(t):
            x=(v,'branch',i,j); G.add_edge(last,x); last=x; branch.append(x)
        leaves=[(v,'leaf',i,j) for j in range(k-t-len(P))]
        for x in leaves:G.add_edge(last,x)
        pools.append(leaves); branches.append(branch)
    B=set(stem+sum(branches,[])+sum(pools,[]))
    fixed=t-(d%2==0)
    slots=[fixed+len(P) for P in parts]
    F=factorial(sum(slots))//prod(factorial(x) for x in slots)
    return B,pools,F


def power(G,d):
    Q=nx.Graph();Q.add_nodes_from(G)
    for v in G:
        Q.add_edges_from((v,u) for u,dist in nx.single_source_shortest_path_length(G,v,cutoff=d).items() if u!=v)
    return Q


def enlarge(H,k,d):
    G=nx.Graph();G.add_nodes_from(H)
    roots=[]; e=2*(d//2)
    for i,(u,v) in enumerate(H.edges):
        path=[u]+[('root',i,j) for j in range(e-1)]+[v]
        nx.add_path(G,path); roots.extend(path[1:-1])
    F=1
    for v in roots:
        B,pools,f=attach(G,v,k,d);F*=f
        assert len(B)%k==0
    assert nx.is_connected(G) and nx.is_bipartite(G)
    return G,F


def main():
    # Exhaust all 2x2x2 3DM instances (including zero instances).
    q=2; universe=list(product(range(q),repeat=3)); tests=0; lifts=0
    for mask in range(1<<len(universe)):
        T=[tuple((i,x) for i,x in enumerate(u)) for j,u in enumerate(universe) if mask>>j&1]
        ids={(i,j):i*q+j for i in range(3) for j in range(q)}
        want=count_cover(3*q,[tuple(ids[v] for v in t) for t in T]); split=split_occurrences(q,T)
        if split is None:
            assert want==0;tests+=1;continue
        colors_original,TT=split; ids={v:i for i,v in enumerate(colors_original)}
        assert want==count_cover(len(ids),[tuple(ids[v] for v in t) for t in TT])
        G,colors=triangles_graph(colors_original,TT)
        assert want==count_factors(G,3)
        for k in ((3,4,5,6,7,8) if mask%7==0 else (3,)):
            H=blow_up(G,colors,k,colors_original)
            assert count_factors(H,k)==want
            lifts+=1
        tests+=1
    print(f"source/lift PASS: {tests}, {lifts}",flush=True)
    # Check every distance/degree/leaf condition over a wide parameter range.
    structures=0; exact=0
    for k in range(3,16):
        for d in range(2,2*k-2):
            G=nx.Graph(); G.add_edge('v','outside'); G.add_edge('v','outside2')
            B,pools,F=attach(G,'v',k,d)
            Q=power(G,d)
            assert len(B)==k*len(pools)
            assert max(dict(G.degree()).values())<=k
            for i,P in enumerate(pools):
                for x in P:
                    assert set(Q[x])<=B
                    assert not any(y in Q[x] for j,R in enumerate(pools) if j!=i for y in R)
            assert all(Q.has_edge(u,v) for u,v in combinations(B-set(sum(pools,[])),2))
            structures+=1
            if k<=5:
                assert count_factors(Q.subgraph(B),k)==F
                exact+=1
    print(f"local PASS: {structures}, {exact}",flush=True)
    # Entire enlarged graph counts, not just local gadgets.
    full=0
    for k,d in [(3,2),(3,3),(4,2),(4,3)]:
        H=nx.complete_graph(k); G,F=enlarge(H,k,d)
        assert count_factors(power(G,d),k)==F
        full+=1
    print(f'PASS: {tests} exhaustive 3DM instances, {lifts} exact weighted clique-factor counts, {structures} forcing-tree structure cases, {exact} exact private multiplicities, {full} exact full enlargement counts')

if __name__=='__main__':main()
