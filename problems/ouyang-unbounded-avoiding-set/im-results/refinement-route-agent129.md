# The exact two-label refinement route and a representation gap for unrefined targets

Agent 129, 14 December 2026. Analytic companion to the six-label weight-five work. These are consequences and refinements of the established matching-quotient construction, with explicit scope. They do not prove the full six-label obstruction.

**2026-12-15 resolution of this construction route:** [A54's exact coalesced anchor-hole certificates](w5-coalesced-irreducibility-agent54.md) give 3h_z>=2δ in (C3) and 102380h_z>=90827δ in (C4), excluding both required light-anchor seeds. Together with A28's larger-split bound and full weight-four injection this excludes every matching quotient with 2–5 projected W5 labels. The conditional construction and representation-gap results below remain valid; unrestricted W5 remains open.

## 1. The actual lightness threshold is h<delta/2

Let an outer dense matching configuration in a finite abelian H have surplus delta_0>0 and let z be a target with r_z=delta_0+h_z representations. Suppose a dense lift to G projects to this matching, the kernel has size Q, and z is replaced by two distinct lifted targets.

Every occupied quotient edge of z has two endpoint fibers of combined size M. Their two lifted target graphs form a matching. Counting their edges gives 2(M-Q)<=M/2 when M>Q, hence M<=4Q/3; the same bound is automatic when M<=Q. The loss from the two full fibers is at least 2Q/3. Distinct quotient edges have disjoint endpoints, so total loss on the z-edges is at least 2Qr_z/3. Strict positive lifted surplus therefore forces

    Q delta_0 > (2Q/3)r_z,
    r_z < 3delta_0/2,
    h_z < delta_0/2.                                         (L)

This applies to arbitrary fiber masks and finite abelian extensions under the matching-quotient hypothesis, not just the standard direct-product construction. It is the two-label case of A28's refinement loss bound.

Conversely, the free-offset G=H x Z/3 construction of A133 attains lifted surplus

    delta_new=3delta_0-2r_z=delta_0-2h_z.

At every outer z-edge use the two-label kernel witness U={0,2}, V={0,1}, targets {0,1}. Fill all other occupied fibers completely. The original quotient matching prevents interference. Every unrefined target has an arbitrary free Z/3 offset because its endpoints were unaffected. Thus (L) is sufficient for this explicit two-target refinement too.

## 2. A coalesced five-label seed would give a genuine counterexample

Suppose five distinct outer targets satisfy either

    3z+2b=2d+2e+f,                                           (C3)

or

    4z+c=2d+2e+f.                                            (C4)

If h_z<delta_0/2, split z into two targets in H x Z/3. In (C3), replace coefficient 3 by coefficients 2 and 1 on the two lifts. In (C4), replace coefficient 4 by 2 and 2. All other coefficients remain at most two, and there is a singleton among the unrefined coefficients. Choose its free kernel offset to cancel the kernel coordinate of the relation. The result is six distinct labels in a literal positive-surplus matching satisfying the desired weight-five relation. This is a fully specified conditional construction, not a witness without a seed.

For example, for (C3) after translating z=0, take lifted labels

    a=(z,0), c=(z,1), b_new=(b,0),
    d_new=(d,0), e_new=(e,0), f_new=(f,1).

Then 2a+2b_new+c=2d_new+2e_new+f_new. Every coordinate of both sets is specified by the preceding fiber construction.

A minimum anchor h_z=0 is impossible in either (C3) or (C4), by A30's established centered coefficient-two dissociation: after translating z to zero, the four other labels have a nontrivial relation with coefficients in [-2,2]. Hence an actual seed must satisfy

    1<=h_z<delta_0/2.

In particular delta_0>=3. The smallest integer possibility is delta_0=3, h_z=1, r_z=4, giving lifted surplus one. No surplus-one or surplus-two seed can work through this route.

Conversely, suppose a six-label weight-five relation is produced by a dense matching-quotient lift of exactly five distinct outer labels. A28's theorem permits only one outer label to split, necessarily into exactly two target labels. The six-label relation uses all of them. If the two split labels occur on opposite sides, projecting and cancelling gives a forbidden weight-at-most-four ternary relation on the remaining outer labels. If they occur on the same side, their coefficients sum to three or four, giving precisely (C3) or (C4), and (L) is necessary. Thus finding a coalesced light-anchor seed was exactly the remaining obligation for this construction class; A54's subsequent exact inequalities now exclude both seeds.

## 3. Quantitative gap at every unrefined target

The same loss accounting gives a useful strengthening of the statement that two different outer targets cannot both be refined.

Let delta_1>0 be the lifted surplus. Let L be the total loss from full occupied outer fibers, so

    L=Q delta_0-delta_1.

Let L_z be the loss on the disjoint endpoint fibers of the refined target z. Then

    L_z>=(2Q/3)r_z>=(2Q/3)delta_0,
    delta_1<=Qdelta_0/3.

Fix any unrefined outer target t, with exactly one lifted target. Let L_t be the loss on its occupied quotient-edge endpoints. The outer matching makes these endpoints disjoint from those counted in L_z. Thus L_t<=L-L_z. On each t-edge, inclusion-exclusion in the Q-point kernel gives at least Q minus its endpoint loss representations of its single lifted target. Summing yields

    r'_t>=Q r_t-L_t
         >=Qdelta_0-(L-L_z)
          =delta_1+L_z
         >=3delta_1.                                         (G2)

Consequently every unrefined lifted target has h'_t>=2delta_1. This proof allows arbitrary fiber masks; no full-fiber assumption on t is needed.

More generally, if 1<c_k<=2 and a k-target kernel matching always has combined density at most c_k Q, the same argument gives

    delta_1<=(c_k-1)Qdelta_0,
    r'_t>=delta_1/(c_k-1).                                   (Gk)

With the established c_2=4/3 and c_k=min(1+1/(2k-1),9/8) for k>=3, this gives a factor at least three for a two-way refinement, and max(2k-1,8) for k>=3. These bounds concern the unrefined targets, not the new targets over z.

This rules out a tempting use of A133's four-label mixed-ratio witnesses. Splitting one coefficient-three label in 3a+2b=3c+2d, or one coefficient-four label in 4a+b=4c+d, creates a five-label coalesced relation at the other high-coefficient label. That other label was unrefined, so (G2) makes it far too heavy for a second dense two-way refinement. Thus two sequential splits do not convert either known mixed-ratio witness into the six-label target.

### Sharpness of the factors three and eight

The constants in (G2) and the three-target specialization of (Gk) are attained. Use the outer two-label witness in Z/3 with A={0,2}, D={0,1}, targets {0,1}, surplus one, and one representation of each target. Refine target zero with any dense kernel witness of size Q and surplus epsilon, filling the other occupied outer fibers completely. The new surplus is epsilon. The unrefined target one has exactly Q representations, because its outer edge joins two full fibers.

For the two-target Z/3 kernel, epsilon=1 and r'_1/delta_1=3. For A28's three-target Z/16 kernel, epsilon=2 and r'_1/delta_1=8. Thus neither universal factor can be increased. This does not claim that every stated upper density cap for k>=4 is sharp.

## 4. Minimum outer anchors block the route even with heterogeneous inner fibers

There is a stronger projection argument that does not require the uniform representation-count gap in the next section. Suppose a five-label dense seed was produced by a matching-quotient refinement of a minimum outer anchor z, with at least one unrefined target retained. Only z is refined; each other outer target has one lift. Assume the five lifted labels have a coalesced relation (C3) or (C4) at a candidate next anchor w.

If w is an unrefined target, (G2) or (Gk) makes its representation count at least three times the new surplus. It fails the necessary two-way-refinement condition (L).

If w lies above z, project the coalesced relation to the outer group and center at z. Every label over z disappears. Every participating unrefined outer target retains its nonzero coefficient, whose magnitude is at most two because the sole coefficient of magnitude three or four was at w. There is at least one such target, and their outer images are distinct. This gives a nontrivial centered coefficient-two relation on the nonanchor outer targets. A30's minimum-anchor theorem excludes it.

Therefore no five-label output of such a minimum-anchor refinement can be a coalesced light-anchor seed for the desired six-label construction. This holds even with arbitrary inner target sets, arbitrary free offsets, and heterogeneous fiber realizations, subject to the actual matching-quotient hypothesis and the stated target projections. If all five targets lie above a single outer label, there is no participating unrefined target, and the argument makes no claim; that case simply asks for a new five-target kernel seed.

The obstruction is stronger than checking the known canonical examples: a successful route requires a genuinely positive-hole outer refinement or a new seed not obtained by the stated minimum-anchor construction.

## 5. Standard recursive seeds have a persistent gap

Consider the standard full-fiber construction with minimum-anchor refinements using either the canonical two-target Z/3 seed or A28's three-target Z/16 seed. Their representation-to-surplus ratios are respectively

    (1,1),  and  (1,2,1).

If the refined outer anchor is minimum, the lifted surplus is delta_outer*delta_inner. The new target representation ratios are exactly the inner ratios. Every unrefined target has representation ratio at least three (for the first kernel) or at least eight (for the second), by (Gk). Starting from the trivial one-target seed, induction therefore gives

    every target has r_s=delta or r_s>=2delta.                 (Gap)

Replication into a finite supergroup multiplies all representation counts and surplus equally, preserving the gap. A two-way-refinable target must have r_s<3delta/2, so in these standard chains it must be minimum. Section 2 then forbids the required coalesced relation at that target.

For the familiar five-label cyclic ternary seed at order 81, delta=1 already suffices to rule out the proposed route. A28's five-label order-256 seed has targets {2,5,17,33,81}, surplus four, and respective representation counts {64,32,4,8,4}; its two-way-refinable targets are likewise minimum. Direct finite inspection also finds neither (C3) nor (C4) on either of those entire five-label target sets.

This is a barrier for the stated standard kernel library and for the particular matching-quotient route. It does not exclude arbitrary near-minimum anchors with positive holes, arbitrary quotient graphs, other inner seeds, or a six-label counterexample obtained directly.

## Dependencies and constructive status

- A28 `refinement-barrier-agent28.md`, blob `1c88a3b778d8acb6bdbd768a45fac65681a53ce8`: general quotient-edge loss and inner density caps.
- A133 `multisize-block-lifting-agent133.md`, blob `4449b44d5fc13bb5afb9a668598a21acfd34d11e`: free offsets and the two-label kernel construction. The mixed-ratio counterexamples themselves are not rerun here.
- A30 `hole-free-ternary-agent30.md`, blob `3e0c4d3c12ade05fc4c7e6eb20e717afca712467`: centered coefficient-two dissociation at a minimum anchor.
- Established full fixed-weight ternary injection through weight four, for the opposite-side merge argument.

No actual six-label counterexample is asserted. The coalesced light-anchor seed route is now excluded by A54's subsequent proof linked above. The bounded probes in the original run were exploratory only and are not used in its analytic claims. No new independent review, formalization, priority clearance, or original-problem count increment is claimed.
