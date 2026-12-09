from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement

T = ((0,1,4),(0,3,20),(0,7,18),(1,5,11),(1,14,19),(2,6,11),
     (2,14,18),(3,11,15),(3,17,19),(4,6,12),(5,7,13),(5,10,16),
     (6,13,17),(7,12,15),(8,9,15),(8,16,17),(9,13,20),(10,12,14))
z = (-16,-44,-28,-48,60,21,5,40,-22,-3,13,23,-65,-61,52,25,-34,56,-24,-8,64)
n = 21
V = set(range(n))
E = set(e for t in T for e in combinations(t,2))
N = [set(v for v in V if tuple(sorted((u,v))) in E) for u in range(n)]
assert len(E) == 54 and set.union(*map(set,T)) == V
assert {s for s in combinations(range(n),3) if all(e in E for e in combinations(s,2))} == set(T)
assert all(len(N[u] & N[v]) == 1 for u,v in E)
assert all(sum(z[v] for v in t) == 0 for t in T)
assert all(225 < 300+x < 450 for x in z)
forbidden = [s for k in (1,2,3) for s in combinations(range(n),k) if s not in T]
assert len(forbidden)==1543 and all(sum(z[v] for v in s)!=0 for s in forbidden)
zero = [s for k in (1,2,3) for s in combinations_with_replacement(range(n),k) if sum(z[v] for v in s)==0]
assert set(zero)==set(T)|{(2,2,17)}
coef = (1,0,-1,0,-1,1,1,-1,1,-1,0,0,0,1,0,0,0,0)
assert sum(coef)==1
assert [sum(coef[i] for i,t in enumerate(T) if v in t) for v in range(n)] == [2*(v==2)+(v==17) for v in range(n)]

# Count maximal stable sets of Q via exhaustive binary-mask scan, independent of the transversal test.
A=[sum(1<<v for v in row) for row in N]
full=(1<<n)-1
M=[sum(1<<v for v in t) for t in T]
H=[sum(1<<j for j,t in enumerate(M) if t>>v&1) for v in range(n)]
ind=bytearray(1<<n); ind[0]=1
maximal=0
for s in range(1,1<<n):
    b=s&-s; v=b.bit_length()-1
    if not ind[s^b] or (s^b)&A[v]: continue
    ind[s]=1
    dominated=s
    rest=s
    while rest:
        q=rest&-rest; rest^=q; dominated |= A[q.bit_length()-1]
    maximal += dominated==full
assert maximal == 196

# Branch on the first uncovered vertex, not on all 2^18 masks.
covers=set(); visited=set()
def cover(c, covered):
    if c in visited: return
    visited.add(c)
    if covered==full:
        selected=[M[j] for j in range(len(T)) if c>>j&1]
        if all(any(sum(bool(t&b) for t in selected)==1 for b in (1<<v for v in range(n) if t0>>v&1)) for t0 in selected):
            covers.add(c)
        return
    v=((full^covered)&-(full^covered)).bit_length()-1
    for j in range(len(T)):
        if H[v]>>j&1: cover(c|(1<<j),covered|M[j])
cover(0,0)
assert len(covers)==198

# Test existence of a stable transversal through a specified vertex directly.
@lru_cache(None)
def trans(c, forbidden):
    if not c: return True
    j=min((j for j in range(len(T)) if c>>j&1),key=lambda j:(M[j]&~forbidden).bit_count())
    opts=M[j]&~forbidden
    while opts:
        b=opts&-opts; opts^=b; v=b.bit_length()-1
        if trans(c&~H[v],forbidden|A[v]): return True
    return False
bad=Counter()
for c in covers:
    missing=next((v for v in range(n) if not trans(c&~H[v],A[v])),None)
    assert missing is not None
    bad[missing]+=1
counts=[bad[v] for v in range(n)]
assert counts==[45,24,17,18,13,13,36,9,0,3,0,1,0,4,9,3,1,2,0,0,0]

# Explicit normality witness for previously published G22, on the root C_11(1,3).
R={tuple(sorted((v,(v+d)%11))) for v in range(11) for d in (1,3)}
W=[((0,1),(3,4),(5,6),(7,8),(9,10)),((0,3),(1,4),(5,8),(6,9),(7,10)),
   ((0,8),(1,9),(3,6),(4,5),(7,10)),((0,10),(1,9),(3,4),(5,8),(6,7)),
   ((1,2),(3,4),(5,6),(7,10),(8,9)),((1,9),(2,10),(3,6),(4,7),(5,8)),
   ((1,4),(2,3),(5,6),(7,8),(9,10)),((1,4),(2,5),(3,6),(7,8),(9,10))]
assert set.union(*map(set,W))==R
for w in W:
    vertices=set(v for e in w for v in e)
    assert len(vertices)==10 and set(range(11))-{0,2}<=vertices
print('PASS: 18 triangles, 54 edges, 1543 forbidden subsets, 196 maximal stable sets, 198 minimal covers, 8 prior-art matching witnesses; unique repeated zero multiset (2,2,17)')
print('missing counts:',counts)
