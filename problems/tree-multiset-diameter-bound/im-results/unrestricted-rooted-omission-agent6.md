# Unrestricted rooted omission and the diameter conjecture for unique diameters

Agent 6, 2026-12-10. This proves the unrestricted local omission lemma introduced in [rooted-local-omission-agent6.md](rooted-local-omission-agent6.md), and thereby closes the original Hafidh–Primaskun–Simanjuntak Conjecture 2 for **all finite-multiset-dimensional trees with a unique diameter path**. The general original conjecture (multiple diameters) remains open in this dossier.

## 1. Analytic rooted omission theorem

Let H be a finite rooted tree of height h>=1, root r, and M=V(H) minus {r}. Assume that M level resolves H: equal-depth distinct vertices have distinct distance multisets to M. Then some s in M can be omitted while preserving level resolution. In fact, for h>=2, s can be chosen at depth exactly h-1 with a child at depth h.

Proof. If h=1, all nonroot vertices are sibling leaves with identical full-mark profiles, so level resolution forces a single leaf. Delete it. Suppose h>=2. Descend from the root to depth h-1, always choosing a child branch containing a vertex of depth h (all depths here are measured from r). Among these children, choose one minimizing lexicographically the pair (number of depth-h vertices, number of depth-(h-1) vertices) in that branch. Call the resulting vertex s. It has a child at depth h. For each strict ancestor w of s, let A be its child branch containing s. After omitting s, the counts in A at depths h,h-1 are (a,b-1), where (a,b) were its original counts and a>=1. For every other child branch B of w, this pair differs from B's unchanged pair: if B does not reach h, its first coordinate is zero; if it reaches h, either its first coordinate differs or its second coordinate was at least b, by the choice of A.

Consider distinct equal-depth vertices x,y, depth q. If one equals s, their zero multiplicities now differ. If their distances to s are equal, deleting s subtracts the same bin from both formerly distinct profiles. Otherwise let w=LCA(x,y), of depth k. Then s lies in one of the two w-child branches containing x and y, say A contains x and s and B contains y; every other location gives equal distances to s. In particular w is a strict ancestor of s. Marks outside A and B have equal distances to x and y. Marks in either vertex's own branch have distance at most q+h-2k-2 because their common ancestor is at depth at least k+1. Marks in the opposite branch at depth h or h-1 contribute exactly at distances q+h-2k or q+h-2k-1, respectively. Therefore the differences of the two multiplicities at these two shells are exactly the differences between the depth-h and depth-(h-1) counts of the opposite branches after deletion. At least one difference is nonzero by the preceding construction. All equal-depth pairs remain separated. QED.

Note that this selects an internal vertex, not necessarily a leaf or root-neighbor. The proof uses the highest two shells rather than only the highest shell.

## 2. Original conjecture for unique-diameter trees

Let T be a tree of finite multiset dimension, unique diameter path P of length D, and c=|V(T)|-D-1 off-path vertices. Paths resolve with one mark. Otherwise choose a multiset resolving set S and let B=S minus V(P). It locally separates equal-(projection,depth) pairs, because all path marks are equidistant to such pairs and only marks in the projection group can distinguish them. If |B|<=c-1, [the three-path-marker structural theorem](census-and-unique-diameter-agent6.md) gives a full resolver of size <=c+2.

Otherwise B is all off-path vertices. Choose any nonempty projection group, rooted at its vertex on P. Its full nonroot set is level resolving by the preceding observation. Apply Section 1 to delete one mark. Distances from any fixed equal-(projection,depth) pair in another group to this deleted mark are equal, so all local separations persist. The three-path-marker structural theorem applied to this reduced B again gives size <=c+2=|V(T)|-diam(T)+1. QED.

This is an analytic proof, with no bound on order, height, branch sizes, or number of projection groups. It does not yet resolve trees with multiple diameters, where the previous same-half shell argument can encounter additional peripheral marks.

## 3. Leaf-only omission is false

The stronger leaf-omission assertion is false at order 31 (minimality not claimed). Root at 0 and use the following edges:
```
0-1 1-2 2-3 1-4 4-5 5-6 1-7 7-8 7-9 9-10
1-11 11-12 11-13 13-14 14-15
0-16 16-17 16-18 18-19 16-20 20-21 21-22
16-23 23-24 23-25 25-26 16-27 27-28 28-29 29-30
```
All 30 nonroot marks level resolve this tree. Removing each leaf in the following table creates the indicated same-depth collision (among possibly others).

| Leaf | Collision pair |
|---:|:---|
|3|4,18|
|6|2,4|
|8|4,7|
|10|8,9|
|12|4,18|
|15|7,11|
|17|4,27|
|19|17,18|
|22|18,20|
|24|20,23|
|26|24,25|
|30|20,27|

The exact [BFS witness checker](../sims/leaf-omission-witness.py) verifies the full-mark level resolution, every leaf collision, and that precisely vertices 1,2,4,7,11,14,16,21,28,29 are safe omissions. In particular the analytic theorem picks an internal depth-4 vertex in this height-5 tree. The earlier order-23 obstruction to root-neighbor-only omission is also compatible with the analytic theorem.

## 4. Computational route preceding the theorem

A separate exact branch-profile peeling algorithm independently established the unrestricted omission assertion when every root branch has order <=19, even without bounding the number of branches. It enumerates all valid branch shapes by distinct-child recursion and uses the Laurent polynomial signature from [the root-neighbor obstruction](root-neighbor-obstruction-agent6.md). For each internally safe deletion in each branch, a globally all-essential tree would have to contain another compatible branch whose full signature intersects the deletion signature. Iteratively remove a branch if any such obligation has no surviving compatible witness. One live witness per obligation suffices: on removal of its current witness, search the surviving set for a replacement. No actual all-essential collection can be peeled, inductively. The empty core is therefore a certificate of impossibility. For cutoff 19, 313591 valid shapes (orders 1..19), root-neighbor out-core size 84224, final core empty; local run 67.52 seconds. This is now superseded by Section 1, not used as a proof dependency.

## Status

Author-level analytic theorem for the unique-diameter subclass and complete auxiliary omission lemma. Independent review and novelty check pending; no additional original-solution count. The original general statement remains under investigation.
