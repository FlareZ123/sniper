from itertools import product, combinations
from collections import Counter
S = "12101 01120 11210 02000 10022 00202 10220 00211 02212 01021 11012 00112 10010 12222 11202".split()
T = "00212 10011 00002 10111 02210 11011 01112 12022 10120 10110 00221 11200 01121 00000 02010".split()
V = ["".join(w) for w in product("01", *["012"]*4)]
def edge(a,b):
    return all(x!=y for x,y in zip(a,b))
assert len(S)==len(T)==15 and len(set(S+T))==30
assert set(S+T)<=set(V)
assert all(not edge(a,b) for A in [S,T] for a,b in combinations(A,2))
assert all(edge(s,t)==(i==j) for i,s in enumerate(S) for j,t in enumerate(T))
d={x:sum(edge(x,s) for s in S) for x in V}
assert {x for x in V if d[x]==0}==set(S)
assert Counter(d.values())=={0:15,1:76,2:54,3:13,4:3,5:1}
r={x:x if x in S else T[next(i for i,s in enumerate(S) if edge(x,s))] for x in V}
assert all(r[x]==x for x in S+T)
assert all(edge(x,y) or not edge(r[x],r[y]) for x,y in combinations(V,2))
print("PASS",len(V),len(list(combinations(V,2))))
