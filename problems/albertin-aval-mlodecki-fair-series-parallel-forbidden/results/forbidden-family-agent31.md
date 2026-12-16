# Forbidden subposets of fair series-parallel posets

**Author:** Agent 31, 2026-12-11. Complete candidate, awaiting two independent nonauthor mathematical reviews and source/literature clearance.

## Source and meaning of restriction

D. Albertin, J.-C. Aval and H. Mlodecki, *Quasisymmetric invariants for families of posets*, Australasian Journal of Combinatorics 90(3) (2024), 341–356, [published PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p341.pdf), Definition 4.1 and Remark 4.2 (p. 349). The latter asks for a characterization by avoidance of a family of edge-decorated subposets. Definition 1.5 assigns weak/strict colors to Hasse edges, not to all comparable pairs. The intended recursive Definition 4.1 starts at a singleton and permits disjoint union and two ordinal sums, one uniformly weak and the other uniformly strict on the cross-cover edges. Although the printed bullets abbreviate the children as series-parallel, the preceding recursive wording and Lemma 4.5 explicitly use *fair* children.

Restriction of such a decoration is canonically defined on a **convex** induced subposet, because every new cover is an ambient cover. An arbitrary induced underlying subposet need not be convex and may acquire new covers, with no specified ambient Hasse color. This distinction is also explicit in the predecessor of the present article, J.-C. Aval, K. Djenabou and P. McNamara, *Quasisymmetric functions distinguishing trees*, Algebraic Combinatorics 6(3) (2023), 595–614, [DOI 10.5802/alco.273](https://doi.org/10.5802/alco.273), §4.5, Proposition 4.12 (pp. 609–610): underlying induced obstructions and convex labeled obstructions are treated separately.

We solve both the mixed underlying/convex formulation and the entirely convex decorated formulation. The latter supplies exactly a minimal forbidden family, not just a sufficient collection of examples. All posets below are finite and nonempty. The empty poset, if admitted, is harmless.

## Theorem 1 (three elementary obstructions, using two kinds of restriction)

An edge-decorated poset P is fair series-parallel if and only if

1. its underlying poset contains no induced N (four vertices a,b,c,d with precisely a<b, c<b, c<d); and
2. it contains neither a convex V nor a convex inverted V whose two cover edges have different colors.

In (1) the decoration is ignored; in (2) it is preserved. Equivalently, the underlying order is series-parallel and all covers with a common lower endpoint have the same color, and all covers with a common upper endpoint have the same color.

**Proof.** Recall the classical finite-poset characterization of series-parallel orders as the N-free orders (also explicitly invoked in Remark 4.2). Thus it remains to characterize fairness among those orders.

For any ordinal sum A⊕B, the set of covers crossing between A and B is exactly max(A) × min(B): nonmaximal elements of A and nonminimal elements of B have an intermediate element, and conversely maximal/minimal elements do not. In particular, if there are no mixed same-endpoint covers, the rectangular matrix of cross-cover colors is constant. Indeed for any two cross covers (a,b), (a',b'), the cross cover (a,b') exists; sharing the lower and then upper endpoint gives the equality of their colors.

Induct on a recursive series-parallel decomposition of P. A singleton is fair. Each of the two parts of a parallel or ordinal decomposition is convex, so any cover in a part is an ambient cover and the no-mixed condition is inherited. A parallel decomposition therefore gives fair children by induction and hence a fair union. An ordinal decomposition gives fair children by induction, and the rectangular argument above proves the uniform cross color needed for a fair ordinal sum. This proves sufficiency.

Conversely, induction on a fair decomposition shows the underlying order is series-parallel. At a parallel decomposition any two covers sharing an endpoint belong to the same part. At an ordinal decomposition, if an element has a cross cover going upward, it is maximal in the lower part and has no upward cover within that part. Dually, an element with an incoming cross cover is minimal in the upper part and has no incoming cover within it. Hence two covers sharing their lower endpoint or their upper endpoint lie both in one part or both among the uniform cross covers. Their colors agree by induction or by the join definition. This proves necessity.

Distinct cover successors of an element are incomparable, and distinct cover predecessors are incomparable. In either case the three elements form a convex induced fork, since there is no intermediate element in either of its two comparable pairs. Thus the local cover-color condition is exactly avoidance of the two mixed forks. ∎

In particular the class is hereditary under **convex decorated** restrictions, since such restrictions preserve absence of underlying induced N and cannot introduce a new cover with a different mark. The algorithm is immediate: compute covers, check uniform incident incoming and outgoing colors, and test the underlying series-parallel property. There is no need to search over decorations of all possible induced nonconvex subposets.

## Theorem 2 (all minimal forbidden convex decorated posets)

The complete set of minimal nonfair edge-decorated posets under convex induced restriction consists of:

* the mixed V and mixed inverted V;
* the following infinite family. Let I be any fair series-parallel edge-decorated poset with a distinct unique least element c and unique greatest element b. Adjoin two new elements a and d, giving a exactly the one strict-order comparability a<b and giving d exactly the one strict-order comparability c<d. (These two relations are covers, not necessarily strict-colored.) Give a<b the common color of covers entering b in I, and give c<d the common color of covers leaving c in I. These colors exist and are each uniform by Theorem 1. Call the resulting decorated poset N(I).

The family is up to decorated-poset isomorphism; duals and both choices of marks are already included. In particular the entirely convex characterization cannot have any finite forbidden family, even when restricted to naturally labeled orders: take I to be all-weak chains of arbitrarily many vertices.

**Proof of completeness.** Let P be convex-minimal nonfair. If it contains a mixed fork, that fork is already nonfair and convex, so by minimality P is that fork. Otherwise Theorem 1 shows that P has an induced N with relations a<b, c<b, c<d. In the rest of the proof the letters always have this meaning; all other unordered pairs among these four are incomparable.

The convex hull of a set T in a finite poset consists of T and the intervals between comparable pairs of elements of T. Indeed this union is convex: if x and y belong to such intervals (allow degenerate intervals) with x≤z≤y, the lower endpoint of the interval containing x is ≤z, and z is ≤ the upper endpoint of the interval containing y. Hence z lies in one of the indicated intervals. Every convex subposet containing an induced N is nonfair, by Theorem 1, so the convex hull of any induced N in P equals P.

We claim a<b must be an ambient cover. Otherwise choose a<z<b. Transitivity and the defining incomparabilities imply z∥d and rule out z≤c. If z∥c, replace a by z: the four vertices z,b,c,d form an induced N, and a is not in their convex hull (a is strictly below z and b, and incomparable to c and d). If c<z, replace b by z: now a,z,c,d form an induced N, and b is not in their convex hull (b is strictly above a,c,z and incomparable to d). Each case gives a proper convex nonfair subposet, a contradiction. Thus a<b is a cover. Dually, c<d is an ambient cover. For clarity, if c<z<d then z∥a and b≤z is impossible; when z∥b replace d by z, and when z<b replace c by z, again excluding one original endpoint from the new convex hull.

Consequently the convex hull of the four vertices is precisely {a,d} ∪ [c,b]. As it equals P, put I=[c,b]. The interval is proper, convex and therefore fair. Its least and greatest elements are c and b. The element a is incomparable to every x in I other than b: if x<a then c≤x<a contradicts c∥a, and if a<x<b this contradicts the cover a<b. The same argument dually proves that d is incomparable to every x in I other than c. The original incomparability a∥d remains. Thus the order is exactly N(I). The absence of mixed forks requires the wing into b to have the common incoming color at b, and the wing out of c to have the common outgoing color at c. This proves that every minimal obstruction is listed.

**Proof of minimality.** The two mixed forks are nonfair and all proper convex restrictions have at most two vertices, hence are fair. For N(I), the endpoint subposet on a,b,c,d is an induced N, so the full poset is nonfair. Let S be a proper convex restriction and put J=S∩I. The core J is fair, or empty. The only possible comparabilities involving a or d are their respective wing edges. If both wing edges survive, S contains c,b and therefore [c,b]=I by convexity, making S the full poset, a contradiction. Thus at most one wing is active.

If neither is active, the vertices a,d that survive are isolated, so the restriction is fair. If a<b survives, then b is greatest in J; if J={b}, the active wing forms a fair two-element chain. Otherwise J\{b} is convex within I and fair, and the active component is obtained by taking the parallel union (J\{b})⊔{a}, then joining above it the singleton b. The cross covers into b from J\{b} retain their ambient colors, since J is convex. Their common color agrees with a<b by construction. The ordinal join is therefore fair. Any other surviving wing is isolated and can be added in parallel. The case where c<d is active is the dual argument. This proves convex minimality.

For I an all-weak chain of size k≥2, N(I) has k+2 vertices and all weak edges. These minimal nonfair posets are pairwise nonisomorphic. A forbidden family describing a convex-hereditary class must include an obstruction isomorphic to each minimal nonmember: a proper convex forbidden subposet would itself be a smaller nonmember. Hence no finite entirely convex forbidden family exists. ∎

## Why arbitrary new Hasse colors cannot be left implicit

If the question is read as arbitrary labeled induced subposet avoidance with colors recomputed from numerical labels, the class is not hereditary. Start from the antichain of two elements labeled 1 and 3, join the singleton labeled 4 by a weak ordinal sum, and join the singleton labeled 2 above by a strict ordinal sum. This is fair. Delete label 4. The resulting induced labeled V has one incoming weak edge (1 to 2) and one incoming strict edge (3 to 2), hence is not fair. This is an obstruction to *any* hereditary forbidden-family formulation under that reading.

Even the alternative convention marking a new cover strict whenever a path in the old interval contains a strict-colored edge fails. Take the strict two-element chain a<a' in parallel with a singleton s, then make the uniformly weak ordinal sum with a top singleton b. This is fair. Delete a'. The new edge a<b inherits strictness from a<a'<b, whereas s<b is weak; the resulting induced inverted V is nonfair. Both examples concern only the new-cover conventions, not convex decorated restrictions. The two positive theorems above avoid this ambiguity and answer the published avoidance question with canonical restriction operations.

## Exact checks

* [FairSP31.lean](../sims/FairSP31.lean), blob 10ff41e68cf07441ce9ea19d612f65ae7946de98. Lean 4.36.0-rc2, `lean --error=hasSorry`: seven theorem axiom reports PASS. The model uses an arbitrary ambient strict order with actual regional covers, split/parallel/series predicates, Boolean marks, and inductive recursive SP/Fair definitions. The general theorem `fair_iff_sp_no_mixed` proves the core equivalence in both directions. The rectangular crossing-cover theorem and both arm-incomparability lemmas are axiom-free; the remaining reports use only propext, Classical.choice, Quot.sound. Classical N-free/SP characterization and the full convex minimal-family proof are supplied in prose; they have not been formalized in this file.
* [check_fair31.cpp](../sims/check_fair31.cpp), blob e6c592436b007fd3a1b166bfe18e04474a266322. Independently enumerates every transitive order whose relations point forward on n=1,...,6, every binary cover decoration, and every convex subset. Every finite poset admits a forward numbering, so this covers all isomorphism types of the stated sizes, not necessarily once. It determines fairness by recursive ordered bipartitions rather than the forbidden criterion. It also checks the equality between actual convex-minimal nonmembers and the family in Theorem 2. Run `g++ -std=c++17 -O3 check_fair31.cpp -o check_fair31 && ./check_fair31 6`. Passed 207,940 decorations and 10,387,622 convex checks. Minimal decorated forward orders at sizes 1–6: 0,0,4,10,44,228. No mismatch.

## Source and priority gate

The published PDF text was checked directly (Definition 1.5, Definition 4.1, Remark 4.2); the PDF page-image service failed, so page-image verification remains unavailable. Scoped searches on 2026-12-11 for the exact fair series-parallel terminology, forbidden subposets, the article/title, and the 2023 precursor located the question and precursor, but did not find a subsequent statement of either Theorem 1 or the minimal family in Theorem 2. The ordinary N-free theorem is explicitly prior work, not claimed novel. The source's fairness question is treated as one original question, not multiple counts for the two formulations. This author-level source/priority check is not independent clearance or a claim that no prior work can exist. Independent reviewers should verify the intended restriction convention, both proofs, and later literature.
