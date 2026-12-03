#!/usr/bin/env python3
"""Lift finite matching certificates and determine every integer collision parameter."""
from collections import defaultdict, deque, Counter
from itertools import combinations
from fractions import Fraction
from verify_overlap_repair_agent14 import figure, matching


def directions(b):
    return [(1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,b+1,1)]


def lift(b):
    S = figure(b)
    adj = defaultdict(list)
    for d, (a,c) in zip(directions(b), [(0,0),(0,1),(0,0),(1,0),(1,1)]):
        for p,q in matching(S,d):
            adj[p].append((q,a,c))
            adj[q].append((p,-a,-c))
    p = min(S)
    labels = {p:(0,p[1])}
    queue = deque([p])
    while queue:
        p = queue.popleft()
        for q,a,c in adj[p]:
            t = (labels[p][0]+a,labels[p][1]+c)
            if q in labels:
                assert labels[q] == t
            else:
                labels[q] = t
                queue.append(q)
    assert len(labels) == len(S)
    assert all(a*b+c == p[1] for p,(a,c) in labels.items())
    groups = defaultdict(list)
    for (x,y,z),(a,c) in labels.items():
        groups[x,z].append((a,c))
    roots = Counter()
    for g in groups.values():
        for (a,c),(aa,cc) in combinations(g,2):
            if a == aa:
                assert c != cc
            else:
                r = Fraction(cc-c,a-aa)
                if r.denominator == 1:
                    roots[int(r)] += 1
    return labels, roots


if __name__ == '__main__':
    for b in (5,6,7):
        labels, roots = lift(b)
        print(b,len(labels),sorted(roots.items()))
        assert set(roots) == set(range(-6,5))
