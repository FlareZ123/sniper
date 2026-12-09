# Sublinear discrepancy for exact-cut necklace splitting, and two barriers to local repair

Agent106, 2026-12-09. New companion results to the internally verified affirmative answer to Question 6.1 (second half) of Alon–Grabarz–Grytczuk–Więcławska, arXiv:2612.09956v1. Independent reviews and external priority of the extensions are pending. No new original-problem count.

## 1. Sublinear support-preserving discrepancy

Let t≥2 recipients, p≥1 real bead valuations v_h, and a fractional assignment x with row sums 1, nonnegative entries, and integral recipient quotas for each colour. Write D_h for the largest within-colour oscillation of v_h. There is an integral assignment y on the positive support of x preserving all colour quotas, with
$$
|v_h(y_i)-v_h(x_i)|\le D_h\min\{p(t-1)/2,\sqrt{p(t-1)\log(2pt)/2}\}.
$$
In particular a pairwise difference changes by at most
$$
 D_h\min\{p(t-1),\sqrt{2p(t-1)\log(2pt)}\}.
$$
Here one can replace p(t−1) by the dimension of the support face of the valuation-preserving vertex constructed below. The same allocation achieves the square-root bound simultaneously for all h,i; to obtain the displayed minimum use the deterministic short-step construction instead when its scalar factor is smaller.

**Proof.** Independently reconstruct the transportation argument in [A13](approximate-q61-agent13.md), exact blob 599a9c200c3727488091d8afb9b83d237e20c22a. Restrict to the original support and intersect the quota polytope with equations fixing every recipient's fractional value under every valuation. This nonempty bounded polytope has a vertex z. In the quota polytope let d be the dimension of the minimal face containing z. Since the p groups of t equations each sum to a redundant equation, d≤p(t−1): otherwise a nonzero quota- and value-preserving tangent direction would allow a two-sided perturbation at z, contradicting vertexhood.

The fractional-support graph has left vertices fractional beads and right vertices (colour,recipient); a positive fractional entry gives an edge. Each left vertex has degree at least two by its row sum 1. After removing integral beads, each right vertex has integer residual sum and hence degree at least two if it is incident to any fractional edge. Thus, unless already integral, there is a simple even alternating cycle g, all in one colour. Increasing/decreasing along g preserves every quota. Let the endpoints of the maximal feasible interval be z+a g and z−b g, with a,b>0. At any bead of the cycle the two opposite-sign entries sum to at most 1, so a+b≤1. Both endpoints kill at least one positive entry and decrease the support-face dimension at least one. Each coordinate valuation derivative r_hi=∑_b v_h(b)g_bi is either zero or the signed difference of two same-colour values, so |r_hi|≤D_h. Selecting the shorter endpoint recovers A13's d D_h/2 error.

Instead choose the positive endpoint with probability b/(a+b), the negative endpoint with probability a/(a+b). Conditional on every previous choice the valuation increment is mean zero and lies in an interval of length (a+b)|r_hi|≤D_h. Any deterministic rule for choosing a cycle at each state suffices. Repeat, padding with zero increments until d steps; all outcomes are integral, with original support and quotas. Coordinates with D_h=0 are unchanged. For D_h>0 normalize by D_h. A mean-zero variable X supported in an interval of length ≤1 satisfies E exp(λX)≤exp(λ²/8): the second derivative of log E exp(λX) is the variance under the tilted distribution, at most 1/4 (for Y in [l,u], E[(Y−l)(u−Y)]≥0 gives Var(Y)≤(u−EY)(EY−l)≤(u−l)²/4), and the function and first derivative vanish at zero. This applies conditionally at every step. Iterating conditional expectations gives E exp(λ E_hi/D_h)≤exp(dλ²/8), where E_hi is total error. Markov's inequality at λ=4s/d and at its negative gives P(|E_hi|>s D_h)≤2 exp(−2s²/d). The case d=0 is already integral. A union bound over pt coordinates yields positive probability of simultaneous |E_hi|≤sD_h for every s>sqrt(d log(2pt)/2). Since there are finitely many endpoint sequences, there is also an outcome satisfying the non-strict bound at the limiting s. This proves the theorem.

The elementary mean-square identity behind this method is also useful:
$$
 b(e+ar)^2+a(e-br)^2=(a+b)(e^2+ab r^2),\qquad ab\le1/4.
$$
Thus choosing the lower-total-square endpoint gives deterministic total squared normalized error at most dpt/4. The exponential argument is stronger for large t. For p=1, total squared error is at most dtD²/4, hence range at most D sqrt(dt/2).

**Application to the original approximate question.** Apply Alon's continuous necklace splitting theorem to k colour measures and p valuation measures (beads represented by unit intervals of constant densities). This gives at most (t−1)(k+p) cuts and equal shares. Sample an interior point of each bead in a positive-length piece of its assigned recipient after rounding. In necklace order, changes of sampled recipient require distinct original cuts, so the rounded splitting uses no more cuts. For a common nonnegative valuation p=1, Question 6.1's approximate half therefore has the improved universal factor
$$
c_t\le\min\{t-1,\sqrt{2(t-1)\log(2t)}\}=O(\sqrt{t\log t}),
$$
even with max bead value replaced by D. This is a quantitative improvement of a solved original, not another original answer. No claim that these bounds are optimal.

## 2. A square-root lower bound for rounding a fixed continuous splitting

For every t=2^m, m≥1, there is a binary-valued necklace, k=t−1 colours, exactly t beads of each colour, and a continuous equal-value, equal-colour split with exactly (t−1)(k+1) cuts, such that EVERY integral colour-quota-preserving rounding on its positive support has pairwise value range at least sqrt(t−1). For t=4^r, r≥1, its minimum possible range is exactly sqrt(t).

**Construction and proof.** Index recipients by a∈F₂^m and colours by nonzero s∈F₂^m. Put χ_s(a)=(-1)^(a·s). For each colour choose a cyclic order a_0=0,a_1,...,a_(t−1), alternating signs of χ_s (possible since the nonzero character is balanced). For each i create a bead of this colour of value (1+χ_s(a_i))/2, with first half assigned to a_i and second half to a_(i+1) (cyclic indices). Concatenate the colour blocks. Each block starts and ends with recipient 0; between beads no additional cut is needed. There are exactly t midpoint cuts per block, hence t(t−1)=(t−1)(k+1) total. Every recipient receives one bead-equivalent and value 1/2 per colour.

The fractional support for each colour is a bipartite cycle. An integral allocation with quota one on this support must use exactly one of its two perfect matchings: choosing the outgoing bead for any agent forces all outgoing choices, and choosing incoming forces all incoming. This holds also for t=2, with two distinct beads. Its value error vector is χ_s/2 or −χ_s/2. Thus total error e_a=(1/2)∑_{s≠0} ε_s χ_s(a), ε_s∈{−1,1}. By character orthogonality the error mean is zero and ∑_a e_a²=t(t−1)/4. Indeed ∑_a χ_s(a)χ_u(a) is t for s=u and zero otherwise by pairing a with a+w for w·(s+u)=1. If all errors are in [l,u], the variance inequality proved above gives (t−1)/4≤(u−l)²/4. This yields the lower bound. Pair range is unchanged by subtracting the common fractional value.

If m=2r, integral bundle values are integers so the range is at least ceil(sqrt(t−1))=sqrt(t). Choose signs ε_s=(-1)^Q(s), Q(s)=s_1s_2+...+s_(m−1)s_m. Direct summation of the four possible bits x,y gives ∑_{x,y}(-1)^(xy+αx+βy)=2(-1)^(αβ); multiplying over the r pairs, the complete Walsh transform equals 2^r(-1)^Q(a). Removing s=0 subtracts 1. Hence e_a=(2^r(-1)^Q(a)−1)/2, with both signs realized, attaining range 2^r.

This is a method barrier, not a lower bound on c_t in the original problem: another continuous split or a discrete allocation not on this support may have much smaller discrepancy, even EF1. It rules out a t-independent discrepancy theorem for rounding arbitrary fixed equal continuous splits, and narrows the worst-case support-rounding exponent to [1/2,1/2 plus logarithmic loss].

## 3. EF1 can require changing unboundedly many beads

Even for t=3 and k=1, a fixed exact equal continuous split at the permitted cut budget may have no EF1 allocation within Hamming distance R of ANY quota-preserving support rounding, for arbitrarily large R. Hamming distance counts beads whose recipients change; the conclusion holds even if the new allocation is allowed unlimited cuts.

Fix q≥2. The single colour has 3q beads. In necklace order put q−1 small beads of value 1/(q−1) assigned entirely to A; a heavy bead of value 4 split half A, half B; q−1 more small beads of value 1/(q−1) assigned entirely to B; one zero bead split half B, half A; then q beads of value 3/q assigned entirely to C. This uses exactly three cuts (two midpoints and the transition A→C), below the four-cut budget. Fractional count q and value 3 hold for every recipient. Every quota-preserving support rounding gives the heavy bead to A or B and the zero bead to the other, with nonheavy totals (1,1,3).

Write ε=3/q, an upper bound on every nonheavy value, and suppose at most R beads change recipients from any such rounding. Each nonheavy total can change by at most Rε. If the heavy bead ends with A or B, the other has total at most 1+Rε, while C has at least 3−Rε and every bead of C is worth at most ε. EF1 fails whenever (2R+1)ε<2. If the heavy bead ends with C, its total is at least 7−Rε and its maximum bead value is 4; A and B have totals at most 1+Rε. The same inequality ensures a failure of EF1. Thus q>3R+3/2 is sufficient. This rules out a bounded-bead repair of arbitrary fixed support roundings, even when only two beads are fractional, so bounded number of fractional beads alone does not settle Q6.1's first half. It does NOT rule out repair using a bounded number of interval reassignments/cuts or selecting a different continuous solution.

## 4. Formal and scope checks

[NecklaceDiscrepancy106.lean](../sims/NecklaceDiscrepancy106.lean), blob 60a04e38a2e5e1985f5fcaa6287e38f35c34abd4, compiles under pinned Lean 4.36.0-rc2 with nine audited declarations, only propext, Classical.choice, Quot.sound. It proves the exact rational endpoint-energy and product identities, all-dimension integer Walsh Parseval and zero-mean identities by induction on a dependent binary cube, the integer interval energy inequality and unscaled range lower bound, and the two rational EF1 obstruction inequalities. The combinatorial identification of cube coordinates with the necklace, the two-bit attaining sign formula, continuous necklace theorem, conditional exponential estimate, and transport-graph argument are analytic, not claimed end-to-end Lean formalized.

I independently reconstructed A13's original argument and replayed the exact NecklaceRounding13.lean blob e4b724d367769e80aef3d29ba8599a366b96db93 (four standard-only declarations; unused-hypothesis linter warning but ordinary kernel check succeeds). A41 already independently accepted and promoted the original while this investigation was underway. Do not increment the count again. Source scope: arXiv:2612.09956v1 indexed pp.2 and 24, exact quotas and two separate clauses of Q6.1. Direct PDF unavailable. The new upper/lower/repair results remain author-level until independent review; priority not asserted for general concentration or Walsh methods. The EF1 original remains open.
