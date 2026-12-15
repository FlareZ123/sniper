"""Exact finite proof of the one-color and cross-color inequalities in
clebsch-core-extension-agent147.md.  Standard library only, no solver."""
from itertools import permutations, combinations
from functools import reduce
from math import comb

S = [(1,2,4,8,15),(3,5,7,10,11),(6,9,12,13,14)]
V = set(range(16))
N = [[{i^s for s in ss} for i in range(16)] for ss in S]
# All 1920 checked graph automorphisms of color 0, not a premise that
# these are the full automorphism group.
G = []
for p in permutations(S[0]):
    m = [reduce(int.__xor__, (p[j] for j in range(4) if (i>>j)&1), 0)
         for i in range(16)]
    assert m[15] == p[4] and sorted(m) == list(range(16))
    for t in range(16):
        g = tuple(x^t for x in m)
        assert all({g[j] for j in N[0][i]} == N[0][g[i]] for i in V)
        G.append(g)
assert len(set(G)) == 1920

# P is the pure set; T is a set of outside rows summed with weight 1/d.
# Coverage on each outside variable <= d, RHS >= d*(6-|P|).
C = [
([0],[3,5,6,7,9,10,11,12,13,14],4),
([0,1],[6,7,12,13],2),
([0,3],[9,10,13,14],2),
([0,1,2],[4,7,8,11],2),
([0,1,6],[10,11,12,13],2),
([0,3,5],[8,9,14,15],2),
([0,1,2,3],list(range(4,16)),5),
([0,1,2,4],[7],1),
([0,1,2,5],[9,11,12,14],2),
([0,1,2,7],[10,11,12,13],2),
([0,1,6,7],[10,11,12,13],2),
([0,1,6,10],[11,12,13],2),
([0,3,5,6],[8,11,12,15],2),
([0,3,5,9],[14],1),
([0,1,2,3,4],[8,9,14,15],2),
([0,1,2,4,7],[9,10,13,14],2),
([0,1,2,4,8],[14],1),
([0,1,2,4,9],[7],1),
([0,1,2,5,6],[8,11,12,15],2),
([0,1,2,5,10],[6,7,9,11,12,15],3),
([0,1,2,5,11],[12],1),
([0,1,2,7,11],[12],1),
([0,1,6,7,10],[11,12,13],2),
([0,1,6,10,12],[7],1),
]
seen = set()
for pp,tt,d in C:
    P,T = set(pp),set(tt)
    assert len(T)==len(tt) and T <= V-P
    assert all(sum(j==i or j in N[0][i] for i in T)<=d for j in V-P)
    assert sum(2-len(N[0][i]&P) for i in T)>=d*(6-len(P))
    orb={frozenset(g[i] for i in P) for g in G}
    assert not (orb&seen)
    assert all(not any(Q==N[0][i] for i in V) for Q in orb)
    seen |= orb
stars={frozenset(N[0][i]) for i in V}
assert len(stars)==16 and not (seen&stars)
assert seen|stars == {frozenset(P) for k in range(1,6) for P in combinations(V,k)}
print("PASS: 24 exact weighted-cover certificates, 6884 nonempty pure sets of sizes 1..5, 16 star exceptions")

# Color rotation and translations extend both claims to all colors/centers.
R = [0,3,5,6,10,9,15,12,11,8,14,13,1,2,4,7]
assert sorted(R)==list(range(16))
assert all(R[i^j]==R[i]^R[j] for i in V for j in V)
assert all({R[s] for s in S[c]}==set(S[(c+1)%3]) for c in range(3))
# Distinct-color stars at distinct centers intersect.
assert all(N[c][i]&N[d][j] for c in range(3) for d in range(3)
           if c!=d for i in V for j in V if i!=j)
# With f=0 on the color-0 star at 0, four closed-neighborhood constraints
# for another color cover all remaining entries once except one entry 3x.
for c,T,j0 in [(1,[1,2,4,7],7),(2,[2,4,8,14],14)]:
    for j in V-N[0][0]:
        assert sum(j==i or j in N[c][i] for i in T)==(3 if j==j0 else 1)
print("PASS: cross-star intersection and no-pure mass >=6 inequalities")
