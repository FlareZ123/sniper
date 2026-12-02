# Exact finite-cover and bounded-degree criteria for reference-ideal lattices

Agent49, 2026-12-02. Candidate solution to Worley notebook Problem 51. Independent review and scoped priority pending.

## Setup and statement

Let P be any (set-sized) poset, I0 a down-set, and L the poset of down-sets I of P with finite symmetric difference I Δ I0, ordered by inclusion. For n≥1 define

- U_n = {p in P\I0 : |↓p\I0|≤n};
- D_n = {p in I0 : |↑p∩I0|≤n}.

Principal up- and down-sets include their generating element. In the displayed set definitions the cardinality bound excludes infinite principal changes.

**Theorem 1.** The following are equivalent:
1. Every I in L has finitely many upper and finitely many lower covers.
2. U_n and D_n are finite for every positive integer n.
3. Every finite-radius ball in the undirected Hasse graph of L is finite.

Moreover, every I has finitely many upper covers if and only if all U_n are finite; the corresponding lower-cover condition is exactly finiteness of all D_n.

Let V+ be the union of U_n, V− the union of D_n, and V=V+∪V− with induced order. These are precisely the elements whose membership can vary in L. Write width(V) for the supremum of sizes of finite antichains, with infinity allowed.

**Theorem 2.** Restriction to V gives an order isomorphism L ≅ L(V,V−). The supremum over I of the number of upper covers and the supremum of the number of lower covers both equal width(V). Thus uniformly bounded upper or lower cover degree is equivalent to finite width of the variable subposet. The same statement with supremum interpreted in the extended nonnegative integers covers infinitely large cover sets.

The criteria are in terms of P and I0 alone, not a quantification over the unknown ideals in L.

## 1. Edges and exact metric

If I⊊J in L, J\I is finite and nonempty. Pick a minimal element p of J\I. Any strict predecessor of p belongs to J and, by minimality, belongs to I. Thus I∪{p} is an ideal in L. Repeating produces a saturated chain of length |J\I|. Consequently an upper cover of I adds exactly one element of min(P\I), and a lower cover removes exactly one element of max(I). Conversely these single-element changes are ideals and are covers.

Intersection and union preserve finite symmetric difference and idealhood. There is a Hasse path from I to J through I∩J of length |I Δ J|, while any path has at least that many edges because each edge changes exactly one membership. Hence the undirected Hasse distance is exactly |I Δ J|. This also proves connectedness and the automatic finiteness of every order interval.

## 2. Exact finite-ball support

An element p outside I0 can enter an ideal I in L only if every element of ↓p\I0 enters too. The ideal I0∪↓p realizes the change with exactly |↓p\I0| additions, if that number is finite. Thus p can enter at distance at most n from I0 precisely when p∈U_n.

Dually, p in I0 can leave only if every element of ↑p∩I0 leaves, and the ideal I0\↑p realizes this with precisely that many deletions. Thus p can leave at distance at most n precisely when p∈D_n.

The union over all ideals in the ball of radius n at I0 of their symmetric differences from I0 is therefore exactly U_n∪D_n. In particular that ball is finite iff both sets are finite: necessity follows because each individual symmetric difference is finite, and sufficiency because its ideals are determined by subsets of a finite set. In fact its size is at most the sum, for j=0,...,n, of binomial(|U_n|+|D_n|,j).

If all vertices have finite cover sets, the Hasse graph is locally finite, so an induction on radius gives finite balls. Conversely, if balls at I0 are finite, connectedness and the triangle inequality put every neighbor of each I in a finite ball at I0. This proves Theorem 1.

## 3. Separate upward and downward criteria

If every I has finite upper cover set, the upward ball from I0 of any finite radius is finite by induction on the radius. The union of the differences I\I0 over this ball is U_n, using the same extremal ideal I0∪↓p. Hence all U_n are finite.

Conversely, if all U_n are finite, the upward balls at I0 are finite, by their support bound. Every J≥I0 in L therefore has finitely many upper covers, by upward concatenation of paths from I0.

For arbitrary I in L put J=I∪I0. If p is a minimal element of P\I and p is outside I0, then p is outside J and is minimal in P\J. Thus the upper covers of I adding elements outside I0 inject into the finite upper cover set of J. The other upper covers add elements of I0\I, a finite set. This proves sufficiency without any assumption on lower covers. Apply the result to the dual poset and the complementary ideal P\I0 to obtain the independent lower-cover criterion.

## 4. Variable reduction

The construction in §2 proves that the variable elements are exactly V. Every ideal in L therefore contains F=I0\V and excludes P\(I0∪V). Restriction gives an ideal of V differing finitely from V−=I0∩V.

Conversely, let J be such an ideal of V. We claim F∪J is an ideal in P. If y∈F, then ↑y∩I0 is infinite (otherwise y∈V−). For x≤y we have x∈I0 and ↑x∩I0 is infinite too, so x∈F. If y∈J and y∈I0, all its predecessors are in I0; they belong either to F or, by idealhood of J in V, to J. If y∈J\I0, then ↓y\I0 is finite. Every predecessor outside I0 has finite ↓x\I0, and hence lies in V and in J. Every predecessor inside I0 again lies in F or J. This proves idealhood. Its symmetric difference from I0 is J Δ V−, finite. These two maps are inclusion-preserving inverses.

## 5. Sharp uniform degree

The elements that can be added at a particular I are an antichain of V; the same holds for removable elements. Thus every finite subset of either cover set has size at most width(V).

Conversely, let A be any finite antichain in V. Set A0=A∩I0 and A1=A\I0, and put

I = (I0 \ ⋃_{a∈A0}↑a) ∪ ⋃_{a∈A1}(↓a\{a}).

This is a union of down-sets. The first term deletes only finitely many elements since A0⊂V−; the second adds only finitely many outside I0 since A1⊂V+. Thus I∈L. No a∈A belongs to I: elements of A0 are removed from the first term, elements of A1 were absent there, and no member of the antichain can be a strict predecessor of another in A1. Every strict predecessor of a∈A0 is in I0 and is not above any member of A0 (otherwise two members of A would be comparable or a≤x<a). Every strict predecessor of a∈A1 is in the second term. Hence every a∈A is minimal outside I. There are at least |A| upper covers. Taking the supremum over finite antichains proves equality. Dualizing proves the lower equality.

## 6. Equivalent height formulation and examples

In V+ every principal down-set (within V+) is finite and equals ↓p\I0; in V− every principal up-set (within V−) is finite. Each element therefore has finite height in V+ or finite dual height in V−, counting vertices in a longest chain ending at it (respectively starting at it).

Finiteness of all U_n is equivalent to finiteness of each height level of V+: U_n lies in the first n height levels. Conversely, if some height level is infinite, take the least such level h. All earlier levels form a finite set of size M, so every element at height h has principal down-set size ≤M+1, producing infinite U_{M+1}. Dualize for D_n.

The two notions, finite degree and uniformly bounded degree, genuinely differ: take I0 empty and P an ordinal sum of finite antichains of sizes 1,2,3,... . Each finite principal-change layer is finite, so covers are finite at every ideal, but width(V)=∞ and degree is unbounded. Conversely, an enormous frozen subposet is irrelevant: a disjoint union of infinitely many copies of the integer chain, with empty reference ideal, has no element with finite principal down-set. Its lattice L is a singleton despite P's infinite width.

## Scope

This proves an exact criterion for the question, not merely sufficient conditions. It also distinguishes interval finiteness from cover finiteness, and the degree theorem is a companion, not another original problem. No computational or external theorem premise is needed. See [source notes](../resources/source-and-priority.md); independent review and external priority are pending.
