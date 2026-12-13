"""Independent exact enumeration of a 53-edge oriented 4-graph on [8]."""
from itertools import permutations
from collections import Counter

EDGES = tuple(tuple(map(int, s)) for s in """
2401 7012 3140 1035 1630 7130 0514 7410 6015 0751 6107
0352 3072 4502 4720 2750 5034 3704 0635 0537 6370 4705
7046 0765 2314 3521 3127 5241 2641 7421 6251 1527 5143
1364 7314 1653 7153 6173 1564 5741 1746 7156 5423 2346
4237 3625 5327 3267 5472 2467 2576 4573 4756
""".split())

def check():
    n = 8
    assert len(EDGES) == 53
    assert all(len(e) == len(set(e)) == 4 and all(0 <= v < n for v in e) for e in EDGES)
    assert len({frozenset(e) for e in EDGES}) == len(EDGES)
    hist, unique = Counter(), Counter()
    for p in permutations(range(n)):
        pos = [0]*n
        for i,v in enumerate(p): pos[v] = i
        hit = [j for j,(a,b,c,d) in enumerate(EDGES)
               if pos[a] < pos[b] < pos[c] < pos[d]]
        assert hit, p
        hist[len(hit)] += 1
        if len(hit)==1: unique[hit[0]] += 1
    assert sum(hist.values()) == 40320
    assert sum(k*v for k,v in hist.items()) == 53*1680
    assert len(unique)==53, "redundant edges present"
    print("edges",len(EDGES),"permutations",sum(hist.values()),"histogram", sorted(hist.items()))
    print("private orders per edge: min",min(unique.values()),"max",max(unique.values()))

if __name__ == "__main__": check()
