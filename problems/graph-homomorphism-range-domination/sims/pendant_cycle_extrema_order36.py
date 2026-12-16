"""Exact extrema-law coupling diagnostic; requires NetworkX. No floating point.
Run: python pendant_cycle_extrema_order36.py 19
An integer flow with total supply proves the finite coupling assertion.
"""
from collections import defaultdict
from math import comb
import sys
import networkx as nx


def endpoint_laws(m):
    c = {(0, 0, 0): 1}
    for _ in range(2*m-1):
        nxt = defaultdict(int)
        for (h, a, b), n in c.items():
            for z in (h-1, h+1):
                nxt[z, max(a,-z), max(b,z)] += n
        c = nxt
    laws = defaultdict(lambda: defaultdict(int))
    for (h,a,b), n in c.items():
        if h > 0:
            laws[h][tuple(sorted((a,b)))] += n
    for h, law in laws.items():
        assert sum(law.values()) == comb(2*m-1, (2*m-1+h)//2)
    return laws


def lower_neighbors(y):
    a,b = y
    if a:
        yield a-1,b
    if b:
        yield tuple(sorted((a,b-1)))
    step = 1 if (a+b)%2 else 2
    if b-a >= 2*step:
        yield a+step,b-step


def coupling(high, low):
    P, B = sum(high.values()), sum(low.values())
    total = P*B
    # Positive supply at each high state, negative demand at each low state.
    # Route through the actual generating edges of the extrema poset.
    # Intermediate states need not have positive walk probability.
    L = max(a+b for a,b in high.keys() | low.keys())
    G = nx.DiGraph()
    G.add_nodes_from(('s','t'))
    for a in range(L//2+1):
        for b in range(a,L-a+1):
            y = a,b
            for x in lower_neighbors(y):
                G.add_edge(y,x,capacity=total)
    for y,w in high.items():
        G.add_edge('s',y,capacity=w*B)
    for y,w in low.items():
        G.add_edge(y,'t',capacity=w*P)
    value = nx.maximum_flow_value(G,'s','t')
    return value == total


def main(max_m):
    checked = 0
    for m in range(2,max_m+1):
        laws = endpoint_laws(m)
        for h in range(3,2*m,2):
            assert coupling(laws[h], laws[h-2]), (m,h)
            checked += 1
        print(m, checked, flush=True)


if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 19)
