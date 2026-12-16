"""Independent exact-cover / metric regression for Agent 28's high-girth reduction.
Requires Python 3 and NetworkX 3.6.1. No exhaustive computation is used in the proof.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product, takewhile
import networkx as nx


def exact_cover(n, blocks):
    masks = tuple(sum(1 << x for x in b) for b in blocks)
    at = [[] for _ in range(n)]
    for mask, block in zip(masks, blocks):
        for x in block:
            at[x].append(mask)
    @lru_cache(None)
    def go(left):
        if not left:
            return True
        options = min(([b for b in at[x] if b & left == b]
                       for x in range(n) if left >> x & 1), key=len)
        return any(go(left ^ b) for b in options)
    return go((1 << n) - 1)


def expand(q, triples, k, B=None):
    # k-2 copies of X, one copy of each Y,Z. These are the old elements.
    old_n = q * k
    edges = [tuple(x*(k-2)+i for i in range(k-2)) + (q*(k-2)+y, q*(k-1)+z)
             for x,y,z in triples]
    if B is None:
        B = nx.complete_bipartite_graph(k, k)
    assert nx.is_connected(B) and nx.is_bipartite(B)
    assert set(dict(B.degree()).values()) == {k}
    b0 = next(iter(B))
    ports = list(B[b0])
    J = B.copy(); J.remove_node(b0)
    assert nx.is_connected(J)
    n = old_n
    new = []
    for e in edges:
        H = {v: [] for v in J}
        for u,v in J.edges():
            H[u].append(n); H[v].append(n); n += 1
        for v,x in zip(ports,e):
            H[v].append(x)
        new.extend(tuple(h) for h in H.values())
    assert n % k == 0
    assert all(len(e) == k and len(set(e)) == k for e in new)
    assert max(Counter(x for e in new for x in e).values(), default=0) <= 3
    return n, edges, new


def incidence(n, edges):
    I = nx.Graph(); I.add_nodes_from(range(n+len(edges)))
    I.add_edges_from((x,n+j) for j,e in enumerate(edges) for x in e)
    return I


def construct(n, edges, k, d):
    I = incidence(n, edges)
    t, s = d//2, (d-1)//2
    c = k-1-t
    assert c >= 1 and s+t+1 == d
    G = nx.Graph(); G.add_nodes_from(I)
    nxt = len(I)
    def path(u,v,length):
        nonlocal nxt
        mids = list(range(nxt, nxt+length-1)); nxt += length-1
        nx.add_path(G, [u]+mids+[v])
    for u,v in I.edges():
        path(u,v,t)
    # Connect via an entirely protected backbone, far from other terminals.
    comps = list(nx.connected_components(G))
    if len(comps) > 1:
        backbone = list(range(nxt,nxt+len(comps))); nxt += len(comps)
        nx.add_path(G,backbone)
        for C,b in zip(comps,backbone):
            path(min(x for x in C if x<n),b,d+1)
    roots = list(x for x in G if x>=n)
    gadgets = []
    for root in roots:
        stem = [root]+list(range(nxt,nxt+s)); nxt += s
        nx.add_path(G,stem)
        pools, blocks = [], []
        for start in range(0,len(stem),c):
            part = stem[start:start+c]
            branch = list(range(nxt,nxt+t)); nxt += t
            L = k-t-len(part)
            leaves = list(range(nxt,nxt+L)); nxt += L
            nx.add_path(G,[stem[-1]]+branch)
            G.add_edges_from((branch[-1],u) for u in leaves)
            blocks.append(part+branch+leaves); pools.append(leaves)
        gadgets.append((root,blocks,pools))
    assert set(G)==set(range(nxt))
    return G,gadgets


def verify_structure(n, edges, k,d):
    I = incidence(n,edges)
    G,gs = construct(n,edges,k,d)
    assert nx.is_connected(G) and nx.is_bipartite(G)
    assert max(dict(G.degree()).values()) <= k+1
    assert max(nx.core_number(G).values()) <= 2
    assert nx.girth(G) >= nx.girth(I) * (d//2)
    assert len(G)%k == 0
    expected = [set() for _ in range(n)]
    for e in edges:
        for x in e: expected[x].update(set(e)-{x})
    allB = set()
    for root,blocks,pools in gs:
        B = {x for block in blocks for x in block}
        assert root in B and not allB & B and len(B)==k*len(blocks)
        allB.update(B)
        for block in blocks:
            assert len(block)==k
            for u in block:
                assert set(block) <= set(nx.single_source_shortest_path_length(G,u,cutoff=d))
        for i,pool in enumerate(pools):
            for leaf in pool:
                near=nx.single_source_shortest_path_length(G,leaf,cutoff=d)
                assert near[root]==d and set(near)<=B
                assert not any(u in near for j,P in enumerate(pools) if j!=i for u in P)
    assert allB==set(G)-set(range(n))
    for x in range(n):
        got=set(nx.single_source_shortest_path_length(G,x,cutoff=d)) & set(range(n))-{x}
        assert got==expected[x]
    # Every k-clique among terminal vertices is an exact-cover hyperedge.
    H=nx.Graph(); H.add_nodes_from(range(n))
    H.add_edges_from((u,v) for u in range(n) for v in expected[u] if u<v)
    assert {frozenset(c) for c in takewhile(lambda c: len(c)<=k,nx.enumerate_all_cliques(H)) if len(c)==k} == {frozenset(e) for e in edges}
    return G


def direct_factor(G,k,d):
    # Independent exhaustive solver: no use of leaf forcing or exact-cover gadgets.
    P=nx.power(G,d)
    return exact_cover(len(G),[tuple(c) for c in takewhile(lambda c: len(c)<=k,nx.enumerate_all_cliques(P)) if len(c)==k])


def symplectic_cage():
    def pairing(a,b):
        return (((a&1)*((b>>1)&1)) + (((a>>1)&1)*(b&1))
                + (((a>>2)&1)*((b>>3)&1)) + (((a>>3)&1)*((b>>2)&1)))%2
    lines={tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2) if pairing(a,b)==0}
    G=nx.Graph(); G.add_nodes_from(range(1,16))
    for i,line in enumerate(sorted(lines),16):
        G.add_edges_from((x,i) for x in line)
    assert nx.girth(G)==8
    return G


def main():
    tests=0
    for mask in range(256):
        triples=[t for j,t in enumerate(product(range(2),repeat=3)) if mask>>j&1]
        if max(Counter((i,x) for t in triples for i,x in enumerate(t)).values(),default=0)>3:
            continue
        truth=any(all(a!=b for a,b in zip(x,y)) for x,y in combinations(triples,2))
        for k in (3,4,5):
            n,old,new=expand(2,triples,k)
            assert exact_cover(2*k,old)==truth
            assert exact_cover(n,new)==truth
            assert nx.girth(incidence(n,new))>=8
            tests+=1
    print('bounded-occurrence 2x2x2 exact-cover equivalences:',tests)
    metrics=0; brute=0
    for k in range(3,7):
        for triples,q in [([(0,0,0)],1), ([(0,0,0),(1,1,1)],2), ([(0,0,0),(0,1,1)],2)]:
            n,old,new=expand(q,triples,k)
            truth=exact_cover(q*k,old)
            for d in range(2,2*k-2):
                G=verify_structure(n,new,k,d); metrics+=1
                if k==3 or (k==4 and q==1 and d==2):
                    assert direct_factor(G,k,d)==truth; brute+=1
    for B in (nx.heawood_graph(),symplectic_cage()):
        for triples in ([(0,0,0),(1,1,1)],[(0,0,0),(0,1,1)]):
            n,old,new=expand(2,triples,3,B)
            assert exact_cover(n,new)==exact_cover(6,old)
            assert nx.girth(incidence(n,new))>=2*nx.girth(B)-2
            for d in (2,3):
                verify_structure(n,new,3,d); metrics+=1
    print('metric, degree, degeneracy, girth, and forcing cases:',metrics)
    print('direct power-clique-factor equivalences:',brute)

if __name__=='__main__': main()
