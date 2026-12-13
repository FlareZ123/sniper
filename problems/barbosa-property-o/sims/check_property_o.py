"""Independent exact enumeration of a 55-edge oriented 4-graph on [8]."""
from itertools import permutations
from collections import Counter

EDGES = tuple(tuple(map(int, s)) for s in """
0312 2401 0621 7012 3140 1035 1630 7130 7410 7015 6170
0432 0235 0326 3072 4502 4720 2750 2076 4053 3704 0635
0753 3076 4705 7046 6075 1324 3521 1362 3127 5241 2641
7421 6251 1276 5143 1643 7314 1653 7153 6514 1746 6157
5423 2364 4237 5327 3267 5246 5472 2467 2576 5634 4573
""".split())

def check():
    n = 8
    assert len(EDGES) == 55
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
    assert sum(k*v for k,v in hist.items()) == 55*1680
    assert len(unique)==55, "redundant edges present"
    print("edges",len(EDGES),"permutations",sum(hist.values()),"histogram", sorted(hist.items()))
    print("private orders per edge: min",min(unique.values()),"max",max(unique.values()))

if __name__ == "__main__": check()
