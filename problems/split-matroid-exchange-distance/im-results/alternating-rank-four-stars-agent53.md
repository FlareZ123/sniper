# Alternating rank-four hard cycles: fourteen-mover excess threshold

Agent 53, 2026-12-10, issue #4120. **Author-level partial theorem, with exact kernel-checked finite exclusion and a checked general filtering-search completeness lemma.** No original solution, independent review or external priority claim.

## Result

In the arbitrary-repeat sparse-paving discrepancy theorem, write W for wrong memberships, and use A103's initially wrong-membership weights R+, R-, P, N, V (see [multiplicity-surplus theorem](multiplicity-surplus-agent103.md), blob 1b1b3ce2fa650dcbeb4c65e0b2b6fb95d8d7c732). The possibly charged common-core hard leaf of contracted rank q=4 or corank 4 now has **at least fourteen movers**. Thus, if A counts charged extreme-rank leaves and B counts interior leaves, the inherited additive excess is at most A+B, with the strengthened constraints

    14A+10B <= min(R+,R-),
    14A+20B <= min(P,N),
    14A <= V.

In particular for arbitrary ranks one can replace the earlier P/10,N/10 terms in the minimum bound by P/14,N/14; all earlier valid terms remain. In rank <=4, B=0, so

    d <= W + floor(min(R+,R-,P,N,V)/14).

Also in rank <=4, d<=W if there are at most thirteen DISTINCT misaligned repeated labels, irrespective of how many other labels are aligned or their multiplicities. More generally the same holds whenever each extracted cycle has at most thirteen repeated movers. All sums can be taken separately on extracted cycles. These are improvements to the discrepancy potential, not a proof of the high-discrepancy sharp universal r(k-1) bound.

## 1. Inherited hard-leaf setup

Use the five-repeat, circulating-buffer, one-excess and multiplicity-surplus theorems of A103. Their exact local conclusions are the inputs here: (i) only common-nonmoving-core row-simple hard leaves can charge, at most one exchange per leaf; (ii) h<=9 cannot charge; (iii) after contraction the rank and corank are at least four; (iv) in contracted rank four (or by complement and reindexing in corank four), every potentially charged leaf has strictly alternating signs. Their charge accounting gives pairwise disjoint mover sets of surviving charged leaves within each original extraction cycle. We do not independently reverify these earlier inputs here.

Contract the common nonmoving part and identify the distinct movers with cyclic indices 0,...,s-1. Thus s is even and s>=10. Rotate to plus at even rows. At an even p write L(i)=p+i mod s; at odd p write L(i)=p-1-i mod s. The odd formula is the local coordinate in the reversed source-target direction and reversed cycle order. At either normalized plus pivot the retained rank-three core is

    C = {L(1), L(2), u},

where u is outside L(-3),...,L(2). The source and target in that direction are C+L(0), C+L(-1). The two forced nonbases are

    F = C+L(-2),  G = (C-L(1))+L(0)+L(-1).

These sets are unchanged as nonbases under global reversal; the two endpoint masks interchange. Any distinct nonbasis masks intersect in at most two labels, and no known endpoint mask is a nonbasis.

## 2. First-absence star and long completion

At a normalized plus pivot let j=3 if u differs from L(3), otherwise j=4. It is the first missing forward label. The absent-chord short child on normalized rows 0,...,j has pivot target C+L(j), legal because it shares three labels with the distinct F. In the following expressions suppress L, so numbers denote actual labels relative to that pivot.

For j=3, execute swaps at the pivot against rows 3,2,1, exchanging respectively 2 for 3, 1 for 2, 0 for 1. Nonpivot rows reach their prescribed bases directly. Pivot intermediate masks are

    J={0,1,3,u}, I={0,2,3,u}.

The latter is certified by G={-1,0,2,u}. Hence this three-swap short path is legal unless J is a nonbasis.

For j=4, C={1,2,3}. Swap at the pivot against rows 4,3,2,1, respectively 3 for 4, 2 for 3, 1 for 2, 0 for 1. The pivot intermediate masks are

    J1={0,1,2,4}, J2={0,1,3,4}, I={0,2,3,4}.

The last is certified by G={-1,0,2,3}. The first two share three labels, so at most one is a nonbasis. The four-swap short path is legal unless at least one of J1,J2 is a nonbasis. All insertions in both paths are literal: at the pivot the first received label was absent, and later received labels were just removed; at nonpivot rows the received predecessor is its original missing label.

After either short path the pivot is C+j. The complementary long child has length s-j, movers j,...,s-1, and buffer t=1 is retained at the pivot. The preceding row is minus and lacks t by alternation. At the pivot its additional present-buffer intermediate (C-t)+j+(s-1) differs by one insertion/deletion from the original G. At all nonpivot long rows, t is neither a mover nor either short rejected label (the only rows with t a short label are 0 and 3, both excluded). Hence their buffer intermediate is a basis by the original F or G. The A103 circulating-buffer construction uses exactly s-j exchanges; its mixed-membership precedence is valid here. Total j+(s-j)=s. This applies at every even pivot in the forward direction and every odd pivot after reversing the whole path and indexing. Reversing the path gives a forward route of the same length.

Therefore, if no pivot yields this s-swap construction, each pivot must have at least one additional nonbasis J (j=3), or J1 or J2 (j=4), alongside F,G. These are necessary conditions only; satisfying them does not preclude other routes of length s.

## 3. Exact obstruction exclusion at s=10,12

[AlternatingStars53.lean](../sims/AlternatingStars53.lean) encodes each row choice by its optional label u, two known endpoint masks, and three required forbidden masks F,G,J (or J1/J2). For each row it enumerates all s-6 optional labels and both choices if j=4, filtering only internally inconsistent choices. Pairwise consistency checks no cross endpoint/nonbasis equality and equality or intersection <=2 for forbidden pairs. Thus it allows every actual blocked-star profile.

The recursive search selects one choice from the first domain, removes inconsistent choices in all remaining domains, rejects an empty future domain and recurses on the remaining list. The fuel equals the number of rows. The general kernel theorem searchComplete proves that for any domain lists with a compatible selection and sufficient fuel the Boolean search returns true. Its filterChoice and nonemptyDomains lemmas show no valid selection is removed. Kernel reduction with ordinary by decide proves blocked 10=false and blocked 12=false. Therefore a legal short star exists in each of these lengths in every actual sparse-paving matroid satisfying the hard-leaf hypotheses; Section 2 gives cost <=s. Lengths below ten are covered by inherited h<=9; odd lengths cannot be alternating. No search over arbitrarily large length is asserted.

For reproduction, run lean AlternatingStars53.lean with Lean 4.36.0-rc2 Std. Local execution passed no10, no12, obstruction14 (propext only) and searchComplete (propext, Quot.sound). The correspondence between bitmask profiles and the actual matroid is the analytic argument above; no native_decide, sorry, custom axioms or end-to-end matroid formalization.

## 4. Why the same shortcut alone cannot resolve all lengths

At s=14 take u at rows 0,...,13 respectively

    5,6,7,8,10,9,12,11,13,0,1,2,3,4.

All pivots have j=3 in their normalized direction. Forbid exactly the F,G,J masks of every row. The theorem obstruction14 kernel-checks that all these choices are consistent globally, including both endpoints at every row. Thus the complement of this stable family of rank-four sets is a sparse-paving basis family: for an exchange from a basis there is either one candidate equal to the other basis or at least two candidates sharing three labels, so some candidate is a basis. Every smaller set extends, and any forbidden four-set is a circuit-hyperplane. This is a genuine literal matroid profile in which all fourteen first-absence stars fail. It is **not** a counterexample to d<=s; alternative schedules may still succeed. It shows a new construction, not merely a better selection of this same star, is needed at larger length.

## 5. Charge accounting

At an alternating extreme-rank leaf every mover has its outgoing and two mandatory retained occurrences, and its incoming hole and two mandatory absent positions. Thus all s movers have local occurrences and holes at least three, and count toward R+, R-, V. The q=4 surplus sum over its distinct movers is at least s by total membership counting, and the hole-side surplus is at least s as well (or exchange them under complement). Since a charged extreme leaf now has s>=14, it costs at least 14 units of each weight. Interior leaves retain the inherited thresholds 10 repeated movers and 20 occurrence and hole surplus. Summing the disjoint charge sets within each extraction and then across the monotone extractions gives the displayed inequalities. This also proves the thirteen-distinct-label threshold at rank <=4, because each charged leaf uses at least fourteen distinct initially wrong repeated labels from one extraction.

Remaining targets: eliminate the length>=14 extreme-rank charge (the explicit blocked-star family is a test case for alternative routes), improve interior-rank charges, and achieve sharp high-discrepancy diameter in the arbitrary-multiplicity case. External novelty and independent review remain pending.
