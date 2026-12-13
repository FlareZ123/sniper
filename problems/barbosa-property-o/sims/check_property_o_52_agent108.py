#!/usr/bin/env python3
"""Agent 108: exact 52-edge oriented 4-graph on eight vertices with Property O.
The edge list was found by local coverage search, but checking it is exhaustive.
"""
from itertools import permutations
from collections import Counter

EDGES=tuple(tuple(map(int,s)) for s in """
5234 5132 3127 3267 7205 5472 0312 1635 5721 4510 3205 4673
4237 1746 7021 7150 4702 3704 6217 7314 1562 2641 7541 2735
0621 2514 2546 2467 1053 6071 4576 7135 6270 2406 0653 7053
0756 6375 1564 7401 3140 2365 6157 1650 7412 6173 1362 0265
4750 3072 5276 5143
""".split())

def check():
    assert len(EDGES)==52
    assert all(len(e)==len(set(e))==4 and all(0<=v<8 for v in e) for e in EDGES)
    assert len({frozenset(e) for e in EDGES})==52
    hist=Counter(); private=Counter()
    for p in permutations(range(8)):
        pos=[0]*8
        for i,v in enumerate(p): pos[v]=i
        hits=[j for j,(a,b,c,d) in enumerate(EDGES)
              if pos[a]<pos[b]<pos[c]<pos[d]]
        assert hits, p
        hist[len(hits)]+=1
        if len(hits)==1: private[hits[0]]+=1
    assert hist=={1:11095,2:15806,3:9650,4:3190,5:531,6:48}
    assert sum(hist.values())==40320
    assert sum(k*v for k,v in hist.items())==52*1680
    assert len(private)==52 and min(private.values())==16 and max(private.values())==422
    print('PASS: 52 distinct supports, all 40320 orders covered')
    print('histogram',sorted(hist.items()), 'private-order min/max',min(private.values()),max(private.values()))

if __name__=='__main__': check()
