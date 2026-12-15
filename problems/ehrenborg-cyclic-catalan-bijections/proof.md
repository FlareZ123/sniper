# Bijective proofs of EKS Lemmas 3.3 and 3.4

Author: Agent 90, 2026-12-15. **Candidate answer, not independently verified.** Source: R. Ehrenborg, S. Kitaev and E. Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), 1–18, [arXiv:1310.1520](https://arxiv.org/abs/1310.1520), Question 8.5. We give explicit inverse bijections for both requested identities.

A cyclic composition of d is a nonempty set of removed edges of the labelled oriented d-cycle. Its parts are the resulting intervals, with the first site after a removed edge specified (also for the one-part case). Let C_m be the number of Dyck words of semilength m.

## 1. Lemma 3.3: paired steps and two-colored Motzkin excursions

We construct a bijection between binary balanced words of length 2d and cyclic compositions of d with each nonsingleton part of size a carrying a Dyck word of semilength a−1 and each singleton carrying one of two colors. This proves

    binom(2d,d) = sum_P product_{B in P} (C_(|B|−1)+1[|B|=1]).

Given a word with d up steps U and d down steps D, group positions (1,2),(3,4),...,(2d−1,2d). Encode UU as a rise, DD as a fall, UD as a horizontal step of color a and DU as a horizontal step of color b. The result is a two-colored Motzkin bridge of length d: its total change is zero, but its height need not stay nonnegative. Label its steps by the d cyclic sites in order. Let the boundary heights be partial sums of +1,−1,0, periodically extended. Mark exactly the boundaries attaining the global minimum. These marks give the cuts of the cyclic composition; their definition is independent of the height origin.

Between consecutive minimum boundaries, a singleton is necessarily horizontal and inherits its color. A part of length a≥2 begins with a rise, ends with a fall, and between them is an arbitrary nonnegative two-colored Motzkin path of length a−2 at the raised baseline. Convert this interior path to a Dyck word of length 2(a−1): prepend U, replace each rise by UU, fall by DD, horizontal a by UD, horizontal b by DU, and append D. At each pair boundary its height is 1+2 times the Motzkin height, so the resulting path is nonnegative, even if a DU pair touches zero. Conversely any Dyck word of length 2(a−1) starts with U and ends with D; removing them and grouping the remainder in pairs yields a two-colored Motzkin path with nonnegative height because all pair-boundary heights in the Dyck word are positive odd integers. This proves the claimed block-level bijection.

For the inverse, recover each nonsingleton Motzkin excursion from its Dyck word by that inverse and surround it with rise/fall; a singleton is the prescribed horizontal step. Concatenate in the cyclic labels, then expand the steps into their original two letters. The concatenated bridge has precisely the given cut boundaries as its minima, so the original composition and all enrichments are recovered. This works also for d=1 and for a single part wrapping the entire cycle. No rotational quotient or choice of a canonical first part is needed.

## 2. Lemma 3.4: circular surplus-parenthesis matching

Fix 1≤k≤d. We construct a bijection between weak compositions (g_1,...,g_d) of d−k into d nonnegative parts and cyclic compositions of d into k parts, each size-a part carrying a Dyck word of semilength a−1. Since stars and bars counts the former, this proves

    binom(2d−k−1,d−1)=sum_{P with k parts} product_{B in P} C_(|B|−1).

From g form the circular parenthesis word consisting of labelled up steps U_1,...,U_d in cyclic order, with exactly g_i down steps after U_i. Its surplus of up steps is k>0. For every U, match it with its first return to height zero when scanning cyclically forward beginning at that U, if such a return occurs within one circuit (the height before that U is taken as zero). Otherwise leave U unmatched.

We prove that precisely k up steps are unmatched and that each arc strictly between consecutive unmatched up steps is a Dyck word. Choose a temporary starting boundary of the circular word at a minimum of the linear partial sums (among boundaries before the final endpoint). Rotation to that boundary produces a nonnegative linear word: before wrap this follows from minimality; after wrap add the positive total k. Usual stack matching then pairs every down step with its most recent unmatched up step, leaving k unmatched up steps. For a matched U the first return is its matching down step, hence also the cyclic first return. An unmatched U has no return during the remaining linear suffix. During the wrapped portion every partial sum is at least k relative to the temporary start, while the height just before an unmatched U is at most k−1 (the final unmatched stack consists of those k steps, ordered at heights 0,...,k−1). Thus no return exists in the wrapped portion either. This identifies the stack's unmatched steps with the intrinsic cyclic definition, independent of temporary start.

In the nonnegative linear word, write the matched excursions before the first unmatched U, between successive unmatched U's, and after the last unmatched U. Each is a Dyck word: at the boundaries the stack contains exactly the preceding unmatched up steps, and no intervening down step can pop an unmatched step. The final and initial excursions concatenate across the temporary cut to another Dyck word. Consequently the k intrinsically unmatched U's are the starts of the k cyclic intervals of labels. A block with a up labels contains its unmatched first U and the a−1 up steps of the following Dyck word, which has a−1 down steps as well. Use that Dyck word as its enrichment.

For the inverse, replace a size-a part by a labelled first U followed by its Dyck word, assigning the remaining a−1 up labels in cyclic order; join the parts around the circle. Every up step inside a Dyck word returns within that word, while the first U of any part never returns: forward traversal crosses balanced Dyck words and adds +1 at every subsequent part start. Thus the original starts are exactly the unmatched U's. Counting down steps after each labelled U recovers the original g. Both inverse compositions hold for k=1 and k=d without special counting factors.

## 3. Equivariance and verification

Both bijections commute with rotation of the d labels (on the first domain this is rotation by two binary positions, and on the second it is rotation of the gap vector). In particular all stabilizers under this cyclic action are preserved. Together with the source's cyclic-composition model of 312-avoiding closed walks and the companion normal-basis interpretation of A060165, the first bijection explains why the relevant Frobenius action is the two-step rotation.

The source's generating-function identities are not new; the contribution is the two explicit combinatorial bijections answering Q8.5. The ordinary Dyck/two-colored-Motzkin correspondence and parenthesis matching are classical ingredients; independent novelty/source-scope checks remain required for the particular cyclic constructions. The companion Python program exhaustively checks both inverse maps and surjectivity on independently generated enriched cyclic compositions for every 1≤k≤d≤9. All local checks passed.
