"""Exhaustive split-root singleton projection replay."""
import networkx as nx
from collections import Counter
from psd_endpoint_contraction_agent75 import model, branch, components, obstructions

C=Counter()
for g in list(nx.graph_atlas_g())+[branch((4,m)) for m in range(4,8)]+[branch((4,4,4))]:
    if len(g)<3 or not nx.is_biconnected(g):
        continue
    rk,cyc=model(g)
    if rk is None:
        continue
    V=set(g); r=lambda S:rk[frozenset(S)]; C['positive']+=1
    circuits=[A for A in rk if A and r(A)==len(A)-1 and all(r(A-{x})==r(A) for x in A)]
    for w in V:
        U={x for x in V if r({w,x})==1}
        parts=components(V,lambda S:r(set(S)|{w})-1)
        if len(parts)<2:
            continue
        C['split_roots']+=1
        idx={x:i for i,J in enumerate(parts) for x in J}
        for u,v in g.edges():
            glob=list(obstructions(g,rk,cyc,u,v))
            if u in U and v in U:
                continue
            if u not in U and v not in U and idx[u]!=idx[v]:
                assert any(A in circuits for A in glob)
                C['cross_circuit_edges']+=1
            else:
                i=idx[v if u in U else u]; E=U|parts[i]
                loc=list(obstructions(g,rk,cyc,u,v,E))
                assert bool(glob)==bool(loc)
                C['same_piece_edges']+=1
                for A in glob:
                    if not A<=E and u not in U and v not in U:
                        Q=frozenset((A&parts[i])|{w})
                        assert Q in loc
                        C['projected_witnesses']+=1
print(dict(C),'PASS')
