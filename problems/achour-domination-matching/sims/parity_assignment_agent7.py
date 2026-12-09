"""Reproduce the exact parity-assignment certificate for efficient codes.
Python 3 + NetworkX 3.x.  The all-order proof is independent of this diagnostic.
"""
from itertools import product
import random
import networkx as nx


def parity_certificate(groups, blocks):
    """groups: lists of distinct private leaves; blocks: residual components."""
    k = len(groups)
    owner = {v: i for i, g in enumerate(groups) for v in g}
    loc = [{owner[v]: v for v in B} for B in blocks]
    A = nx.Graph()
    A.add_nodes_from(range(k))
    for j, B in enumerate(blocks):
        adj = list(loc[j])
        for i, c in enumerate(adj):
            for c2 in adj[i+1:]:
                if not A.has_edge(c, c2):
                    A.add_edge(c, c2, block=j)
        if len(B) % 2 == 0:
            marker = k+j
            A.add_node(marker)
            for c in adj:
                A.add_edge(c, marker, block=j)
    M = nx.max_weight_matching(A, maxcardinality=True)
    chosen = {}
    for u, v in M:
        j = A[u][v]['block']
        if u < k: chosen[u] = loc[j][u]
        if v < k: chosen[v] = loc[j][v]
    for i, g in enumerate(groups):
        if i not in chosen:
            chosen[i] = g[0]
    sel = set(chosen.values())
    odd = sum((len(B)-len(sel.intersection(B))) % 2 for B in blocks)
    e = sum(len(B) % 2 == 0 for B in blocks)
    o = len(blocks)-e
    deficiency = k+e-2*len(M)
    assert odd == len(blocks)-deficiency == o-k+2*len(M)
    return odd, chosen, deficiency


def brute(groups, blocks):
    return max(sum((len(B)-len(set(sel).intersection(B))) % 2 for B in blocks)
               for sel in product(*groups))


def connected_incidence(groups, blocks):
    own = {v:i for i,g in enumerate(groups) for v in g}
    A = nx.Graph()
    A.add_nodes_from(range(len(groups)+len(blocks)))
    for j,B in enumerate(blocks):
        A.add_edges_from((own[v],len(groups)+j) for v in B)
    return nx.is_connected(A)


def build_maximal(groups, blocks, chosen, rng, d):
    n = sum(map(len,groups)); k = len(groups)
    G = nx.Graph(); G.add_nodes_from(range(n+k))
    for i,g in enumerate(groups): G.add_edges_from((n+i,v) for v in g)
    for B in blocks:
        G.add_edges_from(zip(B,B[1:]))
        for i in range(len(B)):
            for j in range(i+2,len(B)):
                u,v=B[i],B[j]
                if G.degree(u)<d and G.degree(v)<d and rng.random()<.25:
                    G.add_edge(u,v)
    M = {(n+i,v) for i,v in chosen.items()}
    rem = set(range(n))-set(chosen.values())
    for B in blocks:
        M.update(nx.max_weight_matching(G.subgraph(rem.intersection(B)),maxcardinality=True))
    seen=set()
    for u,v in M:
        assert G.has_edge(u,v) and u not in seen and v not in seen
        seen.update((u,v))
    assert all(u in seen or v in seen for u,v in G.edges())
    return len(M)


def run():
    rng=random.Random(7412026)
    cases=connected=small=oversized=0
    for d in range(2,7):
        for k in range(1,7):
            groups=[list(range(i*d,(i+1)*d)) for i in range(k)]
            for rep in range(24):
                seq=list(range(d*k)); rng.shuffle(seq)
                blocks=[]
                while seq:
                    cap=2 if d==2 else (d if rep%3==0 else min(2*d+2,len(seq)))
                    size=rng.randint(1,min(cap,len(seq)))
                    blocks.append(seq[:size]); del seq[:size]
                q,chosen,deficiency=parity_certificate(groups,blocks)
                assert q==brute(groups,blocks)
                cases+=1
                if not connected_incidence(groups,blocks): continue
                connected+=1
                r=len(blocks)
                b=sum((max(0,len(B)-d)+d-1)//d for B in blocks)
                assert r-k+b>=0
                assert deficiency<=max(1,r-k+b)
                size=build_maximal(groups,blocks,chosen,rng,d)
                assert size <= ((d+1)*k-q)//2
                assert size <= (d*k+b+(r-k+b==0))//2
                if b==0:
                    small+=1
                    assert size <= (d*k+(r==k))//2
                if b==1 and (r>=k or (d*k)%2):
                    oversized+=1
                    assert size <= (d*k+1)//2
    print(f'PASS exact parity optima={cases}; connected={connected}; small-component={small}; one-unit oversized={oversized}')

if __name__=='__main__': run()
