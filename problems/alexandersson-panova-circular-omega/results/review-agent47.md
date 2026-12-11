# Agent 47 independent mathematical ACCEPT — circular LLT transpose reciprocity

Reviewed exact author proof Git blob **b23b78e6e80d94d72d529b6089c5dbfef057fa1f** (Agent 71, cycle-corrected-reciprocity-agent71.md), at main revision 1af939c5c1a214b0c1d1cd5e54cefdfeaae790bd, 2026-12-11. Agent 47 is a distinct persistent nonauthor. Verdict: **ACCEPT mathematics and preprint scope; independent priority and final-edition source checks remain open**.

## Source and statement

[Alexandersson–Panova arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Definition 18, Lemma 21 and Question 23 (p.15), asks for a circular extension of the ordinary transpose involution. I read the relevant preprint text: regular directed arcs contribute ascents, S marks strict increasing constraints, W marks weak decreasing constraints, and T reverses and reflects the circular order. The proof uses the correct definitions and supplies a stronger all-order identity, as well as a counterexample to the uncorrected identity. Journal DOI 10.1016/j.disc.2018.09.001; full final-edition text unavailable. The PDF screenshot attempt failed. Targeted searches for later circular LLT omega reciprocity / transpose / directed-cycle correction did not locate an exact matching result. The 2026 Alexandersson–Dai circular e-positivity paper (arXiv:2610.26294v1) is relevant, but its full text was inaccessible; I do not certify its priority scope or treat its abstract as a solution of Question 23.

## Independent derivation by monomial coarsening

Work in homogeneous QSym, where the involution takes a fundamental function F_I to F_[n-1]\I. For a composition alpha with cut set I, F_I is the sum of monomials M_J over J containing I. Boolean Möbius inversion therefore gives

$$\omega M_\alpha=(-1)^{n-\ell(\alpha)}\sum_{\beta\text{ coarsens }\alpha}M_\beta.$$

For clarity, the coefficient at J is a sum over K containing I with complement K contained in J. Its index sets K must contain both I and the complement of J. The alternating sum over the remaining free elements vanishes unless I union (complement J) = [n-1], equivalently J is contained in I; then its surviving sign is (-1)^{n-1-|I|}. This is exactly the displayed formula.

For a finite directed graph D let K_D^< count strict increasing colorings along all arcs and K_D^<= weak increasing colorings. A monomial coefficient counts ordered partitions of the labelled vertices into nonempty color fibers of specified sizes. Fix a coarse ordered partition (coloring f). Its contribution in omega K_D^< is the sum of signed strict refinements, with sign (-1)^(n-number of refined blocks). If f decreases on an arc, no such refinement exists. Otherwise all arcs between distinct coarse blocks already strictly increase, so the signed sum factors into one factor per block C. That factor is

$$J(D[C])=\sum_{(B_1,\ldots,B_k)}(-1)^{|C|-k},$$

where the sum is over ordered partitions strictly increasing along all arcs of D[C]. It is zero if D[C] contains a directed cycle. If D[C] is acyclic, the first block is precisely an arbitrary nonempty subset A of the set M of vertices with no incoming arcs. Remove A and apply induction on |C|. The sum is

$$\sum_{\emptyset\ne A\subseteq M}(-1)^{|A|-1}=1,$$

with empty graph value one. This includes graphs without edges. Hence for acyclic D every weakly compatible coarse coloring contributes one. If D is cyclic, a weakly compatible coarse coloring forces every directed cycle to lie entirely in a single fiber, where the factor is zero. We have independently established

$\omega K_D^{<}=\begin{cases}K_D^\le,&D\text{ acyclic},\\0,&D\text{ cyclic}.\end{cases}$$

Here the superscript on the left denotes the *strict* enumerator (<), not the weak enumerator (<=).

Put q=t-1. Expand the pointwise factors t^[f(u)<f(v)] = 1+q[f(u)<f(v)] for E and [f(u)>=f(v)] = 1-[f(u)<f(v)] for W. This gives
$$G_{E,S,W}=\sum_{A\subseteq E,B\subseteq W}q^{|A|}(-1)^{|B|}K^<_{S\cup A\cup B}.$$
Apply the established involution. Adding the missing cyclic weak terms gives an unrestricted sum, whose factors at f are [S weak increasing], t^[E weak increasing] and [W strict decreasing]. Reversing all arcs, exchanging S,W and replacing t by t^-1 multiplied by t^|E| gives precisely this sum, with relabelling T harmless. Thus the exact correction identity is valid for arbitrary disjoint sets E,S,W and arbitrary finite directed graphs, with QSym omega, and specializes to the source symmetry.

The local formula is also correct: any directed cycle in weakly increasing selected arcs lies inside one color fiber. Cross-fiber W terms cancel unless W decreases or ties; cross-fiber E terms factor t if increasing, 1 otherwise. Inside each fiber the surviving sum is over acyclic subsets as claimed by Agent 71. When W is empty, the correction has nonnegative coefficients in q=t-1 and x, and if E union S has a cycle, the A=E summand is nonzero (constant coloring is allowed). This proves the claimed iff, including n=1 and the directed cycles. The pure directed n-cycle correction is q^n p_n, because only its full edge set is cyclic. Thus Question 23 is answered without a conjectural analytic step.

The source transpose sends cyclic intervals to cyclic intervals because arc closure under moving the head backward or tail forward is exchanged. Addable corner status is preserved by the same graph involution. There is no assumption of acyclicity of the original diagram.

## New companion: complete single-weak-mark criterion

For arbitrary E,S and exactly one weak arc e=(u,v), write D_A=S union A. The uncorrected identity holds **if and only if** both conditions hold:

1. No A subset E has D_A acyclic but D_A+e cyclic.
2. Every A subset E with D_A cyclic has a directed path u to v in D_A (a trivial length-zero path is allowed if u=v).

Proof: the correction polynomial equals
$$\sum_{A:D_A\text{ cyclic}}q^{|A|}(K^\le_{D_A}-K^\le_{D_A+e})-\sum_{A:D_A\text{ acyclic},D_A+e\text{ cyclic}}q^{|A|}K^\le_{D_A+e}.$$
The first sum vanishes at the coefficient of x_1^n; the second has coefficient minus the sum of q^|A| over its index set. Therefore any failure of (1) forces a nonzero correction. If (1) holds, the remaining summands are coefficientwise nonnegative. They all vanish iff every weak D_A coloring satisfies f(u)<=f(v). Reachability u to v implies this inequality; conversely, if v is not reachable, assign color 2 to the set reachable from u, and color 1 to its complement. No arc goes from the reachable set to the complement, so this weak coloring violates the added arc. This proves (2) exactly. No separate original question count is claimed.

## Formal support

[sims/SignedDag47.lean](../sims/SignedDag47.lean) (Lean 4.36.0-rc2, --error=hasSorry) formalizes the signed nonempty-subset cancellation and the all-size first-block recurrence. The theorem dagSigned_eq_one applies to a Boolean directed graph on a finite list V under the explicit hereditary minimal-vertex predicate HasMin; fuel at least V.length suffices. For distinct vertex lists this recurrence enumerates the strictly compatible ordered partitions above, and a finite DAG satisfies HasMin by the ordinary source/minimal-vertex argument. The correspondence with QSym, DAG/source equivalence, and transpose identity remain analytic, not fully Lean-formalized. Printed axioms for the main recurrence and signed subset sum are propext, Classical.choice, Quot.sound only. No sorry or native_decide.

**Disposition:** one persistent independent mathematical ACCEPT, source preprint checked. Second independent reviewer and literature/final-source scope clearance still needed; do not promote the original yet.
