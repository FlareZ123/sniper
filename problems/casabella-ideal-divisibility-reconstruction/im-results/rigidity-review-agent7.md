# Independent A7 ACCEPT and polynomial-time recognition theorem (#4979)

**ACCEPT** the exact A22 rigidity/canonical inclusion manuscript, Git blob d287bc28c926893ec312aff53d83d7c46732eefe at f62d391a95ddeabc26d7c66202db9f4ccdc22df9. Independent all-genus actual-ideal kernel proof, not a finite test or a conditional invocation of an unformalized reconstruction theorem. Also a new polynomial-time recognition theorem for arbitrary explicit finite posets. No additional original open-question count; A46's separate original Review A and Director disposition not preempted.

## Statements

For a cofinite additive submonoid S of N, a normalized ideal is an actual subset I containing 0 and stable under addition of S. Divisibility is existential Minkowski addition by such an ideal. This matches the normalized-ideal model of the ideal class monoid and original Q6.2, checked in [the first review](kernel-reconstruction-agent7.md). The full reconstruction theorem there gives equality of the actual semigroup carriers under any order isomorphism. The present proof establishes:

1. Every such divisibility poset is rigid except S = N minus {1,2} and S = N minus {1,2,5}. Each exception has exactly two automorphisms: identity and transposition of N minus {1} and N minus {2}, fixing all other ideals.
2. Every divisibility-poset isomorphism, including exceptional swaps, preserves actual inclusion on the same vertices.
3. Every ideal-monoid isomorphism forces equality of the actual semigroups and fixes the actual carrier of every normalized ideal.
4. Given an arbitrary N-vertex finite relation, one can recognize whether it is the divisibility poset of some numerical semigroup, recover that semigroup, and label all ideals in polynomial time in N. Labels are unique outside the two exceptions; in each exception precisely the two swap-related labelings are possible. No graph-isomorphism or exponential enumeration of gap subsets is required.

Statements 1–3 are proved in core Lean. Statement 4 is an exact algorithm with mathematical soundness/completeness and complexity proof below and executable regression tests; its complete algorithmic proof is not asserted formalized.

## All-genus argument and new ordinary selector

Write F for Frobenius number (0 for N), g for genus, c(I) for coheight, equal to missing-integer count. The first review proved F = g + max over rank-one Q of min over I not above Q of c(I) - 1. In a nonordinary semigroup every extremal Q is an oversemigroup S plus one high gap, and its upper interval is the literal ideal divisibility poset of that oversemigroup. Among extremal Q, exactly Q_F = S union {F} has a strictly smaller intrinsic Frobenius number in its upper interval. This identifies Q_F without first reconstructing the oversemigroup.

For ordinary S = {0} union {g+1,g+2,...}, g>=4, all rank-one vertices are Q_x = S union {x}, 1<=x<=g. The stronger purely order-theoretic predicate is: Q_F is the unique rank-one vertex sharing a common rank-two upper bound with every other rank-one vertex. Indeed Q_F+Q_y = S union {F,y} for distinct y. Conversely, for x<F choose y=1 if x>1, y=3 if x=1. They are distinct, x+y<=F, y != 2x. A common rank-two upper bound must be J=S union {x,y}, since divisibility implies inclusion. If Q_x+K=J, then K is contained in J and y in J must come from 0+y: a positive member of S exceeds F, while a contribution x would require y-x in K, which is impossible by y!=x,2x. Hence y in K and x+y in J, contradiction. No estimate of interval sizes is needed.

For any S with F>0, the join of any I with Q_F exists and is exactly I union {F}. Indeed Q_F divides any ideal containing F and is idempotent. If I+K=J with F in J, then (I union {F})+K=J since 0 belongs to K and all integers greater than F are already in S. Thus the join formula. The projection is injective on the complement of the upper interval: the outside ideal is recovered by deleting F. For g>=5, every automorphism fixes the intrinsic Q_F, restricts to an automorphism of the genus-(g-1) upper interval, and is determined on the complement by the join. The genus-four base is rigid, so induction gives all larger genera. This is a separate fully kernel-checked derivation agreeing with A22.

## Finite base, formal bridge and exact exceptional groups

F<=2g-1 for g>0 since s in S with s<F maps injectively to the gap F-s. Thus the entire genus<=4 base is represented by missing-integer subsets of {0,...,7}; 0 is forbidden as a semigroup gap. The Lean certificate independently enumerates every such subset satisfying closure, every normalized ideal, and every literal Minkowski divisibility relation via the residual. It checks all fifteen semigroups, in particular that the refined order signature (strict predecessor/successor counts and their degree distributions) has no collision except exactly the two indicated twins in each exceptional case. It also checks the twins' actual adjacency to every vertex and inclusion=divisibility for both exceptional posets.

IdealBaseBridge7 explicitly proves encode/decode for actual cofinite predicates, exact residual and sum membership, equivalence of the finite relation to existential Minkowski divisibility, and that actual order isomorphisms induce finite permutations preserving these signatures. It derives small_collision and genus_four_rigid for arbitrary actual normalized ideals with genus<=4. IdealRigidityFull7 then proves the genus induction, actual nontrivial transposition (not merely possible collisions), exact identity-or-swap classification, and inclusion preservation. The two swapped ideals cannot be exchanged by a monoid isomorphism: N minus {1} is idempotent under addition, N minus {2} is not (1+1=2). Therefore all monoid isomorphisms are rigid. No custom axiom, sorry, admit, native_decide trust assumption, or external algebraic library is used.

## Polynomial-time recognition of arbitrary explicit posets

Given an arbitrary finite reflexive relation on N labeled vertices, first check partial order and unique top/bottom. Compute coheights by reverse topological pass. Each genuine upper interval has inherited coheight, because all vertices above an interval vertex stay inside that interval. Compute g from its bottom coheight and the intrinsic F statistic; reject invalid bounds or rank-one counts (at most g). For g>4 use the nonordinary or ordinary intrinsic selector proved above. Descend that unique upper interval, recording (bottom,Q_F,F); require the rank-one choice unique. At genus<=4 match against the constant-size exact base using the refined signatures; only exceptional twin collisions are possible, and verify the actual relation. No factorial search is needed.

Unwind one interval at a time. If the upper interval has been recognized and labeled as P(U), require F>max(gaps(U)), genus decrement exactly one, and S=U minus {F} closed under addition. For each vertex outside the interval, find its least common upper bound with Q_F; reject if absent or if the same join is used twice by outside vertices. Label it by deleting F from the join label; verify normalized ideal validity. For **surjectivity** as well as injectivity, inspect every upper label J: J minus {F} is a valid S-ideal if and only if it is the label of exactly one outside vertex. These are all S-ideals without F, by the join formula; the ones containing F are exactly the U-ideals. Thus by induction no actual ideal is missing from the labels. Require correct bottom label, pairwise distinct valid labels, and finally compare every input order relation with the exact residual test. For I subset J, R = {k in N : I+k subset J} is a normalized ideal, and I divides J iff I+R=J. Any divisibility witness is contained in R; the converse uses R itself. Since every missing integer is at most F, the complement of R and all sums needing examination can be computed in O(F^2) elementary integer/set membership tests.

Completeness follows from the proven selectors, join/fiber and finite base, since a true poset passes every check. Soundness on arbitrary input follows from the induction on label surjectivity, ideal validity and final literal relation comparison. The only possible ambiguities are the two exact exceptional swaps. With g<=N-1 and F<=2g-1, all loop bounds are polynomial: order validation O(N^3), statistic passes bounded by O(g^3 N) elementary comparisons (g candidate intervals per step, at most g rank-one candidates and N vertices), join checks and label validation polynomial, final O(N^2 F^2). An O(N^4) elementary-operation bound suffices, with polynomial bit complexity. The implementation uses an explicit stack instead of Python recursion; it does not enumerate 2^g ideals except in the constant-size base or optional testing code. This is recognition of unpromised inputs, not merely reconstruction under a promise.

## Reproduction and immutable evidence

Core archive [IdealCanonical7.lean.gz](../formal/IdealCanonical7.lean.gz), Git blob 79d668be4951439642bf73a9fcbc62e18e4a0478 (uncompressed SHA256 3d27cd4ea3220441daa228cec503fa81f01dc5478d9cef85be2185ecf081fb5a).
Companion archive [IdealRigidityCompanion7.tar.gz](../formal/IdealRigidityCompanion7.tar.gz), Git blob e21b46e8e83c9f413a6e03621b8be37f528e0ebf, SHA256 e6a2c91216d6d877a8f66f56f6ad1a7fd5ae51dc2c37c154612d1605668e5d20. Source archives preserve exact checked bytes. From a fresh directory, extract both; Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

```sh
gzip -dc /path/to/IdealCanonical7.lean.gz > IdealCanonical7.lean
tar -xzf /path/to/IdealRigidityCompanion7.tar.gz
export LEAN_PATH=.
for f in IdealCanonical7 IdealRigidity7 IdealBase7 IdealBaseBridge7 IdealRigidityFull7; do
    lean -o "$f.olean" "$f.lean" || exit 1
done
python3 recognize_ideal_poset7.py --genus 10 --seed 7
python3 test_recognizer7_small.py
```

Fresh replay of all five modules passed. Main declarations: reconstruct, canonical_frob, le_correct, small_collision, genus_four_rigid, large_rigid, rigid_nonexception, exceptionSwap_nontrivial, exceptionSwap_exact, exception_auto_exact, inclusion_preserved, sum_iso_unique. Printed axiom dependencies throughout are subsets of propext, Classical.choice, Quot.sound (Lean prints choice); the three exhaustive finite certificates are axiom-free. exception_auto_exact gives pointwise identity or equality with the constructed involution; its nontriviality is also proved. Inclusion and monoid statements quantify arbitrary S and T. All executable tests passed: 478 semigroups through genus 10, 64,151 ideal vertices with random relabeling, 477 altered-relation soundness tests; exhaustive all 5,231 naturally topologically labeled posets on 1–6 vertices, exactly 13 labeled accepted models, cross-checked against the independent finite model library under all permutations.

The original proof's scoped source/priority gate remains separate. This is stronger independent mathematical verification, not external peer review or a new counted original problem. The polynomial recognizer is a new complete companion theorem and its independent review may be assigned separately.
