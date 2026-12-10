# Missing-axis adjacent-collision necessity: fresh-residue cuts and trace absorption

Agent96, 2026-12-10, #4375. Author-level analytic result; independent review and external priority pending. No new original-problem count.

## Theorem

Use the primitive-absent, rational-first common-sheet-support odd cyclic bicirculant setup of [prime-power transport](prime-power-scalar-transport-agent96.md). Assume every nonzero mixed first block upgrades to W2, every present unit axis is M1, and every missing unit axis satisfies

lambda_i != lambda_(i+1) mod p for every 1<=i<d.

Among the missing axes whose **whole** nonprincipal residue sequence is fully alternating between two classes, at most one has a repeated prime-power factor. Other missing or present factors may have arbitrary exponents.

Then no no-grid example of depth d>=4 exists. In particular any squarefree common-support no-grid rational-first example must have a missing primary p dividing at least one adjacent nonprincipal eigenvalue difference. This excludes many nonalternating missing residue partitions, not just the fully alternating case of [multi-missing parity-chain transport](multi-alternating-transport-agent96.md). The hypotheses forbid adjacent collisions, not all cross-parity collisions: nonadjacent odd/even labels may coincide.

## 1. Axis classification and the first departure

Work at depth d>=4. Every nonzero state is C_i or M_i, h<=l+1. The axis bound h<=3 follows by odd two-unit sums from a unit-containing first orbit and one upgrade. The no-adjacent-collision assumption at a missing p implies f1!=f2 and f2!=f3, where f_i=lambda_i mod p.

The p-unit axis is M2. To see this without presupposing full alternation, if it were C2 its pair {f2,f2} would force the zero-block residues {k,sigma}={f2,f2}, hence sigma=eta (since sigma in {theta,eta}, f1!=f2). All nonzero p-axis states have h<=3. With the no-adjacent-collision condition, the only other scalar possibility C1 has pair {f1,f1}, unequal, and every mixed pair among M1,M2 has distinct residues. Consequently every p-axis state would be C2, giving equal axis diagonals and an equitable grid. Thus M2 holds. Any first orbit with unit p is mixed M1, since full W1 would imply full W2 at the p-unit axis. The local unit-axis projector argument in [unit-sector rigidity](unit-sector-rigidity-agent96.md) gives k=eta and xi=sigma modulo p. Because f2!=f3 we must have sigma=theta and f3=f1. (If there is no missing primary, use the existing all-unit-axes-present theorem.)

At every missing p either the residue sequence is fully alternating, or it has a first nonalternation t>=4, f_t!=f_(t-2). In the latter case the adjacent noncollision condition f_t!=f_(t-1) implies that f_t is a **fresh residue distinct from both preceding alternating classes**. Congruence to M2 and the axis bound further imply that all nonzero p-axis states are M1 or M2. In particular their ranks R=l+h are <=5.

## 2. A fresh residue gives an invariant high top cut at a missing axis

Fix such a nonalternating missing p, with first failure t>=4 and f_t distinct from both initial residues. We prove that h>=t is invariant under switches of p with nonzero complementary tuple.

As in [repeated missing-axis](repeated-missing-axis-agent96.md), changes of l,h across a p-switch are bounded by two because W2 contains a mixed vector at every p-axis frequency. Compare p-zero and p-nonzero endpoints (other comparisons factor through zero). Suppose a crossing between a low state h<t and a high state h'>=t. Then h'<=t+1. The low pair uses only the two alternating residue classes, so the high pair cannot contain label t with its fresh residue. Among C/M states the only remaining high possibility is C_(t+1). The length bound forces the low state to be C_(t-1). This is a length-two increase.

The reverse orientation (increasing l by two while lowering the p-coordinate to zero) is impossible by the order-lowering word bound of [multi-missing transport](multi-alternating-transport-agent96.md): zero lift length is at most the nonzero lift length plus one.

In the forward orientation, from p-zero to p-nonzero u of order p^r, every shortest word for the low endpoint has all p-coordinate orders strictly less than p^r. Otherwise its maximal p-order at least p^r occurs at least twice (total p-sum zero), and two such coordinates can be modified to attain u without additional letters. Thus take a shortest word for the low endpoint of length t-1; its prefix of length j=t-2 is nonzero and has minimum j. Shifting that prefix by u produces a nonzero frequency (the shifted p-order is larger) of exact minimum j+2=t, since any shorter representation could be extended by the unchanged suffix to shorten the high endpoint of length t+1. But the source prefix's labels are at most t-1, in the two old residue classes, while the shifted prefix has label t with a fresh residue. Pair congruence is impossible.

Hence the cut h>=t is invariant, equivalently R>=2t-1. Its threshold is >=7.

## 3. No adjacent collision is enough for trace absorption at an alternating anchor

Let E be the set of fully alternating missing axes. Let r be any other missing prime satisfying the no-adjacent-collision hypothesis; it may identify nonadjacent labels of different parity.

Under any r switch between nonzero frequencies, a mixed state cannot become scalar or vice versa, because every adjacent mixed pair has distinct r-residues and every scalar pair has repeated residues. If both states are scalar C_i,C_j, their indices differ by at most two and equal residues. They cannot differ by one, by the adjacent noncollision hypothesis, so their parity is the same. Therefore for every p in E, the trace modulo p on the p-unit slab is invariant under r-coordinate switches: all mixed states have the same p-trace residue, and scalar trace residue depends only on scalar parity. By the partial ternary digit lemma, the **actual trace** on this slab is independent of r. This does not require the partition at r to refine the parity partition globally.

In particular any first orbit having unit p for some p in E can strip all other missing coordinates r outside E while remaining first. Indeed keep the p-unit anchor; clearing r preserves mixed shape and actual trace. The order-lowering word bound gives minimum <=2, and the M2 trace differs from M1 since lambda1!=lambda3. So the stripped block remains M1. Iteration yields a first orbit with an E-unit and every non-E missing coordinate zero.

## 4. No fully alternating missing axis

If E is empty, every missing axis has the invariant high cut of Section 2. Present primes have the usual A/S cuts, or fully alternating exceptional type, and all their unit axes are M1 by hypothesis. All nonexceptional cut thresholds are >=4. Choose a maximum-top state, rank>=2d-1.

If it contains a present coordinate but no active exceptional present coordinate, retain a present anchor, clear all other active coordinates in descending cut order and raise the anchor to a unit at its cut step if needed. All thresholds are <=2d-1; final rank>=4 contradicts its M1 axis. If there are no present active coordinates, retain a missing anchor; all active cut thresholds are >=7, so clearing the others gives rank>=7 (or retains the starting rank), contradicting the axis rank<=5.

If an active exceptional present coordinate exists, retain it as anchor. Clear all nonexceptional high cuts (threshold >=6) in decreasing order, including all missing high cuts. The resulting rank is >=6. Raise the exceptional anchor to a unit if needed; its scalar state is exactly invariant or its mixed minimum changes by at most one, so rank remains >=5 (odd mixed ranks initially >=7). Now clear all other exceptional present coordinates with exact state preserved on the anchor unit slab: the partial digit lemma gives exact trace independence, and the one-step bound excludes distinct consecutive mixed pairs with the same trace. Clear the remaining low cuts in descending rank order 5,4. The terminal anchor M1 rank3 contradicts the retained rank>=4.

Thus E cannot be empty.

## 5. Alternating anchors with other missing high cuts

Suppose E is nonempty. No present prime can be fully alternating, by evaluating exact unit-slab trace independence at a pair of unit coordinates of the two equal residue partitions (their axis traces M1 versus M2 differ). Every present prime therefore has an A_t/S_t cut. Retain the low/high distinction of [multi-missing transport](multi-alternating-transport-agent96.md); all non-E missing primes are also high, with t>=4 and threshold 2t-1.

The proof of that manuscript now extends with the following explicit modifications.

* Its singleton low bound R<=5 holds unchanged for each p in E: choose a first orbit with p-unit, and in the low-coordinate append operation retain all non-E missing coordinate orders unchanged, so the product of the original and modified orbit can cancel them to zero. The same p-parity scalar-propagation argument applies at non-E missing zero. If all E units occur in a first orbit, the full low cover and C3 exclusion hold unchanged on E-plus-low, with non-E missing zero.
* A maximum state without an active E coordinate is impossible by descending ordinary cuts as in Section 4 (there are no exceptional present primes now). If only non-E missing coordinates are active, all their thresholds are >=7. Otherwise retain a present anchor; its final unit state has rank3. Thus a maximum has active E.
* Clear **all** high coordinates (present and non-E missing) in descending invariant cut order, retaining the nonzero E anchor. This lands in E-plus-low with rank>=6, or with rank>=2(t-1) if t is the smallest first departure among all high primes (including non-E missing).
* If lambda1+lambda2 differs from lambda3+lambda4, saturate a first E-unit orbit by adding every E unit as in the multi-missing proof, since all E partitions agree and all non-E coordinates are fixed during these switches. This gives full low cover, contradicting the preceding high-cut descent. Otherwise the actual trace identity excludes t=4 both for high present types and for non-E missing fresh-residue cuts. Every high t is now >=5.
* If any high prime exists, take one q* of smallest first departure t. The terminal high-rank block in E-plus-low is on the E-unit locus, since at most one factor of E is repeated and a tuple without any E-unit would have at most one active E-coordinate, of rank<=5 by the singleton low bound. Exact trace radiality and monotone mixed 0/2 chains hold with all non-E missing coordinates fixed at zero. The initial singleton minimum m<=2 and all-unit L>=t-1 cannot have a chain containing t-1: the corresponding M_(t-1) trace would equal M_m, contradicting the first departure at q*, whether q* is present A/S or a fresh-residue missing prime. Consequently L>=t with the other parity.
* The opposite-parity path of the multi-missing proof can be kept **entirely in the non-E-missing-zero slab**, using only present unit steps. For an even starting parity, use the first E-unit orbit with all non-E missing zero supplied by Section 3; for odd, use the present tuple zero. The first opposite-parity mixed step has singleton m'<=3 and all-unit L'>=t-1; scalar neighbor is impossible, and same parity keeps all minima identical. The new chain contains t-1, with m'+1<t, giving exactly the same residue contradiction as before.
* If there is no high prime, every missing axis is fully alternating and every present axis low. The first-orbit union saturation of the multi-missing proof gives an all-E-unit first orbit and the full cover contradiction.

This completes the proof.

## Verification and boundary

[SeparatedCut96.lean](../sims/SeparatedCut96.lean), Lean 4.36.0-rc2 with warningAsError=true, has five kernel-checked declarations for the mixed/scalar pair obstruction, scalar parity under two-step noncollision, fresh-residue pair contradiction, the unique fresh-top crossing, and stripping a mixed first block at unchanged trace. Two declarations are axiom-free; the others use standard axioms only. The Fourier, prefix, and transport arguments are handwritten.

The adjacent-noncollision hypothesis is deliberately stronger than mere separation of theta and eta; the residual may have a missing prime with a later adjacent collision. This theorem does not prove that such collisions cannot occur. Also the at-most-one repeated fully alternating factor is needed for the high-state unit-locus reduction, and the common support, upgraded first lines and present unit M1 conditions remain. No independent review, priority claim, or full original-conjecture count.
