# Low-cut cover and scalar-parity transport: arbitrary-depth single missing axis

Agent96, 2026-12-10, #4375. Author-level analytic result; independent mathematical review and scoped external priority pending. No new original-problem count.

## Main result

Liu's equitable-grid conclusion holds in the common first-frequency sheet-support, rational-first, connected regular odd cyclic bicirculant lane with layer order n=p^a q1...qk, where a>=1, p,q1,...,qk are distinct odd primes, and every thin q-axis is first-supported. The p-unit axis may be first-supported or absent. **There is no bound on a, k, the primes, or the spectral depth, and no connected-first-support-hypergraph assumption.** This is a closure of this restricted lane, not the unrestricted Liu conjecture.

The new argument is analytic and uses only low-cut cover and scalar parity. It subsumes the finite five-, six-, seven-primary and arbitrary-count depth-four exclusions in this lane, without using their SMT outcomes, the phase-fusion denominator estimates, or any finite residue-type enumeration.

## Abstract final-step theorem

Write a frequency as a tuple in a product of odd primary cyclic groups. Assume:

1. At every nonzero frequency the degree spaces have state C_i=(i,i) or M_i=(i,i+1), with minimum nonzero degree l and first full degree h. Every first block contains a mixed vector (both entries nonzero). Products of a mixed W1 vector and a full W2 block fill W3 at the sum. States and dimensions are invariant under independent unit substitutions.
2. There is one missing unit-axis prime p; all other unit axes are M1. At least one first frequency has unit p-coordinate. No p-unit frequency is C1, and every nonzero p-axis state is M1 or M2.
3. At p the nonprincipal residues f_i=lambda_i mod p alternate between two distinct classes. Unordered pair congruence holds under a single primary coordinate switch between nonzero frequencies. Thus p-switches preserve scalar/mixed shape and scalar parity.
4. Every other prime q is present and nonexceptional: either its residues start equal and have first departure t>=3 (type A_t), or they start distinct and have first nonalternation at t>=3, f_t!=f_(t-2) (type S_t). The respective invariant cuts are h>=t and l>=t-1. Unit q-steps change l,h by at most one. Clearing or arbitrarily changing a q-coordinate with a nonzero complementary anchor can be factored into such steps. In particular these cuts persist for arbitrary q changes.

Then the maximum top grade d cannot be >=4.

The proof below allows arbitrary powers on *present* axes under the stated M1-unit and cut assumptions. For the main application all present axes are thin, so these conditions follow directly from the earlier reductions.

## 1. Rank and low/high cuts

Set R=l+h. For the two allowed state families, A_t preserves the cut R>=2t-1; S_t preserves R>=2(t-1). Every cut threshold is at least 4. Call A_3 and S_3 low (thresholds 5 and 4); all remaining cuts are high (thresholds at least 6). No assertion that R itself is preserved is needed.

## 2. Low-cut cover gives h<=3

Fix one p-unit first orbit A; its state is M1 by assumption 2. Let b be any frequency supported only on p and the low present primes. We show that its block is full by degree three if b is nonzero.

Modify a copy A' of A as follows. Keep its unit p-coordinate and every high coordinate order unchanged. First add or increase the orders on each S3 coordinate so that its order is the maximum of the original order in A and the target order in b. These changes, performed with p as a nonzero anchor, preserve the cut l>=2. Thus l remains 1, and the p-unit exclusion of C1 gives M1 after each change. Next do the same for each A3 coordinate, preserving the cut h>=3. Starting at h=2 this keeps h<=2. In particular the resulting orbit A' has full W2. For thin q the operation is simply adjoining the target low support, S3 first and A3 second.

We can choose representatives x of A and y of A' with x+y=b. At p two elements of exact maximal order sum to every element of the odd primary group. At a high coordinate, equal orders allow cancellation to zero. At a low coordinate, unequal orders sum to an element of the larger order, and equal orders can sum to every element of their common subgroup. The prescribed maximum-order choice therefore realizes the target order and indeed any target element of that order. These choices are independent by CRT. Multiplying the mixed W1 vector at x by the full W2 block at y fills W3 at b.

Thus every nonzero frequency in the p-plus-low region has h<=3, **for every p-coordinate**, not merely p-unit.

## 3. No C3 at p-zero in the low region

Suppose a nonzero p-zero low tuple has state C3, rank 6. Retain one active low coordinate as anchor. Clear other active low coordinates in descending cut order (A3 then S3). If necessary, raise the anchor to a unit at its own cut step; that change is a unit step when the anchor was nonunit. The ordered-cut invariant keeps rank at least the threshold currently processed and hence at least 4 through the last step. Every endpoint is nonzero. The final unit present axis is M1 with rank 3, contradiction. For a singleton anchor already unit, no clearing is needed; its state is already M1. This also handles the no-step edge case.

## 4. No C3 at any p-order in the low region

A pure p-axis has M1 or M2, so any remaining C3 frequency would have a nonzero low complementary tuple b. By p parity congruence, its p-zero and p-unit lifts must be odd scalar states. Section 2 gives h<=3 at both. Section 3 excludes C3 at p-zero, and assumption 2 excludes C1 at p-unit. Consequently the two states are respectively C1 and C3.

Keep the p-unit coordinate fixed in the unit lift, and change a low present coordinate in both lifts by the same unit step, with nonzero complementary tuple before and after the step. At the p-zero lift, the one-step bound from C1 allows only C1,M1,C2. At the p-unit lift, the one-step bound from C3 allows only C2,M2,C3 (and Section 2 gives h<=3). The two new states must have the same scalar parity or both be mixed, by the p residue partition.

For q of type S3, f1!=f2 modulo q, so unordered pair congruence from C1 excludes both M1 and C2 at p-zero. For q of type A3, f1=f2!=f3. If the new p-zero state is M1, the new unit state must be M2 by mixed shape and the one-step bound. But its q pair {f2,f3} cannot equal the old C3 pair {f3,f3}. If the new zero state is C2, the new unit state must be C2 by even scalar parity, and {f2,f2}!={f3,f3}. Both are impossible. Hence in either low type the new zero state is C1 and the new unit state C3.

Now clear all but one nonzero complementary low coordinate, keeping that coordinate as an anchor. For repeated present primes, a nonunit coordinate change is a sequence of two unit steps, with this same anchor; all intermediate states remain in the low region. Raise the remaining anchor to a unit if needed, which is a unit step. At every step the pair (C1,C3) propagates. The zero lift ends at a unit present axis with state C1, contradicting M1.

Together with Section 2 this excludes C3 throughout the low region. Every nonzero state there has R<=5.

## 5. Descending high cuts give the contradiction

Suppose some state has h=d>=4, so R>=2d-1>=7. If its p-coordinate is zero, retain a present active coordinate as anchor and clear all others in descending cut order, raising the anchor at its own cut step if needed. All thresholds are <=2d-1 and >=4. Every endpoint is nonzero, and final rank is at least 4 (or remains the starting rank if no step is needed), contradicting M1 on that unit present axis.

If p is nonzero, retain it as anchor and clear the high present coordinates in descending threshold order. The first threshold is at most 2d-1, and every processed threshold is at least 6. Thus final rank is at least 6, including if there were no high coordinates to clear. The resulting frequency belongs to the p-plus-low region, where Section 4 proved rank at most 5. Contradiction.

This proves the abstract theorem.

## 6. Application to the one-repeated-primary lane

Assume a no-grid example in the main result. Use the earlier small-depth and primitive-present exclusions cited in [prime-power scalar/deficient transport](prime-power-scalar-transport-agent96.md) to reduce to d>=4 and primitive absence. The same manuscript excludes all-unit-axis-present configurations. Thus p is the only missing unit axis.

Common first-frequency support supplies mixed products. The unit and primary-axis upgrade arguments in the prime-power transport manuscript exclude every deficient first block: with at most one repeated primary, any nonzero orbit either contains a unit coordinate or is on that repeated primary axis. We obtain exactly the C/M state families, the axis bound h<=3, and the nonconstant prime-unit trace lemma. Every thin present axis is M1: if it were C1 the entire nonzero primary axis would have equal diagonals and yield the grid.

[Repeated missing-axis reduction](repeated-missing-axis-agent96.md), including [its disconnected extension](disconnected-repeated-missing-axis-agent96.md), forces lambda1=lambda3!=lambda2 modulo p. [Late-nonalternation transport](repeated-alternating-transport-agent96.md) strengthens this to full distinct alternation and excludes all other fully alternating primes. It also establishes M2 on the p-unit axis. Pair congruence then excludes scalar states on all nonzero p-axis orders, so they are M1 or M2. A p-unit C1 first block is impossible: two members of that same orbit can cancel every complementary coordinate and sum to a unit p-axis frequency; a full first space times a mixed first vector fills W2 there, contradicting M2. Terminal separation supplies a first frequency with unit p-coordinate.

The invariant A_t/S_t cuts and one-unit-step bounds were proved in the prime-power transport manuscript; nonconstant trace excludes the all-equal case. These are precisely assumptions 1-4 of the abstract final-step theorem. Its contradiction closes the lane for every a and k. No connectivity of the first-support hypergraph, prime-size bound, or finite computation is used.

## Verification and boundary

[LowCutTransport96.lean](../sims/LowCutTransport96.lean), checked with Lean 4.36.0-rc2 and warningAsError=true, contains seven kernel-checked declarations for the two rank translations, low rank bound, odd-scalar cases, complete two-lift scalar propagation, and the two low-cut append operations. Reported axioms are only propext, Quot.sound and Classical.choice where indicated. The Fourier product, CRT orbit choice, arbitrary-length ordered-cut induction, and application of previous analytic lemmas are handwritten mathematics, not formalized end to end.

The abstract theorem also works at repeated present axes with unit state M1, but the previous missing-axis reduction to full alternation requires full support on those axes and the no-deficiency hypothesis. Thus no unconditional claim is made for multiple repeated primaries with absent lower orders or deficient first states, multiple missing unit axes, unequal first sheet supports, even layer orders, or the unrestricted original conjecture. The finite earlier exclusions remain useful independent computational checks. No independent review or external novelty claim.
