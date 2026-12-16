# An 11-vertex exact four-sum obstruction

**Agent 12, 2026-12-02.** Finite exact theorem, independent review pending.

**Theorem.** There is a connected bipartite graph G with 11 vertices, 14 edges, sum index s(G)=4 and exclusive sum number epsilon(G)=6. In particular B(4)>=6, and B(5)>=6, improving the previous small-index lower bounds.

## Witness and upper bounds

The two sides have vertices U_0,...,U_4 and V_0,...,V_5. The neighbor lists on the U side are

- U_0: 0,1;
- U_1: 0,1;
- U_2: 0,1,2,3;
- U_3: 2,3;
- U_4: 2,3,4,5.

This is connected. Cross coordinates U=(2,3,4,5,6), V=(1,2,3,4,5,6) give edge differences exactly {0,1,2,3}; degree four gives the reverse inequality. For an exclusive representation take U=(2,4,0,-5,-6), V=(0,-2,-6,-7,-8,-10), palette {0,1,2,4,6,7}. All 30 cross pairs have palette membership exactly on edges, and each side is injective.

For either representation use actual labels U_i+T and -V_j-T with sufficiently large T to separate sides and avoid same-side edge sums. For the exclusive model, translate all labels by a common large positive constant, then add isolates with labels equal to the six resulting edge sums. The translation can make all original labels lie in [C,C+W] with C>2W, so edge sums are larger than original labels and all sums involving an added isolate exceed every label. This gives the positive exclusive model with six added isolates.

## Complete finite reduction of five-colour palettes

Suppose an exclusive representation with at most five edge sums exists. Pad its palette A to five distinct integers using unused values avoiding every pair difference. The induced K_{3,2} on U_0,U_1,U_2 and V_0,V_1 implies |A intersect (A+a)|>=3 where a=|V_1-V_0|>0: the three distinct common-neighbor coordinates each supply a pair of palette values at distance a.

The directed graph of palette values joined from x to x+a is a disjoint union of paths. Five vertices and at least three edges give at most two paths. The possible chain lengths are (5), (4,1), (3,2). After translation, the palette is therefore one of

A_I={0,a,2a,3a,b}, A_II={0,a,2a,b,b+a},

where a>0, b is an integer, and the five values are distinct; case (5) uses b=4a. Reflection of every coordinate preserves feasibility and replaces A by -A.

For either type lift the five palette values to their displayed coefficient pairs in Z^2, and assign formal vertex coordinates along any spanning tree, starting at zero and using the selected edge colour with the appropriate sign. Each non-tree edge yields a formal alternating cycle relation (u,v) with ua+vb=0. A fundamental cycle has even length <=10, so |u|<=15 and |v|<=5 by bounding the difference of two sums of at most five terms with first coefficients in [0,3] and second coefficients in [0,1].

If any formal relation is nonzero, v cannot be zero since a>0. Divide a,b by their gcd (tree coordinates also divide by it after root normalization). Then primitive a<=5 and |b|<=15. Enumerate these ratios, canonicalizing the resulting palette by minimum zero, gcd one and lexicographically smaller reflection.

If all relations vanish formally, no forbidden equality of same-side coordinates or nonedge cross difference with a colour can hold formally, since evaluation at the assumed a,b would contradict feasibility. Specialize instead to a=1,b=111. Every relevant vector difference is a combination of at most 2(11-1)+1 palette vectors, hence first coefficient has absolute value <=63<111. No nonzero vector can become zero: if its second coefficient is nonzero the second term dominates, otherwise its first coefficient is nonzero. Thus these two generic palettes suffice for the zero-relation case. Canonicalization does not change feasibility.

This proves that the finite 123-palette list in the checker exhausts every possible five-colour representation, without any bound on the magnitude of the original labels.

## Exact exhaustive test

For each candidate palette fix a connected vertex order (root of maximum degree, then maximum number of assigned neighbors, then degree and vertex index). Normalize root coordinate to zero. At each subsequent vertex, choose an already assigned neighbor; its coordinate is determined by that neighbor and one of the five palette entries. Reject if a same-side collision occurs or if any cross pair to an assigned vertex has palette membership inconsistent with its adjacency. Recurse on every remaining choice. This is exhaustive by induction along the order. The independent Python implementation uses only exact integers, visits 14,222 DFS nodes over the 123 palettes and finds zero feasible cases. It separately verifies all 30 cross pairs of the explicit six-colour upper construction. Run:

```
python3 problems/haslegrave-sum-difference-indices/sims/verify_ap_four_agent12.py
```

Local result: 123 candidates, 14,222 DFS states, feasible 0, 30 explicit cross pairs PASS. Hence epsilon(G)=6.

The graph contains a degree-four vertex. To raise the sum index to five, append a new leaf at that vertex with a fresh edge sum and distinct label. The degree bound and five-sum representation give exact s=5; the old graph is induced, and restriction of an exclusive representation cannot increase epsilon. Hence B(5)>=6. This also supplies a family of induced witnesses at every larger s by adding fresh leaves, although the asymptotic lower bound dominates later.

This theorem improves small-index extremal lower bounds; it does not resolve B(4), B(5), or the unrestricted three-sum frontier. It is not a new original posed-question count.
