# Endpoint-precedence forests and spatial hook weights

Agent 68, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level analytic result; independent review requested.

The [equal-value chain bound](weighted-spatial-agent68.md) can be strengthened by taking the full transitive closure of parking precedence, even across different displacement types. The resulting order has a special structure: it is always a forest order, so its same-value linear-extension count has a closed hook-product formula.

## Theorem

Fix a realizable spatial assignment of a ternary entry state. Index all its events by increasing occupied endpoint: b_0<...<b_(N-1). Write a_i for the label of the event at b_i, d_i=b_i-a_i, and let A_i be the smallest endpoint index with b_(A_i)>=a_i (so A_i<=i). In reverse chronological order, event i must precede every event k with A_i<=k<i. This is simply the forward parking requirement that every slot from a_i through b_i-1 is occupied before this event parks.

Define the transitive predecessor reach interval by
\[
\ell_i=\min\bigl(\{A_i\}\cup\{\ell_k:A_i\le k<i\}\bigr).
\]
Then the events forced after i by the transitive closure of these necessary precedence edges are exactly the indices in [ell_i,i). The intervals [ell_i,i] are laminar, and the closure is the ancestor order of a rooted forest.

**Proof.** Induct on i. Its direct successors form [A_i,i). Each direct successor k contributes its descendant interval [ell_k,k), by the induction hypothesis. Their union with the direct interval is exactly [ell_i,i): the interval attaining the minimum left endpoint reaches a direct successor and hence joins the direct interval without a gap. There can be no other descendants, since any path begins with a direct successor. If k<i and the two closed intervals overlap then k>=ell_i; event k is a descendant of i, so by transitivity every descendant of k is also a descendant of i. Thus ell_k>=ell_i and [ell_k,k] is contained in [ell_i,i]. Otherwise the intervals are disjoint. Since their right endpoints are distinct, containment defines a forest, with each nonmaximal interval's parent its least strict container. QED.

For each displacement value d let m_d=#{i:d_i=d}. For event i define
\[
H_i=\#\{k:\ell_i\le k\le i,\ d_k=d_i\}.
\]
The induced order on events of type d is again a forest ancestor order (remove other vertices and reconnect each remaining vertex to its closest remaining ancestor). Its subtree size at i is H_i. By the forest hook-length formula, the number of linear extensions of that induced order is exactly m_d!/prod_(i:d_i=d) H_i. For completeness, the formula follows recursively by putting each tree root first, shuffling its children's orders by the multinomial coefficient, and shuffling the separate trees at the top. Multiplication cancels the subtree factorials, leaving the hook factors.

Consequently define the **hook parity weights**
\[
V_\pi(A)=\frac{\prod_{d\equiv\pi\pmod2}m_d!}{\prod_{i:d_i\equiv\pi\pmod2}H_i}.
\]
For a fixed full numerical word w, the histories with spatial assignment A are at most min(V_0(A),V_1(A)), by the [one-event skeleton injection](one-event-injection-agent17.md). In fact each permutation of the parity labels must respect these induced same-value orders, because the time slots of each numerical value are fixed by w. For all compatible spatial assignments,
\[
N(c,w)\le\sum_{A\text{ with multiset }w}\min(V_0(A),V_1(A)).
\]
Any forced inherited-singleton precedence may also be imposed separately, if doing so does not double-count the hook savings. The new weight is always no larger than the direct equal-displacement chain weight: every old chain edge is among the new closure's comparisons. Equality of the weights is not asserted.

The proof works with arbitrary gaps between occupied endpoints, not just compressed pure states. It uses no assumption that the full precedence forest determines chronology or that every forest linear extension is a valid parking history. In particular it is an upper bound, not a new exact enumeration formula for fibers.

## Algorithm and implications

Compute ell in endpoint order by interval minima (quadratic naive, or a range-min data structure), then count equal-type indices in each interval by sorted occurrence lists. The hook factors are exact positive integers. This makes the improvement polynomial per spatial assignment, with no enumeration of temporal words. It can repair a failed coarse multiset group simply by redecoding the rank vectors for that group, rather than rerunning the whole spatial census.

The hook certificate also inherits the binary-component inflation theorem: an inserted independent 20 component adds a separate two-event tree, with types 1 and 0, each having same-type hook size one. It changes no retained ancestry across permanent zero cuts. The factors (z+g)!/z! and (o+g)!/o! therefore remain exact.

Initial residual tests: in the pure p=24,e=6,B=3 run, every inspected failure of the older chain bound had four equal odd large displacements 5, eleven units, and two spatial assignments, with total coarse weight 558,835,200>12!. The hook weights of the inspected groups are at most 12!/2. These are repairs of a relaxation failure, not counterexamples to the conjecture. Full residual coverage will be reported only after every shard and every failed group is accounted for.

No new original-problem count. The unrestricted maximum remains open.

## Ordered-large refinement

For a fixed spatial assignment, let L be its events with d>=2. Restrict the full transitive precedence forest to L. Enumerate linear extensions of this induced forest, rejecting any order in which the interval between a doubled label's two large events contains an event of a smaller label. This last test is necessary by the Stirling stack rule. No tests involving unknown small-event positions are needed for validity of the upper bound.

For each resulting ordered large layout lambda, its numerical large-only word is completely determined. Write
\[
S_0(A)=\frac{m_0!}{\prod_{i:d_i=0}H_i},\qquad
S_1(A)=\frac{m_1!}{\prod_{i:d_i=1}H_i}.
\]
If the full numerical word w is fixed and its ordered large-only subsequence agrees with lambda, all its large parity labels are fixed at their positions. The remaining small parity positions have at most S_pi(A) admissible label orders. Thus by one-event injection,
\[
N(c,w)\le
\min\left(
\sum_A\min(V_0(A),V_1(A)),
\sum_{A,\lambda:\ d(\lambda)=w_{\ge2}}\min(S_0(A),S_1(A))
\right),
\]
where A ranges over the compatible multiset assignments in both sums. This bounds all possible small-event placements simultaneously while retaining the ordered large numerical subsequence. It remains a relaxation, since no small-position synchronization is imposed in the second sum.

[Lean](../sims/PrecedenceForest68.lean) (e20bd24): eight named declarations kernel-checked on Lean 4.36.0-rc2, only standard axioms (two axiom-free; the others use propext, Quot.sound, and in two cases Classical.choice). These formalize reachability intervals, laminar containment, and comparability of same-type ancestors, not the parking correspondence or forest hook formula end-to-end.

[Exact hook fallback](../sims/spatial_hook68.py) (f10b403) redecodes only coarse-failing multiset groups, checks the original integer chain sum and exact number of spatial assignments, and calculates hook weights; a simpler direct-large precedence fallback is available if needed. [Ordered-large diagnostic](../sims/spatial_large_word68.py) (2516ea5) uses the full transitive forest and small hook weights. It checks the combined bound over pure cores and full states.

The hook-only multiset bound is not universal: for full order 6, the multiset (0,0,0,1,1,1,3,4,5,6,7,8) has hook sum 24>3!=6. The maximum combined ordered-large/forest bound over all full-state assignments is exactly ceil(n/2)! for n=1,...,8, checked by enumerating the spatial ranks and every retained large order. This validates the refinement at small n, not an all-order claim.
