"""Exact certificate for the two induction obstructions, standard Python."""
from itertools import combinations, product
from functools import lru_cache

A = (158,157,203,71,163,208,44,55)
n = len(A)
E = {(i,j) for i,j in combinations(range(n),2) if A[i] >> j & 1}
H = set(combinations(range(n),2)) - E
assert len(E) == 17 and H
assert all(not all(tuple(sorted(e)) in H for e in combinations(t,2))
           for t in combinations(range(n),3))
layers = (80,40,128,4,2,1)
R = set(range(n))
for mask in layers:
    S = {i for i in R if mask >> i & 1}
    assert len(S) == mask.bit_count()
    assert not any(e in E for e in combinations(sorted(S),2))
    assert not any(all(e not in E for e in combinations(t,2))
                   for t in combinations(sorted(R),len(S)+1))
    R -= S
assert not R
assert sum(i*mask.bit_count() for i,mask in enumerate(layers)) == 16
def cycle_edges(c):
    return {tuple(sorted((c[i],c[(i+1)%len(c)]))) for i in range(len(c))}
c1=cycle_edges([0,5,2,4,6]); c2=cycle_edges([5,1,6,7,3])
assert c1 <= H and c2 <= H and not c1 & c2
P={2,3,6}
assert sum((i in P)==(j in P) for i,j in H)==2
print("8-vertex arbitrary-layer obstruction: completion=2, slack=1")

for a in range(3,30):
    w=[a,a+1,a,a,a]
    def cost(w):
        return min(sum(w[i]*w[(i+1)%5] for i in range(5)
                       if colors[i]==colors[(i+1)%5])
                   for colors in product(range(2),repeat=5))
    assert cost(w)==a*a
    vals=[]
    for i in range(5):
        v=w.copy(); v[i]-=1; v[(i+1)%5]-=1
        D=w[(i+3)%5]
        vals.append((D,D+cost(v)))
    Dmax=max(x[0] for x in vals)
    assert Dmax==a+1
    assert max(z for d,z in vals if d==Dmax)==a*a-a+2<a*a
    assert max(z for _,z in vals)>=a*a
print("weighted C5 maximum-degree attachment obstruction: all a=3..29")
