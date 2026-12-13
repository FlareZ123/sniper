# Excess-three frontier: a 39-class compatibility bound for p^4 q_1 q_2 q_3 q_4

**Status: formally verified structural lemma; not a log-concavity theorem.** This is a new partial result beyond the completed \(\Omega(n)\le 7\) and excess-two families. It does not settle the remaining low-index curvature or establish strict log-concavity for this modulus family.

## Exact finite statement

Let \(n=p^4q_1q_2q_3q_4\), where the five primes are distinct. A gcd class is indexed by an exponent vector
\[
(a,b_1,b_2,b_3,b_4)\in\{0,1,2,3,4\}\times\{0,1\}^4.
\]
Two distinct classes are adjacent in the zero-divisor graph exactly when their coordinatewise exponent sums are at least \((4,1,1,1,1)\). Excluding the unit vector, the top vector, and the two square-zero classes \((2,1,1,1,1)\), \((3,1,1,1,1)\), leaves 76 ordinary gcd classes.

**Theorem.** The maximum cardinality of a pairwise-compatible collection of ordinary classes is exactly 39. The upper bound follows from a partition of the 76 ordinary classes into 39 conflict cliques; sharpness is witnessed by an explicit 39-vector compatible set. A branch that additionally selects one vertex from a square-zero clique has at most 40 occupied classes, counting that singleton.

The partition is given explicitly in `P4ClassWidth16.lean`. The Lean development verifies:
- the 39 groups partition the complete set of 76 ordinary exponent vectors;
- any two distinct vectors assigned the same color conflict;
- every independent set of ordinary classes has size at most 39;\n- an explicit compatible 39-vector witness proves that this bound is sharp.
- the two singleton color classes and 37 two-element color classes have the stated sizes.

The proof is a finite coloring certificate, not a heuristic search result. It is checked by Lean 4.36.0-rc2 with no `sorryAx`; the reported dependencies are only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`.

## Why it matters and what remains

The bound is independent of the prime values and therefore applies uniformly to every distinct-prime choice in this exponent profile. It bounds the number of ordinary classes in any full-orientation branch by 39, rather than the crude 76-class universe; adding a square-zero singleton gives at most 40. The exactly-occupied-light partition already has only 37 ordinary complementary pairs, so this lemma does not improve that partition's trivial block-count bound. Its intended use is to sharpen the full-orientation branch and near-top/tie analysis. The two square-zero classes are handled separately, with at most one selected vertex from their clique in a branch.

This removes a potentially much larger crude block-count parameter from the \(p^4q_1q_2q_3q_4\) investigation. It does **not** by itself bound the weighted deficit moments, prove the required low-index inequalities, or close the theorem. Next work should combine the 39-color certificate with the occupancy-weighted second-deletion/entropy bounds and identify a rigorous finite low-index certificate or stronger analytic gate. Do not count this as an original-problem solution or as a complete LC result.
