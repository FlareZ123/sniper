"""Independent exact check of A74 Q8.12 candidate; Python standard library."""
from itertools import combinations
from fractions import Fraction

E = [(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4)]
R = [(0,1,2),(3,4,5),(6,7),(6,3,0),(4,7,1),(2,5)]
N = 6
all_edges = set(range(len(E)))

def components(edges):
    groups = [{u} for u in range(N)]
    for i in edges:
        u,v = E[i]
        a,b = next(g for g in groups if u in g),next(g for g in groups if v in g)
        if a != b:
            groups.remove(a); groups.remove(b); groups.append(a|b)
    return groups

def jaeger(T):
    first = {}
    start = (4,1)
    u,e = start
    for _ in range(2*len(E)):
        assert (u,e) not in first
        first[u,e] = len(first)
        a,b = E[e]
        assert u in (a,b)
        if e in T:
            u = a+b-u
        i = R[u].index(e)
        e = R[u][(i+1)%len(R[u])]
    assert (u,e) == start
    return all(first[E[e][0],e] < first[E[e][1],e] for e in all_edges-T)

def compatible(T,U):
    groups = components(T&U)
    idx = {u:i for i,g in enumerate(groups) for u in g}
    D = {(idx[E[e][0]],idx[E[e][1]]) for e in T-U} | {(idx[E[e][1]],idx[E[e][0]]) for e in U-T}
    # Transitive closure detects directed cycles, including self-loops.
    for k in range(len(groups)):
        D |= {(a,b) for a,b in [(a,b) for a in range(len(groups)) for b in range(len(groups))] if (a,k) in D and (k,b) in D}
    return all((a,a) not in D for a in range(len(groups)))

def determinant(A):
    A = [[Fraction(x) for x in row] for row in A]
    det = Fraction(1)
    for i in range(len(A)):
        k = next((k for k in range(i,len(A)) if A[k][i]),None)
        if k is None: return 0
        if k != i:
            A[i],A[k] = A[k],A[i]; det = -det
        a = A[i][i]; det *= a
        A[i] = [x/a for x in A[i]]
        for k in range(i+1,len(A)):
            a = A[k][i]; A[k] = [x-a*y for x,y in zip(A[k],A[i])]
    return det

trees = [set(T) for T in combinations(all_edges,5) if len(components(T))==1]
J = [T for T in trees if jaeger(T)]
B = {frozenset(all_edges-T) for T in J}
assert len(trees)==36 and len(J)==5
assert B=={frozenset((3,4,7)),frozenset((2,4,7)),frozenset((0,3,4)),frozenset((0,2,7)),frozenset((0,2,3))}
assert all(compatible(T,U) for T,U in combinations(J,2))
for T in J:
    # Root polytope coordinates (-r_0,-r_1,r_3,r_4) are integral affine coordinates.
    P = [[int(a==0),int(a==1),int(b==3),int(b==4)] for a,b in (E[e] for e in sorted(T))]
    assert abs(determinant([[a-b for a,b in zip(row,P[0])] for row in P[1:]]))==1
# Reconstruct the lower-rank feasible family problem independently.
# A pair must have a feasible extension in every base not containing it.
V = set.union(*(set(b) for b in B))
P = [frozenset(p) for p in combinations(V,2) if any(frozenset(p)<=b for b in B)]
allowed = [p for p in P if all(any(p|{e} in B for e in b-p) for b in B)]
assert set(allowed)=={frozenset((0,2)),frozenset((2,7)),frozenset((7,4)),frozenset((4,3)),frozenset((3,0))}
# For each possible first singleton, choose all potential subsets of allowed pairs.
# Accessibility and augmentation force some pair and singleton contradiction.
feasible_count = 0
for mask in range(1<<len(allowed)):
    pairs = [p for i,p in enumerate(allowed) if mask>>i&1]
    if not all(any(p<=b for p in pairs) for b in B): continue
    for smask in range(1,1<<len(V)):
        singles = [frozenset((v,)) for i,v in enumerate(sorted(V)) if smask>>i&1]
        if not all(any(s<=p for s in singles) for p in pairs): continue
        F = [frozenset()]+singles+pairs+list(B)
        FF = set(F)
        if all(any(y|{e} in FF for e in x-y) for x in F for y in F if len(x)>len(y)):
            feasible_count+=1
assert feasible_count == 0
print('PASS: 36 trees, exact 5 Jaeger complements, 10 acyclic pair quotients, 5 unit determinants, 0 greedoids (forced allowed pairs)')
