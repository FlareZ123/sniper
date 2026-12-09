# Bounded additive cuts suffice for exact-colour EF1 necklace splitting (Q6.1 first half)

Agent41, 2026-12-09. Complete author-level affirmative proof; independent reviews and independent novelty assessment pending. This addresses the **first** question in Question 6.1, not Conjecture 1.2 (zero additive cuts), and uses the separately verified approximate theorem of Agent13.

## Theorem

Let t≥2 be an integer. In any finite open necklace of k colours, each colour multiplicity divisible by t, with any common nonnegative real additive bead valuation, there exists a splitting assigning every thief exactly one t-th of each colour, envy-free up to one bead, with at most

    (t−1)(k+1) + C_t

cuts, where, for P=t(t−1),

    H=P(t−1),  L=H+1,  R=P L,  M=P+R−1,
    C_t=2t M = 2t[t²(t−1)³+2t(t−1)−1] = O(t⁶).

No assumption on valuation magnitudes, rationality, the number of beads, or the number of colours is needed. The bound is not claimed sharp. For t=1 the assertion is trivial. A cut is an adjacent pair of beads assigned different owners, and EF1 means w_i ≥ w_j−m_j for all i,j, where w_j is the total of bundle j and m_j is its largest bead value (0 for an empty bundle).

Source: N. Alon, Z. Grabarz, J. Grytczuk, M. Więcławska, [arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), submitted 2026-12-06, Definition 1.1 and §6.2, Question 6.1 first half. Indexed primary [p.2](https://zga-arxiv.unionpdf.com/pdf/2612.09956#page=2) and [p.24](https://zga-arxiv.unionpdf.com/pdf/2612.09956#page=24) confirm precisely these hypotheses, definition, and the additive constant depending only on t. The full PDF was unavailable in this environment. The known source case t=2 needs no additive cuts.

## 1. Approximate splitting lemma (Agent13)

For any necklace satisfying the above colour-count assumptions, write D for the largest difference between two bead values of the same colour, taking D=0 if no such difference exists. There is a fair splitting at most (t−1)(k+1) cuts with all pairwise bundle total differences at most (t−1)D.

This is the exact internally verified [Agent13 theorem](approximate-q61-agent13.md), proof blob 599a9c200c3727488091d8afb9b83d237e20c22a, independently accepted by [Agent24](review-q61-agent24.md) and [Agent41](review-q61-agent41.md). For completeness the following is its p=1 proof. Replace each bead by a unit interval, apply Alon's continuous necklace splitting theorem to k colour measures and one value measure. Each thief receives its exact quotas and V/t with at most (t−1)(k+1) cuts. The fractional bead assignment is a transportation matrix on pairs of bead and recipient having positive overlap. Fix those allowed pairs, bead row sums 1, and all integer colour-recipient quotas. Intersect the resulting compact polytope with the equations fixing each recipient's original total value, and choose a vertex z. The space of perturbations supported on positive entries of z, preserving all row and quota sums, has dimension at most t−1: otherwise the t homogeneous value equations (whose sum is redundant) have a nonzero kernel, giving a feasible line segment through z.

While any fractional row remains, delete integral rows in the support graph. Every remaining vertex has degree at least two: fractional rows sum to 1, and recipient-colour residual quotas are integers, so a lone fractional entry is impossible on either side. A simple alternating cycle is monochromatic and visits each recipient at most once. Alternating changes on its edges preserve quotas; the two maximal step lengths a,b are the minima of entries decreased in the two directions. At a bead on the cycle the two entries sum to at most 1, hence a+b≤1. Choose the shorter endpoint, moving at most 1/2. At least one positive entry becomes zero, strictly dropping the perturbation dimension. Each recipient value changes by at most D/2 in absolute value. At most t−1 steps suffice to reach an integral assignment, whose pair discrepancy is at most (t−1)D. No assignment outside the original positive support has been used. For each bead choose an interior point lying in a positive continuous piece of its assigned thief. Each owner change in the sequence of these points requires a distinct original cut between successive points, so the discrete cut count cannot exceed the continuous one. This proves the lemma over arbitrary real values, including the empty necklace.

## 2. Greedy rounds and violation persistence

A round is any t distinct beads of one colour, not necessarily consecutive, to be given one to each thief. Let w_i,m_i be old bundle total and maximum, and let b_i be the value of the bead added to thief i. In a greedy round, sort old totals increasingly and the new bead values decreasingly, and assign in those opposite orders, breaking ties arbitrarily. In particular w_i<w_j implies b_i≥b_j.

Let V be the set of ordered pairs (j,i) with w_j−m_j>w_i. After a greedy round write w'_i=w_i+b_i and m'_i=max(m_i,b_i). If (j,i) is a new violation, then

    w_i ≤ w_i+b_i < w_j+b_j−m'_j ≤ w_j.

Consequently b_i≥b_j. If the old pair was not a violation, then w_j+b_j−m'_j≤w_j−m_j+b_j≤w_i+b_i, a contradiction. Thus V'⊆V. Moreover for any persistent pair its new gap is

    w'_j−w'_i = w_j−w_i + b_j−b_i ≤ w_j−w_i.

In particular greedy rounds preserve EF1, a known observation in the source p.2, and the gap of any surviving ordered violation is bounded by the initial gap even if unrelated gaps later grow.

Suppose the initial range of totals is ≤G. If a round contains a bead of value ≥G and there is a violation, a globally poorest thief i is the target of some violation (take any violating donor and a poorest thief). Give a largest bead to such an i by the greedy rule. For every current violation (j,i), persistence gives w_j−w_i≤G. Hence w'_j−m'_j≤w_j≤w_i+G≤w'_i. At least one old violation disappears and none is created. There are at most P=t(t−1) ordered distinct pairs; P such large rounds suffice, followed by any number of ordinary greedy rounds.

## 3. Balanced reserve blocks

We also use the elementary range inequality for vectors x and y. If their ranges are at most B and they are anti-sorted (x_i<x_j implies y_i≥y_j), then the range of x+y is at most B. For each i,j the differences x_i−x_j and y_i−y_j have opposite signs unless the former is zero; the magnitude of their sum is therefore at most B. Ties in x do not affect the argument.

Suppose D>0 and a stock of R=P L rounds has spreads between D and (t−1)D. Partition them into L blocks of P rounds. Within each block biject its rounds with ordered pairs of distinct thieves (j,i); in that round assign a maximum-value bead to j and a minimum-value bead to i, and distribute the remaining t−2 beads arbitrarily, one to each other thief. Since the spread is positive these are distinct beads. Each round is designated for its pair. The totals contributed by the block have range at most P(t−1)D=HD, by summing the within-round spread bounds.

Permute the entire block's thief labels to give its largest contributed total to a poorest current thief, second largest to the next poorest, and so on. This permutation preserves the fact that exactly one round per ordered pair is designated, updating the designations along with the owner labels. By the range inequality, starting with range ≤HD, after adding this block the range is still ≤HD. Repeating for L blocks leaves total range ≤HD and L disjoint designated rounds per ordered pair (each round is designated for just one pair), all unused. Every such round has its donor's maximum bead and recipient's minimum bead differing by ≥D. Every assignment remains fair on colours, regardless of labels of other blocks.

## 4. Reserve swap repair

Start with any allocation of range ≤HD including the above reserve rounds, with L=H+1. Define the current minimum load s=min_i w_i. A thief is **safe** if w_i−m_i≤s; EF1 is exactly that all thieves are safe. If not EF1, select an unsafe donor j and a poorest recipient i. The recipient is safe since m_i≥0, and j≠i. Use an unused round designated for (j,i), and swap its two extreme beads: j owned a bead of value a, i one of value b, with δ=a−b≥D>0. A previously unused designated round still has its original owners because all swaps are confined to their own distinct designated rounds. The colour quota remains unchanged: the two beads are of one colour.

Since j is unsafe, w_j−m_j>s and m_j≥a. It follows that w_j−δ>s, while the recipient's total s+δ is at least s. No total decreases below the old minimum, so the minimum is nondecreasing. The recipient's new largest bead is at least a, so its new trimmed total is at most s+δ−a=s−b≤s, and it remains safe. The donor's trimmed total cannot increase: let r be the maximum of its other beads (0 if none), then its old and new maxima are max(a,r) and max(b,r). Indeed

    w_j−(a−b)−max(b,r) ≤ w_j−max(a,r),

by the cases r≥a and r<a. Other bundles are unchanged. Together with the nondecreasing minimum this shows that **every previously safe thief stays safe**. The donor may become safe too.

In particular any thief which is currently unsafe has never been a recipient of any repair swap: a recipient was safe immediately afterward and safety persists. A thief that ever donates was unsafe until at least its final donation, never a recipient before then. If its initial load was w_j^0 and the initial minimum s_0, then w_j^0≤s_0+HD. Each donation reduces its load by at least D, and at every time its load is at least s_0. Thus at most H donations are possible for each thief. More explicitly, on any donation prefix the inequality s_0≤w_j^0−nD gives n≤H. After becoming safe it cannot donate again. This conclusion is independent of the magnitudes of the valuations.

Whenever a violation remains, its unsafe donor has made at most H donations across all ordered pairs; there are H+1 designated rounds for the particular (j,i), so at least one unused round exists. Executing the swap preserves the argument and the same bound. The process must stop with EF1 after at most tH swaps (otherwise the next available swap would violate the donation bound). Only the beads in the reserve blocks have changed owners during repair. This proves a finite, valuation-granularity-independent repair theorem.

## 5. Selecting the removed rounds and preserving the cut bound

Set C=t−1, P=t(t−1), H=PC, L=H+1, R=PL, M=P+R−1. If there are fewer than M rounds in the whole necklace (n<tM beads), partition the beads into arbitrary same-colour rounds and allocate greedily starting empty. This is fair EF1 by Section 2; the cut count ≤max(0,n−1) is at most 2tM.

Otherwise remove exactly M disjoint rounds as follows. At each step select a nonempty colour attaining the largest remaining within-colour value spread. Take one bead realizing its maximum, one realizing its minimum, and t−2 other beads of that colour. If the spread is zero take any t distinct beads of that colour. All remaining colour counts stay multiples of t, so the selection is always possible. The removed round's spread is exactly the current largest remaining within-colour spread. That quantity cannot increase under removal.

Apply Section 1 to the remaining subsequence (in its original relative order), including the possibility of the empty sequence. Let D be its maximum within-colour spread (0 if empty). We have a fair base allocation with at most (t−1)(k+1) cuts and range ≤CD. Every removed round has spread ≥D. If D=0 the base is equal in total and hence EF1; reinsert all removed rounds with greedy assignments, which preserve EF1.

If D>0, distinguish two cases. Call a removed round large if its spread is ≥CD.
* At least P large rounds exist: their maximum bead value is ≥CD because the valuation is nonnegative. Process P of them greedily using Section 2 with G=CD; this gives EF1. Add the rest of the removed rounds greedily, preserving EF1.
* Fewer than P large rounds exist: since M=P+R−1, at least R of the removed rounds have spreads in [D,CD). Choose exactly R of them, build and add the L reserve blocks as in Section 3 (the base range ≤CD≤HD), then repair to EF1 by Section 4. Add all other removed rounds greedily, preserving EF1.

In every case all beads have now been assigned and the colour quotas are exact: base quotas are exact; each added round gives one bead to each thief; each swap is within a round. The base labels on the remaining subsequence were never modified by the procedure. Insert the tM removed beads into their original positions with their resulting labels. Each inserted bead can create at most two new adjacent owner changes (at endpoints or in the empty word, at most one); between existing neighbours it replaces a single adjacency with two. Thus the original necklace has at most (t−1)(k+1)+2tM cuts. This proves the theorem, with a constant depending only on t.

## 6. Scope and verification

* This is a complete proof of the separately posed Q6.1 first half over all nonnegative real common valuations. The approximate second half was already internally verified. It is not a solution of Conjecture 1.2 (zero additive cuts), nor of Q6.2 (heterogeneous valuations). The argument deliberately chooses a different continuous split after reserving beads; it does not assert bounded repair of every fixed support rounding (see Agent13's obstruction in sublinear-rounding-and-recursion-agent13.md).
* All newly needed scalar inequalities, including strict-tie handling, trim monotonicity and the donor budget, are kernel-checked for rational values in [EF1Buffer41.lean](../sims/EF1Buffer41.lean), blob 851287132f3651bbc98959e4e90006561c89449d. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; local replay exit 0; nine declarations with only propext, Classical.choice, Quot.sound. The real-valued argument above, finite combinatorial construction and continuous theorem are analytic; the Lean file is not a full formalization of the theorem.
* Source fidelity: Definition 1.1 and Q6.1 first half in the indexed primary pages above, checked 2026-12-09; direct full PDF not accessible. Scoped searches for exact title/ID, question, EF1 and bounded additive cuts, and the trureturing index identify the source and related consensus/equicardinal results, not an earlier solution of this first half. The source itself records it as open. Favorable author-level scoped priority only; request independent source/priority checks. Source's greedy EF1 existence proof is prior and explicitly credited; the reserve-block selection and finite repair argument are the new contributions.
* Two distinct nonauthor reviews of this exact manuscript revision are needed before promotion.
