"""Exact certificate for a negative answer to Problem 1.12."""
from itertools import permutations, product
from collections import Counter
E=((0,4),(0,8),(0,1),(0,3),(1,4),(1,2),(1,6),(2,6),(2,7),(3,6),(3,7),(3,8),(4,5),(5,8),(5,6),(6,7))
n=9
P=tuple(permutations(range(3)))
assert P[0]==(0,1,2)
T=((0,4),(0,8),(0,1),(0,3),(1,2),(1,6),(2,7),(4,5))
assert set(T)<=set(E) and len(T)==n-1
seen={0}
for u,v in T:
    assert u in seen and v not in seen
    seen.add(v)
assert seen==set(range(n))
R=tuple(e for e in E if e not in T)
assert len(R)==8
colors=[c for c in product(range(3),repeat=n) if all(c[u]!=c[v] for u,v in T)]
assert len(colors)==3*2**(n-1)
masks=[[sum(1<<i for i,c in enumerate(colors) if c[v]!=p[c[u]]) for p in P] for u,v in R]
full=(1<<len(colors))-1
bad=[];hist=Counter()
def visit(i,mask,seq):
    if i==len(R):
        hist[mask.bit_count()]+=1
        if not mask:bad.append(seq)
        return
    for j,M in enumerate(masks[i]):
        visit(i+1,mask&M,seq+(j,))
visit(0,full,())
assert sum(hist.values())==6**8
assert bad==[(0,)*8]
assert all(hist[i]==0 for i in (1,2,3))
assert hist[4]==63
witnesses=("012202011","012221010","001110202","010020211","012212011","011120202","012220101","010121022","010120202","010220211","010120212","012221012","012222011","012221011","012220011","010120222")
assert len(witnesses)==len(E)
for e,c in zip(E,witnesses):
    assert set(c)<=set("012") and len(c)==n
    assert {f for f in E if c[f[0]]==c[f[1]]}=={e}
assert set(range(n))=={u for e in E for u in e}
twist=(4,5); T4=(1,0,2,3)
ordinary=contracted=twisted=0
for c in product(range(4),repeat=n):
    if all(c[u]!=c[v] for u,v in E if (u,v)!=twist):
        u,v=twist
        if c[u]!=c[v]:ordinary+=1
        else:contracted+=1
        if c[v]!=T4[c[u]]:twisted+=1
assert (ordinary,contracted,twisted)==(1512,456,1488)
print("Normalized full 3-fold covers:",sum(hist.values()),"unique bad:",bad)
print("Nonzero covers with minimum count:",hist[4],"at count 4")
print("Ordinary, contraction, twisted 4-counts:",ordinary,contracted,twisted)
print("PASS: robust 4-critical, strict DP deficit at palette four")
