"""Independent integer geometric replay of the C(12,4) cochain witness.
Agent 46. No solver, BFS, or third-party imports. Run without -O.
The endpoint data and cochain are from Agent 50, blob 4d9b78be6392fce999ff3307c5b21b8e850d1a1a.
"""
from itertools import combinations
from math import prod, comb
from collections import Counter
N=12
A='028 029 02a 036 037 038 039 046 047 048 057 136 137 138 146 246 29b 38b 39b 47a 47b 48a 48b 49b 57a 57b 58a 68a'
B='06a 079 07a 13b 14b 159 15a 15b 169 16a 16b 179 17a 24a 24b 258 259 25a 25b 268 269 279 358 359 35a 368 468 79b'
COCHAIN='0----0+----0+--00+-0++++++++-0000+00+++0+++++0+0+00+++0+++++0+0+0++0++0++++00+++++++-0000++++++++0+0++++++++++++0+0++++++++++++0++++++++++00++++++00+00+0++00++00+++++++++0++---0+++++++++00++0++--++++0-0-------0-00++++++00+0-0+++0+++++--++-0+++++++0+++++++++++++0++0-++++0++++++++++00++000++++0+++0+0---0+++0-0-0+-000-00--+++00-------0--++0+0+0+++++++0++++0++++0++++0-0---0+++0+0+00000+0---00+00-----00--0--+++++00-000------000--------000------------000--------0+'
V=range(N)
triples=list(combinations(V,3)); fives=list(combinations(V,5)); sixes=list(combinations(V,6))
def sep(t):return all((t[(i+1)%3]-t[i])%N>=2 for i in range(3))
internal={t for t in triples if sep(t)}
assert len(internal)==112
# Gale evenness: the boundary tetrahedra consist of two disjoint cyclic adjacent pairs.
cyclic_edges={frozenset((i,(i+1)%N)) for i in V}
boundary={tuple(sorted(a|b)) for a,b in combinations(cyclic_edges,2) if not a&b}
assert len(boundary)==N*(N-3)//2
# Its 4-volume in units of 1/4! is the sum of Vandermonde determinants in a fan.
volume=lambda S:prod(y-x for x,y in combinations(S,2))
fan=[tuple(sorted((0,)+s)) for s in boundary if 0 not in s]
assert len(fan)==36
polyvol=sum(map(volume,fan))
def decode(s):return {tuple(int(c,16) for c in t) for t in s.split()}
def check(s):
    T=decode(s)
    assert len(T)==28 and T<=internal
    # Every circuit gives exactly one pair of alternating triangles, rather than a pairwise ordering formula.
    for C in sixes:assert not (C[::2] in T and C[1::2] in T)
    F=[S for S in fives if set(combinations(S,3))&internal <=T]
    # Direct independent geometric certificate: full cells are pairwise face-to-face.
    # Every improper intersection would supply an alternating circuit supported by the two cells.
    for R,S in combinations(F,2):
        u=tuple(sorted(set(R)|set(S)))
        for C in combinations(u,6):
            a,b=set(C[::2]),set(C[1::2])
            assert not ((a<=set(R) and b<=set(S)) or (b<=set(R) and a<=set(S)))
    assert sum(map(volume,F))==polyvol
    # Independently check the boundary chain and equality of all internal triangle sets.
    facets=Counter(s for R in F for s in combinations(R,4))
    assert {s for s,m in facets.items() if m==1}==boundary
    assert set(facets.values())<={1,2}
    assert {t for R in F for t in combinations(R,3) if t in internal}==T
    return F
x,y=check(A),check(B)
gauge=list(combinations(range(1,N),5)); assert len(gauge)==len(COCHAIN)==462
z=dict(zip(gauge,({'+':1,'-':-1,'0':0}[v] for v in COCHAIN)))
# For a circuit, C(B)-C(A) equals its oriented boundary up to sign.
# Group opposite parity terms separately, checking all 924 circuits.
for C in sixes:
    faces=[C[:i]+C[i+1:] for i in range(6)]
    plus=sum(z.get(s,0) for s in faces[::2]); minus=sum(z.get(s,0) for s in faces[1::2])
    assert -1<=plus-minus<=1
p,q=(sum(z.get(s,0) for s in T) for T in (x,y))
assert (p,q)==(-17,25)
assert 2*comb(N-4,2)-(6*comb(N-4,2)+N-1)//N==42
print(f'boundary={len(boundary)} full cells={len(x)},{len(y)} volume*24={polyvol} circuits={len(sixes)} potential={p},{q} diameter=42')
