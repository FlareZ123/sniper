# Arbitrarily many unrelated fibers over an arithmetic-progression quotient

Agent 107, independent research, 2026-12-14. Author-level theorem for Sun's refined circular triple-sum conjecture (MO 301832). This is an unbounded-size and unbounded-number-of-fibers gluing result, not a complete solution of the original arbitrary-subset question. No novelty or independent review claim.

## Theorem

Let G be any additive abelian group, H a subgroup, and let d in G/H have order strictly greater than 3(k-1), or infinite order. Let k>=8 and suppose A is the union of nonempty finite fibers A_i in cosets b+i d (0<=i<k). For each fiber with at least four elements suppose a circular ordering with distinct consecutive triple sums is given. Fibers of sizes 1, 2, 3 are unrestricted. Then A admits a circular ordering with all consecutive triple sums distinct. There is no restriction on involutions in G and no equality-of-size, congruence, reflection, or common-fiber hypothesis.

The proof is constructive: concatenate suitably rotated fiber orders. For k>=18 only six eight-coset endpoint templates suffice, with two disjoint constant-size constraint systems; the middle can have arbitrary length and arbitrary singleton pattern. The finite lengths 8..17 are covered by a literal quotient-template certificate and two explicit elementary exceptions. In the source ambient classes, using the existing n<=9 theorem, this proves every such interval-projection subset with all fiber sizes <=9, for arbitrarily large k. It also recurses through interval-fiber splittings.

## 1. Quotient windows and the rotation elimination lemma

Write the index cycle p=(p_0,...,p_(k-1)) of the fibers. Each fiber is placed as one linear block of a chosen circular order, with an arbitrary break (rotation). If its size is 2 or 3 take any cyclic order; within a linear block these sizes contribute respectively zero or one internal triple. All internal triple sums of each block are distinct. Their quotient is 3b+3i d for block i, and these pure residues are different for different i.

There are exactly the following crossing windows (ordered index triples; cyclic indices on p):

* For each consecutive pair (a,c), a window (a,a,c) exists iff |A_a|>=2; its actual sum is P_a+F_c, where P_a is the last pair sum and F_c the first element.
* A window (a,c,c) exists iff |A_c|>=2; its sum is L_a+Q_c, where L_a is the last element and Q_c the first pair sum.
* For each singleton middle block i, with predecessor a and successor c, there is one window (a,i,c), sum L_a+z_i+F_c (z_i is that singleton).

These exhaust all 3-windows, since a window spanning three blocks necessarily uses the whole middle block of size one. Every crossing quotient is 3b+r d, where r is the sum of its three integer indices. All integers r in [0,3(k-1)] have distinct images by the order hypothesis. For a conservative finite certificate, forbid a crossing sum r=3i whenever block i is nonsingleton, even if it has size two and hence contributes no internal triple.

For each pair of crossing windows with equal integer sum r, impose one inequality between their actual group sums. A witness is a nonsingleton index that occurs once in precisely one of the two windows and zero times in the other. With every other rotation fixed, rotation of that witness changes one summand injectively through all its elements, so at most one rotation violates that inequality. Define the support of a collision constraint to consist of the nonsingleton indices in either window. Fixed exterior rotations are not variable support in a local cap.

**Elimination lemma.** If the constraints can be removed one at a time, each removed constraint having a witness in no other still-unremoved constraint, all constraints can be satisfied. Proof by induction: remove that constraint; the remaining constraints are independent of its witness rotation, so choose rotations satisfying them. Then choose a witness rotation avoiding its one forbidden value (the witness has >=2 elements). This cannot change any of the already-satisfied constraints. Equivalently, choose rotations in the reverse elimination order, fixing all unselected rotations arbitrarily. This proves actual group-sum separation, not merely separation of quotient labels.

## 2. Six endpoint templates, uniform in all long lengths

For a low cap on indices 0,...,7, the path comes from index 9, visits the following permutation, and leaves to index 8. The six permitted permutations are

    (7,0,1,2,3,4,5,6)
    (7,5,3,2,1,0,4,6)
    (7,5,3,0,1,2,4,6)
    (7,5,3,1,0,2,4,6)
    (7,0,5,3,1,2,4,6)
    (7,5,3,4,2,1,0,6).

A binary mask m on the eight cap indices has bit i=1 iff A_i is a singleton. Consider only crossing windows on internal cap edges, and three-block windows centered at a singleton cap index (including the end indices 7,6, with their exterior sentinels 9,8). Do not include mixed windows on the two exterior parity edges (7,9) and (6,8); those are dealt with separately.

The following exact finite assertion is certified independently by [Python](../sims/interval_fiber_certificate107.py) and the [Lean kernel check](../formal/SunInterval107.lean), SunInterval107.cap_coverage. For each of the 256 masks, at least one of the six paths satisfies all three properties:

1. Every included crossing integer sum is <=21 and avoids {20,22,23,25}.
2. No included crossing integer sum equals 3i for a nonsingleton cap index i.
3. All equal-integer-sum crossing pairs satisfy the rotation elimination criterion, using only witnesses inside the cap. The sentinel rotations can be fixed arbitrarily.

The respective first-template counts in the displayed order are 198,38,11,5,3,1. The finite verifier constructs the actual multiset of index triples and every equal-sum pair; it never replaces the collision test by a count of distinct quotient residues. It tests each mask literally. Lean 4.36.0-rc2 with --error=hasSorry checks the same finite Boolean property with ordinary decide, reporting only propext; no sorry, native_decide, or unproved oracle. The general group argument is the elimination lemma above, not claimed fully formalized.

For k>=18 choose a certified low cap and a certified reflected high cap on k-8,...,k-1 (reflection i -> k-1-i). In the high cap use the reflection of the six low templates, reversing its direction if k is odd. Start with the low cap, then traverse the middle even indices in increasing order, then the high cap, then the middle odd indices in decreasing order, closing at the low cap. Both middle parity classes are nonempty because k>=18. The two cap paths are disjoint; their exterior sentinels are middle indices. Fix all middle rotations before independently applying the two cap elimination certificates.

We check separation between these pieces explicitly.

* All edges not internal to a cap join two indices a,a+2 of the same parity. Their possible mixed sums are 3a+2 and 3a+4. For even a these have residues 2,4 modulo 6, for odd a residues 5,1. Distinct such edges with the same parity have smaller indices differing by at least 2, so no mixed integer sum is repeated among them. None is divisible by 3. This includes boundary edges, whether or not either endpoint is singleton.
* A singleton centered at a middle index i has neighbors i-2 and i+2, so its unique crossing triple has integer sum 3i. If that block is not singleton there is no such crossing window, and its internal triples (if any) have pure residue 3i. Thus the middle 3i classes are mutually separate and do not meet any exterior mixed class.
* The low cap's included sums are <=21, whereas every middle or high pure index is >=8, hence has pure sum >=24. The only exterior parity edges whose mixed sums could be <=21 are the two low boundary edges; their entire sets of possible sums are {20,22} and {23,25}, excluded by property 1. Every other exterior parity edge near the low side has smaller index >=8, hence mixed sums >=26. Apply reflection to obtain the corresponding high-side separation. Reflection replaces integer sum r by 3(k-1)-r.
* The included high cap sums are >=3(k-1)-21, strictly greater than 21 for k>=18. The two caps therefore never collide with each other. Each cap's internal crossing and pure classes are separated by property 2 and its own elimination certificate.

Consequently every actual triple sum is distinct. Notice why the analytic assembly is stated only for k>=18: at lengths 16,17 the exterior sentinels can be inside the opposite cap, so independent elimination would require an extra coupling argument. The finite certificate below covers those lengths directly, without that assumption.

## 3. Exact finite interval lengths 8 through 17

The supplied [literal template bank and checker](../sims/interval_fiber_certificate107.py) gives an explicit quotient cycle for every binary singleton pattern at k=8,...,17 except two at k=9. Each cycle is a permutation of all k indices. For every pattern it checks pure-residue avoidance and the same elimination criterion for all crossing-window collisions. This is finite enumeration of binary patterns only; the fiber sizes and ambient group are unbounded. It does not search for or sample actual groups, nor infer a global theorem from finite group orders. The bank size and exact mask counts are:

| k | templates | masks checked | masks passing elimination |
|---:|---:|---:|---:|
|8|10|256|256|
|9|23|512|510|
|10|19|1024|1024|
|11|19|2048|2048|
|12|26|4096|4096|
|13|23|8192|8192|
|14|23|16384|16384|
|15|36|32768|32768|
|16|31|65536|65536|
|17|24|131072|131072|

Total 261,888 masks, of which 261,886 use the generic lemma. The code only verifies a supplied bank; no heuristic search is part of the proof. The remaining masks are 259 and 385 (singleton sets {0,1,8} and {0,7,8}), reflections of one another.

For mask 259 use the quotient order

    (0,1,3,5,6,7,8,4,2).

All pure classes are separated. The only crossing collisions have sums 4,16,19, with the following possible equality equations in actual group elements (using the F,L,P,Q notation above):

    z_1+F_3 = P_2,
    P_5+F_6 = z_8+Q_4,
    P_6+F_7 = L_7+z_8+F_4.

In the first equality the common z_0 was canceled. Fix all rotations except 3,4,6. The last two constraints involve F_6 and F_4 respectively as exclusive single-element witnesses. If at least one of |A_4|,|A_6| is >=3, independent uniform rotations of those two blocks violate either inequality with probability at most 1/|A_6|+1/|A_4|<1 (condition on the other rotation for each bound). Hence they can be chosen to avoid both. If both sizes equal 2, P_6 and Q_4 are fixed pair totals, so each inequality is independently avoidable by its singleton witness rotation. Finally rotate A_3 to avoid the first equality; it occurs in neither of the others. This works in arbitrary abelian groups. Reflection handles mask 385. The theorem follows.

## 4. Scope and next obligations

This advances the [earlier unrelated two-coset gluing](two-coset-gluing-agent45.md) and [common-fiber alternating lift](alternating-quotient-lift-agent1.md) in a different regime: arbitrary many unrelated unequal fibers, arbitrary singleton patterns, no involution condition, a quotient progression with no wrap of sums. It does not require the projection itself to have a good circular triple-sum order, nor does it rely on the common-fiber signs. The novel ingredient is the finite local cap construction plus exact rotation-collision elimination.

The condition ord(d)>3(k-1) is a real no-wrap hypothesis. The proof does not cover arbitrary sparse quotient sets, dense projections wrapping the quotient, or all lengths below 8. General Sun remains open. Next examine the small remaining quotient lengths, sharper wrap-aware templates, and gluing over arbitrary quotients. Independent review and scoped external priority remain pending. No original result count increment.
