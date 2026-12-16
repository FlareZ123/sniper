"""Unlabeled cactus census adapted from Agent 8's cactus_census_agent8.py.
Every cactus can be constructed by adjoining a bridge or a leaf cycle to
a smaller cactus. WL buckets accelerate, exact isomorphism removes duplicates.
"""
from collections import defaultdict
import networkx as nx

def cactus_census(N):
    pools={1:[nx.empty_graph(1)]}
    for n in range(2,N+1):
        buckets=defaultdict(list)
        for k in range(1,n):
            for g in pools[n-k]:
                for root in g:
                    h=g.copy(); fresh=list(range(n-k,n)); h.add_edge(root,fresh[0]);h.add_edges_from(zip(fresh,fresh[1:]))
                    if k>1:h.add_edge(fresh[-1],root)
                    sig=nx.weisfeiler_lehman_graph_hash(h)
                    if not any(nx.is_isomorphic(h,a) for a in buckets[sig]):buckets[sig].append(h)
        pools[n]=[g for b in buckets.values() for g in b]
        yield n,pools[n]
