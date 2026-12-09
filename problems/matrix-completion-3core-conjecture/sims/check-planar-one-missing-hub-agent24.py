#!/usr/bin/env python3
"""Finite structural diagnostic, not a substitute for the analytic proof.
Requires networkx (run with 3.6.1). Rows are unordered; columns labeled.
"""
import itertools
from collections import Counter
import networkx as nx

EXPECTED={3:(2,1,1),4:(21,11,10),5:(326,169,157),6:(7184,3757,3427)}
for q in range(3,7):
    subsets=[t for k in range(3,q+1) for t in itertools.combinations(range(q),k)]
    counts=Counter()
    for m in range(1,q):
        # q columns, m retained rows besides F. E <= 2V-4.
        for rows in itertools.combinations_with_replacement(subsets,m):
            if sum(map(len,rows))>q+2*m-1:
                continue
            G=nx.Graph()
            G.add_nodes_from(range(q))
            G.add_edges_from((-1,c) for c in range(q-1))
            G.add_edges_from((-2-i,c) for i,t in enumerate(rows) for c in t)
            if not nx.check_planarity(G)[0]:
                continue
            K=nx.Graph()
            K.add_edges_from((-2-i,c) for i,t in enumerate(rows) if q-1 in t
                             for c in t if c!=q-1)
            core=nx.k_core(K,k=2)
            if core:
                assert nx.is_connected(core) and all(d==2 for _,d in core.degree)
                assert sum(v<0 for v in core)==sum(q-1 in t for t in rows)
                counts["cycle"]+=1
            else:
                counts["forest"]+=1
    actual=(sum(counts.values()),counts["forest"],counts["cycle"])
    assert actual==EXPECTED[q],(q,actual)
    print(q,*actual)
print("PASS",nx.__version__)
