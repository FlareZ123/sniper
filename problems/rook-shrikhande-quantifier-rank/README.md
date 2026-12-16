# P3738: first-order quantifier rank of the rook–Shrikhande separation

**Status:** exact answer 4 by standard strongly regular graph and Ehrenfeucht–Fraïssé arguments. Classical-method resolution; no original count claimed.

TheoremDB [computation-ready index](https://theoremdb.org/problems/?collection=computation-ready) lists P3738, dated 2026-08-22, as open in the snapshot retrieved 2026-11-30: in the first-order language with a single adjacency relation, find the least quantifier rank of a sentence true on the 4 by 4 rook graph R and false on the Shrikhande graph S.

## Upper bound

R has a four-clique (one row). Represent S as the Cayley graph of Z_4² with connection set D={(1,0),(1,1),(0,1),(3,0),(3,3),(0,3)}. In the listed cyclic order, D induces a 6-cycle: a direct modular subtraction shows the only adjacent pairs in D are consecutive, including the last and first. Thus the neighborhood of any vertex is a 6-cycle, by translation. A four-clique would require a triangle in a neighborhood, impossible.

The sentence exists x1 exists x2 exists x3 exists x4 such that all six pairs are adjacent has quantifier rank 4, and separates R from S.

## Lower bound and general lemma

Both graphs are strongly regular with parameters (16,6,2,2). For R this follows directly from its row/column adjacency: adjacent vertices share the other two vertices of their row or column; nonadjacent vertices share the two cross intersections. For S the 30 ordered differences of distinct elements of D contain each of the 15 nonzero group elements exactly twice (see the small direct check below). Therefore every two distinct vertices have exactly two common neighbors.

In fact any two simple strongly regular graphs with the same parameters (n,k,lambda,mu) satisfy precisely the same sentences of quantifier rank <=3. In the three-round EF game, Duplicator matches the first vertex arbitrarily, and the second according to equality and adjacency to the first. If the first two chosen vertices are distinct, let e be 1 if adjacent, else 0, and c=lambda if e=1 else mu. Of the remaining n-2 vertices, the four adjacency profiles relative to the ordered pair have sizes c, k-e-c, k-e-c, n-2-2(k-e)+c. These sizes match in the two structures. A third choice of a previously selected vertex can be copied, and a new vertex can be matched in the corresponding nonempty profile. If the first two choices coincide, the one-point partition has sizes 1,k,n-1-k and likewise matches. This strategy handles choices in either graph and preserves equality and adjacency. The EF theorem gives agreement on rank at most 3. Hence the minimum rank is exactly 4.

A stronger classical consequence is indistinguishability in three-variable first-order logic with counting quantifiers, without a rank restriction. At any quantifier step at most two other variable values are held fixed. The same profile cardinalities, including separate equality classes, provide a bijection matching atomic types of all possible replacement values. Induction on formulas (including counting quantifiers) then proves the claim. This does not conflict with the rank-four witness, which uses four variables.

## Reproducible finite check

```python
from collections import Counter
D=[(1,0),(1,1),(0,1),(3,0),(3,3),(0,3)]
def sub(a,b): return tuple((x-y)%4 for x,y in zip(a,b))
cnt=Counter(sub(a,b) for a in D for b in D if a!=b)
assert cnt=={(i,j):2 for i in range(4) for j in range(4) if (i,j)!=(0,0)}
for i,a in enumerate(D):
    assert {j for j,b in enumerate(D) if sub(a,b) in D}=={(i-1)%6,(i+1)%6}
```

The corresponding direct modular difference check was executed, and all 15 counts were 2; the induced neighbor graph was exactly the stated cycle.

## Prior art and interpretation

The strongly regular parameters and local triangle/hexagon distinction are established (see https://aeb.win.tue.nl/graphs/srg/srgtab1-50.html and the standard Shrikhande/rook graph descriptions). The EF theorem and three-pebble counting arguments are standard finite model theory. No claim of research-level novelty is made, and no independent review or Lean formalization has been completed. The exact directory question is mathematically answered; do not count it as a breakthrough merely because its directory entry was labeled open.
