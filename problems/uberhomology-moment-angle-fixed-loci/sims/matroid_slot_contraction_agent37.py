"""Exact certificate for the 11-slot rank-five positive-weight construction."""
from itertools import combinations
from sympy import zeros
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

V = [0, 1, 2, 3, 4, 5, 6, 9, 12, 17, 18]
E = [e for e in combinations(V, 2) if (e[0] ^ e[1]).bit_count() in (1, 4)]
assert len(E) == 20
seen = {V[0]}
while True:
    new = seen | {v for u, v in E if u in seen} | {u for u, v in E if v in seen}
    if new == seen:
        break
    seen = new
assert seen == set(V)
# The crosscut on the twenty edge blocks has complete 1-skeleton;
# its triangles are exactly triples of graph edges with <=4 endpoints.
chords = list(combinations(range(1, len(E)), 2))
idx = {e:i for i,e in enumerate(chords)}
T = [(i,j,k) for i,j,k in combinations(range(len(E)),3)
     if len(set(E[i] + E[j] + E[k])) <= 4]
B = zeros(len(chords),len(T))
for col,(i,j,k) in enumerate(T):
    B[idx[j,k],col]=1
    if i:
        B[idx[i,k],col]=-1
        B[idx[i,j],col]=1
D = smith_normal_form(B,domain=ZZ)
ds = [abs(D[i,i]) for i in range(min(D.shape))]
assert ds.count(1)==160 and ds.count(2)==1 and ds.count(0)==10
assert len(ds)==171 and len(T)==180
print('slots',V,'edges',E)
print('crosscut: 20 vertices, 171 cycle generators, 180 triangles')
print('Smith diagonal 1^160, 2, 0^10; H_1 = Z^10 + Z/2')
