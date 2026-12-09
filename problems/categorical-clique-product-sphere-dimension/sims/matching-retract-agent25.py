"""Exact dependency-free certificate for the K3^5 sphere retract."""
from itertools import product, combinations
from collections import Counter

S = "02110 22202 10220 01022 20011 11101 12000 00102 21120 02221 11212 12112 01210".split()
T = "11001 01110 01002 10200 01100 00022 01212 12010 00002 10112 00100 00200 10122".split()
V = ["".join(w) for w in product("012", repeat=5)]

def edge(x, y):
    return all(a != b for a, b in zip(x, y))

assert len(S) == len(T) == 13 and len(set(S + T)) == 26
assert set(S + T) <= set(V)
assert all(not edge(x, y) for A in (S, T) for x, y in combinations(A, 2))
assert all(edge(s, t) == (i == j) for i, s in enumerate(S) for j, t in enumerate(T))
ds = {x: sum(edge(x, s) for s in S) for x in V}
assert {x for x in V if ds[x] == 0} == set(S)
assert Counter(ds.values()) == {0: 13, 1: 88, 2: 104, 3: 32, 4: 6}
private = [sum(edge(x,s) and ds[x] == 1 for x in V) for s in S]
assert private == [8,7,7,7,8,7,7,7,7,7,8,4,4]
rho = {x: x if x in S else T[next(i for i,s in enumerate(S) if edge(x,s))] for x in V}
assert all(rho[x] == x for x in S + T)
pairs = list(combinations(V, 2))
assert all(edge(x,y) or not edge(rho[x],rho[y]) for x,y in pairs)
print("S-T matching, dominance and all pairwise retraction checks PASS:",len(V),len(pairs))
print("neighbor counts:",dict(sorted(Counter(ds.values()).items())))
print("private counts:",private)
