from itertools import product,permutations
W=list(product(range(3),repeat=3))
N=[{i for i,y in enumerate(W) if all(a!=b for a,b in zip(x,y))} for x in W]
A=((0,13),(1,24),(3,20),(9,8),(17,18),(23,6),(25,2))
B=tuple(sorted((26,13) if e==(0,13) else e for e in A))
C=tuple(sorted((A,B)))
for M in C:
    assert all(b in N[a] for a,b in M)
    assert all(v not in N[a] and b not in N[u] for i,(a,b) in enumerate(M) for u,v in M[i+1:])
    assert len(set.union(*(N[a] for a,b in M)))==27 and len(set.union(*(N[b] for a,b in M)))==27
    moves=set()
    for i,(a,b) in enumerate(M):
        for x in N[b]-set.union(*(N[v] for k,(u,v) in enumerate(M) if k!=i)):
            if x!=a:moves.add(tuple(sorted(M[:i]+((x,b),)+M[i+1:])))
        for y in N[a]-set.union(*(N[u] for k,(u,v) in enumerate(M) if k!=i)):
            if y!=b:moves.add(tuple(sorted(M[:i]+((a,y),)+M[i+1:])))
    assert moves==set(C)-{M}
P=list(permutations(range(3)))
orbit=set()
for p in P:
    for labels in product(P,repeat=3):
        m=[W.index(tuple(labels[i][x[p[i]]] for i in range(3))) for x in W]
        for flip in (False,True):
            orbit.add(tuple(sorted(tuple(sorted((m[b],m[a]) if flip else (m[a],m[b]) for a,b in M)) for M in C)))
assert len(orbit)==216
print("Explicit live component PASS; orbit size",len(orbit))
