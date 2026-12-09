"""Exact finite checks for the fixed-isolator obstruction; Python 3, no dependencies."""
from itertools import combinations

E = [(u,v) for a in (1,4,7) for u,v in
     [(0,a),(a,a+1),(a,a+2),(a+1,a+2),(a+1,a+2)]]
G = [set() for _ in range(30)]
def add(u,v):
    assert u != v and v not in G[u]
    G[u].add(v); G[v].add(u)
for i,(u,v) in enumerate(E):
    add(u,15+i); add(v,15+i); add(10+i//3,15+i)
assert all(len(a)==3 for a in G)
seen={0}
while True:
    nxt=seen.union(*(G[v] for v in seen))
    if nxt==seen: break
    seen=nxt
assert len(seen)==30
S=set(range(10,15))
def closed(D):
    return set(D).union(*(G[v] for v in D))
def dominates(D):
    return len(closed(D))==30
def isolates(D):
    U=set(range(30))-closed(D)
    return all(not (G[v]&U) for v in U)
assert isolates(S)
assert all(not isolates(D) for D in combinations(range(30),4))
assert all(not dominates(S.union(D))
           for D in combinations(set(range(30))-S,5))
assert dominates(S|{6,9,15,18,21,26})
assert dominates({0,3,8,12,16,20,24,27})
best=0
for mask in range(1<<15):
    used=set()
    for i,(u,v) in enumerate(E):
        if mask>>i&1:
            if u in used or v in used: break
            used.update((u,v))
    else:
        best=max(best,len(used)//2)
assert best==4
print("PASS: minimum isolator=5; matching=4; minimum extension=11; dominating witness=8")
