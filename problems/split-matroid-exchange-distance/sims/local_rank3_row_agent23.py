#!/usr/bin/env python3
"""Exact specified-row BFS lower and upper certificates; no external dependencies."""
from collections import Counter
from itertools import combinations

def check(n, forbidden, source, target, counts, hits):
    bad = set(map(frozenset, forbidden))
    assert all(len(a)==3 for a in bad)
    assert all(len(a&b)<=1 for a,b in combinations(bad,2))
    universe = set(range(n))
    bases = {frozenset(t) for t in combinations(sorted(universe),3)} - bad
    S,T = tuple(map(frozenset,source)),tuple(map(frozenset,target))
    assert all(row in bases for row in S+T)
    assert Counter(x for row in S for x in row)==Counter(x for row in T for x in row)
    seen,front={S},{S}
    for depth,(want_n,want_hits) in enumerate(zip(counts,hits),1):
        next_front=set()
        for state in front:
            for i,j in combinations(range(len(state)),2):
                a,b=state[i],state[j]
                for x in a-b:
                    for y in b-a:
                        p,q=(a-{x})|{y},(b-{y})|{x}
                        if p not in bases or q not in bases:continue
                        new=list(state);new[i]=p;new[j]=q;new=tuple(new)
                        if new not in seen: next_front.add(new)
        seen.update(next_front)
        actual_hits=sum(row[0]==T[0] for row in next_front)
        assert (len(next_front),actual_hits)==(want_n,want_hits),(depth,len(next_front),actual_hits)
        print(depth,len(next_front),actual_hits)
        front=next_front
    assert hits[-1]>0 and not any(hits[:-1])
    return len(S[0]-T[0]),len(counts)

if __name__=="__main__":
    print("PASS",check(6,[(0,2,4),(3,4,5),(0,1,5)],
        [(2,3,5),(1,2,5),(2,3,4),(0,4,5)],
        [(0,2,3),(2,4,5),(2,3,5),(1,4,5)],
        [12,63,138],[0,0,8]))
    print("PASS",check(7,[(0,1,4),(0,3,5),(1,2,5),(3,4,6),(0,2,6)],
        [(1,4,5),(3,4,5),(0,1,6),(2,4,5)],
        [(1,2,3),(0,4,5),(4,5,6),(1,4,5)],
        [17,119,332,275],[0,0,0,6]))
