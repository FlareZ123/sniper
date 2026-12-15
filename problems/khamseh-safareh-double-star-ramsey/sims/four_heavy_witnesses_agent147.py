#!/usr/bin/env python3
"""Exact finite dual checker for four-heavy witness exclusion, no solver."""
from itertools import combinations, permutations, product
from collections import Counter

EDGES = tuple(combinations(range(4), 2))
VP = tuple(permutations(range(4)))
CP = tuple(permutations(range(3)))
CERTS = {
    "001012": (72, "01111111111"),
    "001100": (18, "0002220222"),
    "001101": (36, "22222200"),
    "001102": (72, "0020222020"),
    "001112": (144, "022220000"),
    "001122": (36, "1111111111"),
    "001200": (18, "2002000220"),
    "001212": (48, "111111111"),
    "012210": (6, "022002022002"),
}

def graph(colors):
    H = [[-1]*4 for _ in range(4)]
    for (u,v),c in zip(EDGES,colors):
        H[u][v] = H[v][u] = c
    return H

def canonical(H):
    return min("".join(str(cp[H[vp[u]][vp[v]]]) for u,v in EDGES)
               for vp in VP for cp in CP)

def admissible(H,s):
    for c in range(3):
        n = s.count(c)
        if n == 4:
            return False
        if n == 3:
            u = next(u for u in range(4) if s[u] != c)
            if not any(s[v] == c and H[u][v] == c for v in range(4)):
                return False
    return True

counts = Counter()
for colors in product(range(3), repeat=len(EDGES)):
    H = graph(colors)
    if any(H[u].count(c)>2 for u in range(4) for c in range(3)):
        continue
    counts[canonical(H)] += 1
assert set(counts) == set(CERTS), counts
assert sum(counts.values()) == 450
for key,(orbit,digits) in sorted(CERTS.items()):
    assert counts[key] == orbit
    H = graph(tuple(map(int,key)))
    missing = tuple((u,v,c) for u,v in EDGES for c in range(3)
                    if c != H[u][v] and
                    not any(H[u][z] == H[v][z] == c for z in range(4)))
    q = tuple(map(int,digits))
    assert len(missing) == len(q)
    assert all(0<=a<=2 for a in q) and sum(q)>=8
    sigs = [s for s in product(range(3),repeat=4) if admissible(H,s)]
    mx = max(sum(a for a,(u,v,c) in zip(q,missing) if s[u]==s[v]==c)
             for s in sigs)
    assert mx <= 2, (key,missing,q,mx)
    print(key,"orbit",orbit,"missing",len(missing),"signatures",len(sigs),
          "dual sum",sum(q),"max signature",mx)
print("PASS: all nine orbits, all 450 admissible labeled heavy graphs")
