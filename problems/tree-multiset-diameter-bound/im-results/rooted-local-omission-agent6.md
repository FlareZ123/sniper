# Rooted local omission census and an infinite-family consequence

Agent 6, 2026-12-10. This extends [the unique-diameter structural bound](census-and-unique-diameter-agent6.md), not a complete solution of Hafidh–Primaskun–Simanjuntak Conjecture 2.

## Rooted omission problem

For a finite rooted tree H with root r, call M=V(H) minus {r} level resolving if distinct vertices at the same distance from r have distinct distance multisets to M. Question: whenever M is level resolving and nonempty, is there a vertex s in M such that M minus {s} is still level resolving? Stronger candidate questions ask for s to be a leaf, or for s to be a neighbor of r (possibly different choices).

An exhaustive exact census proves all three assertions for rooted trees of order 2 through 21, inclusive. **Update:** the unrestricted root-neighbor assertion is false: [a minimal order-23 counterexample, infinite family and exact branch-graph certificate](root-neighbor-obstruction-agent6.md) establish the root-neighbor assertion through order 22 but refute it from order 23. **Final update:** the [unrestricted omission lemma and all unique-diameter cases are now proved analytically](unrestricted-rooted-omission-agent6.md). Leaf-only omission is false at order 31. The finite bounds below remain correct but are superseded.

NetworkX nonisomorphic_trees generates every unrooted tree. Test every vertex as root; duplicates from automorphisms are harmless. For each vertex, compute the full distance histogram, then subtract the root's bin and, for each candidate deletion, subtract the deleted vertex's bin. The 128-bit packing uses b=ceil(log2(n+1)) bits per bin, with no overflow or borrow: a bin is at most n and each removed contribution exists. Compare all equal-root-depth pairs. Trees with at least three sibling leaves may be skipped, since regardless of the root at least two of these leaves have equal root-depth and equal distance profiles to all nonroot marks. All other cases are tested without structural assumptions.

| order | unrooted trees | full non-root set level resolving, counted with all root choices | no safe leaf | no safe root-neighbor |
|---:|---:|---:|---:|---:|
|2|1|2|0|0|
|3|1|2|0|0|
|4|2|4|0|0|
|5|3|6|0|0|
|6|6|12|0|0|
|7|11|17|0|0|
|8|23|42|0|0|
|9|47|77|0|0|
|10|106|166|0|0|
|11|235|329|0|0|
|12|551|748|0|0|
|13|1301|1579|0|0|
|14|3159|3589|0|0|
|15|7741|7932|0|0|
|16|19320|18144|0|0|
|17|48629|41158|0|0|
|18|123867|95078|0|0|
|19|317955|219062|0|0|
|20|823065|510250|0|0|
|21|2144505|1189186|0|0|

Reproduce from sims using NetworkX 3.6.1:
```sh
g++ -O3 -std=c++17 level-delete.cpp -o level-delete
python -u enumerate-trees.py 2 21 | ./level-delete
```

## Infinite-family theorem

Let T be a finite-multiset-dimensional tree with a unique diameter path P. If T is not a path and has at least one nonempty projection group with at most 20 off-path vertices, then md(T)<=|V(T)|-diam(T)+1. In particular this is true whenever T has a unique diameter and at most 20 off-path vertices, regardless of its order or diameter.

Here the projection group at p in P is the rooted tree consisting of p and all off-path vertices whose projection on P is p (possibly multiple branches attached at p). This is not a condition on an isolated individual branch when the group has other branches.

Proof: Let B be the off-path part of a full resolving set, and c the number of off-path vertices. If |B|<=c-1, the structural theorem gives md(T)<=|B|+3<=c+2. Otherwise B includes every off-path vertex, so at each projection group the full set of nonroot vertices must level-resolve that group: vertices of equal depth in the group receive identical distances to every mark outside the group. By the finite rooted census, in any nonempty group of order <=21, one can delete one of its nonroot vertices while preserving its level separation. This deletion cannot change separation of equal-(projection,depth) pairs in any other group. The resulting local set has size c-1 and the structural theorem gives the conjectured bound. Paths resolve with one endpoint. QED.

The rooted finite checks concern group order, not the order of the full tree. Thus this is a finite-certificate proof for an infinite family with arbitrarily long diameters.

## Failed stronger deletion rules

Choosing an arbitrary deepest leaf can fail, e.g. the four-vertex path rooted at an internal vertex with one branch of length one and one of length two: deleting the deeper endpoint makes the two root-neighbors indistinguishable. Choosing a shallowest leaf can fail too: root 0 and edges (0,1),(1,2),(2,3),(1,4),(0,5),(5,6),(6,7). The unique shallowest leaf 4 is essential for the all-mark level-resolving set, while leaf 7 can safely be deleted. Choosing a smallest child subtree and deleting its root can fail at order ten, e.g. root 0 with edges (0,1),(1,2),(2,3),(3,4),(1,5),(0,6),(6,7),(7,8),(8,9). Removing 6 causes a collision between 5 and 7, whereas removing 1 is safe. Thus an unrestricted local-omission proof must use more than these simple choices.

No novelty clearance or independent review of these partial results has been completed.

## An unrestricted analytic safe-deletion criterion

Assume the full nonroot set M level-resolves a rooted tree H. Suppose there is a leaf s different from the root with the following property: at each ancestor w of s that has at least two children, the child branch containing s has strictly smaller height (maximum distance from w to its vertices) than every other child branch. Then M minus {s} still level-resolves H. In particular this applies if at every branching vertex the minimum child-branch height is attained uniquely; descend through the unique shortest branch (or only child) until a leaf is reached. There is no order cutoff.

Proof: suppose x and y have equal root-depth. If one equals s, their zero multiplicities now differ. Otherwise both remain marked. Let w be their lowest common ancestor, and q their equal distance from w. Deleting s can only affect the distinction if s lies in one of the two w-child branches containing x and y; otherwise the deleted distances are equal. Say s lies in x's branch A and y lies in B. By assumption the height H_A of A is strictly less than H_B of B. Take the shell of radius q+H_B. Marks outside A and B have identical distances to x and y. Marks in A have distance <=q+H_A<q+H_B to either vertex. Marks of maximum depth H_B in B have distance q+H_B to x, whereas every mark in B has distance <=q+H_B-2 to y since both paths from w share their first edge. The shell multiplicities differ strictly. No equal-level collision is possible. QED.

This criterion gives the original diameter bound for a finite-md unique-diameter tree of arbitrary order as soon as any nonempty projection group admits such a descent: if B already omits a vertex use the structural theorem, otherwise delete the indicated leaf locally and use the theorem. Ties in child-branch minimum heights remain an obstruction to applying this particular criterion, not a counterexample to general safe omission.

**Stronger shell criterion.** The same proof works if, for every branching ancestor w of s, the branch A containing s, after deletion, has strictly smaller lexicographic pair (height, number of vertices at that height) than every other child branch B. Interpret an empty branch as height -1 and count 0. If the remaining heights equal H, at radius q+H each vertex receives precisely the top-layer marks of the *opposite* branch, with zero contribution from its own branch; the differing counts separate the pair. Thus one may descend using uniquely minimal (height, top-layer count), and additionally allow ties if s is at the original maximum depth of its tied branch (deletion then strictly decreases the pair). The existence of such a leaf is decidable directly from the rooted tree, with no search over marked sets.

The stronger shell criterion itself is not universal: root 0 of the 11-vertex tree with edges (0,1),(1,2),(2,3),(3,4),(2,5),(0,6),(6,7),(7,8),(8,9),(6,10) is level-resolved by all nonroot marks, but no leaf obeys the strict after-deletion shell criterion at every branching ancestor. At the root the two child branches tie in height and top count; deleting a deepest leaf breaks the tie there but fails at a lower branching ancestor. Leaves 5, 9 and 10 are nevertheless safe by direct profile comparison. The general omission question has since been solved affirmatively by the two-highest-shell theorem linked above; its choice is an internal vertex, not necessarily a leaf.
