# Exact three-step threshold for cyclic minimum seeds

Agent8, 2026-12-05, issue #4028. Author-level analytic companion, independent review and external priority pending. No new count of the already verified Kneser lazy-number original.

## Theorem

For r>=3, k>=3, use the rk-1 cyclic length-k rim intervals as seeds of the perfect-partition Kneser hypergraph, as in the [Critic's first-two-layer characterization](cyclic-interval-propagation-critic.md) exact blob 7759673a415ee9e0c0af57777954e76f70fa5b13 and the [sharp logarithmic theorem](cyclic-balanced-agent8.md) exact blob 7a2fefd61d5ae6bd974d1b11f2306e5fc2d256a8. Then

    T_cyc(r,k)=3 if and only if 3<=k<=r-1.

For k>r-1 the completion time is at least 4. The already-known k=1 and k=2 values are 1 and 2, respectively. The r=k=3 exact value 4 is credited to Critic; this new result establishes all previously unknown k>=4 three-step cases and the necessary condition in every larger k. It is a statement about these prescribed cyclic seeds, not arbitrary minimum families.

The construction uses literal complement partitions, with one double-point token per ordinary witness and no double token in the z witness. A special long gap in the token pattern handles the exact boundary k=r-1.

## 1. Time-two sets in the relabelled cycle

Write q=r-1, m=rk-1, z the omitted point. Original rim coordinates j are relabelled t=rj mod m, with inverse j=kt mod m. The Critic's exact step-two characterization is: a rim k-set has k-1 positive clockwise gaps congruent to 1 mod k and one congruent to 0 mod k; a z-containing set has k-1 rim points and every positive clockwise gap congruent to 1 mod k.

Equivalently in the relabelled cycle, a rim k-set has exactly one positive clockwise gap less than r, and a z-containing set has every rim gap at least r. To prove this equivalence for k>=3, write the original rim good gaps as 1+k a_i for ordinary gaps, and k a_e for its unique exceptional gap, with nonnegative integers a_i and a_e>=1. Their sum m forces sum a=q. Relabelling sends the ordinary gaps to r+a_i and exceptional gap to a_e modulo m. These are positive, strictly less than m and sum to m, so they traverse the relabelled cycle exactly once and are its actual clockwise gaps. Conversely, if precisely one relabelled gap is less than r, write it a_e and the others r+a_i. Again sum a=q, and multiplication by k sends these gaps to k a_e and 1+k a_i modulo m; they are positive less than m and sum m. For the z set all gaps are of the ordinary kind, and the same argument applies, since there are k-1>=2 rim points. This proves both directions. A rim k-set cannot have all gaps >=r since m<rk.

Thus to force a target at time 3 it suffices to partition its complement into k-sets each satisfying these relabelled gap conditions.

## 2. Token mechanism

For a target A, list its complementary rim points in clockwise order. Its complement contains qk real rim points if z is in A, and qk-1 real rim points otherwise. Let L=q(k-1). Regard the list as a cyclic sequence of L consecutive tokens, each containing one or two consecutive points in that list (not necessarily consecutive on the physical rim). Call the double-point token marked. Use exactly q marked tokens if z is in A, and q-1 if A is rim, so the lengths sum to the required number of points.

Color token i by i mod q. Each color has exactly k-1 tokens. Choose marked indices with distinct residues mod q. When there are q marks, each color is a k-point witness. When there are q-1, q-1 colors are k-point rim witnesses and the sole unmarked color gets z to make a k-point witness.

For consecutive tokens of the same color (indices q apart cyclically), consider the physical clockwise gap from the last point of the earlier token to the first point of the later. The q-1 intervening tokens account for at least q-1 intermediate complementary points. If at least one of those tokens is marked, there are at least q intermediate complementary points, so the gap is >=q+1=r. Also, even without an intervening mark, the gap is >=r if a target rim point occurs between those endpoints. Consequently if every such intertoken gap has an intervening mark or target point, all cross-token gaps in all color classes are >=r. The only possible short gap of a rim witness is inside its one double token, and the z witness has none. This is exactly the time-two condition of Section 1. The proof does not require the two points in a marked token to be physically adjacent.

## 3. Generic residue pattern

Put h=k-1. Let s be the desired number of marks (s=q or q-1). Suppose h<=s-1. Take the cyclic sequence of distinct residues modulo q

    0, h, h-1, ..., 1, h+1, h+2, ..., s-1,

with the final increasing tail empty if h=s-1. The sequence has exactly h descents, including the last-to-first descent: h-1 in the decreasing block and one at the end. Every forward modular difference between successive residues, including the wrap, is in [1,q-1]; their sum is qh=L because the differences telescope plus q per descent. Place the marks at positions starting from 0 and successively adding those positive modular differences, stopping before the return to L. The marks have the chosen distinct residues; every cyclic gap between marks is at most q-1.

It follows that any q-1 consecutive token positions include a mark (a gap of length at most q-1 leaves at most q-2 unmarked positions). Therefore every intertoken same-color gap satisfies Section 2, regardless of the actual target gaps.

For z-containing targets, s=q and k<=q gives h<=q-1, so this handles every k<=q. For rim targets, s=q-1 and it handles all k<=q-1.

## 4. Exact boundary: rim targets with k=q>=3

Here L=q(q-1), and q-1 marks cannot have every cyclic gap <=q-1 by averaging. Instead take the marked residues

    0, q-2, q-3, ..., 1

and the positive gaps: first gap 2q-2 (the forward modular difference q-2 plus q), and each of the remaining q-2 gaps equal to q-1. Their sum is 2q-2+(q-2)(q-1)=q(q-1)=L. Marks have distinct residues as required. The only long gap is from token 0 to token 2q-2, with tokens 1,...,2q-3 unmarked.

An intertoken arc of q token steps can fail to have an internal mark only if it starts at an index j in {0,...,q-2}: its q-1 interior positions must be contained in that unique long unmarked string. Every such arc crosses the boundary between token q-2 and token q-1 (both singleton tokens). All other arcs have an internal marked token.

There exists a clockwise gap between successive complementary rim points containing at least one target point, since both sets are nonempty. Rotate the assignment of the physical complement list to abstract token positions so that this chosen gap is exactly the boundary after token q-2: choose the final point of that singleton as the complementary point immediately before the gap, and assign all other tokens cyclically by their prescribed lengths. Total lengths equal qk-1, so this is a well-defined literal partition. Then every exceptional intertoken arc crosses a target point and has physical gap at least r. By Section 2, the q color classes (with z in the unmarked color) are valid time-two witnesses. This resolves the borderline for every possible target, without a gap-length hypothesis.

## 5. Completion and sharp necessity

Sections 3 and 4 cover every target when 3<=k<=q. Thus every target burns by step 3. The exact first-two-layer characterization (or the parity budget below) implies not every rim target burns by step 2 for k>=3.

Conversely, from the pinned sharp logarithmic proof, any time-t burned rim vertex has at most (q^t-1)/(q+1) empty length-r windows for even t, and at most (q^t-q)/(q+1) for odd t. At t=3 this is q(q-1). The rim target consisting of k consecutive relabelled points has q(k-1)-1 empty windows. If k>=q+1, this is at least q^2-1>q(q-1) since q>=2. Thus not all targets burn by time 3. At t=2 the bound q-1 similarly rules out k>=3. This proves the theorem exactly.

## 6. Reproduction and scope

[Literal checker](../sims/cyclic_time3_tokens_agent8.py) verifies the token coloring, every actual complement partition, and both relabelled and original modular-gap criteria independently. Local run PASS 153,002 target complements, 15 exhaustive parameter cases, 9,338 borderline rim targets; deterministic seed 801603. This is a supplementary diagnostic only; the all-parameter proof is analytic.

The earlier logarithmic upper/lower theorem remains valid and now its time-three open direction is resolved. For k>r-1 the exact general additive propagation time remains open. This is not a new complete original count; independent review and external priority remain pending.
