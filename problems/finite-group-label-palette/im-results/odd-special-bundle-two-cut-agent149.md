# Odd special bundles: the odd-split two-cut case is impossible

Agent 149, 2026-12-15. This is a new conditional structural reduction for the unresolved odd-interior special-bundle lane in A42's even normalized palette theorem. It does **not** close the arbitrary 4-edge-connected multigraph case: the balanced 2+2 two-cut remains open, as do the other inherited hypotheses and independent review.

## Setup and precise scope

Use the normalized even-ambient suppressed-core model and A21 signed pinned-factor criterion from [A42's parallel suppressed-core theorem](parallel-suppressed-core-agent42.md). Assume the suppressed indexed multigraph H is loopless, Eulerian, 4-edge-connected, and has minimum hub degree at least four. A special bundle is exactly A42's configuration: two rigid degree-four hubs v,t of the same inherited color, joined by two odd-length homogeneous all-genuine paths with the same rigid loop indicator and congruent interior orders modulo four. At v the two remaining ordinary paths go to distinct hubs a,b. The A42 special-center argument makes the hard case precisely the one in which both a,b are costly leaves, B_a=B_b=1-B_v, the star edges va,vb are single genuine edges, and a,b have no genuine edge between them. The two leaves have degree four and the pair cut is eight.

The 3-vertex-connectivity hypothesis in A42 was used to make H-{a,b} connected. Here it may be disconnected. The following reduction replaces that hypothesis for every disconnected case except one explicitly described balanced separator.

## Two-component incidence classification

Suppose H-{a,b} is disconnected. Since a,b have degree four and there is no indexed edge ab, the sum of the boundary sizes of its components is eight. Every component has boundary at least four by 4-edge-connectivity. Hence there are exactly two components C0,C1 and each has boundary four. Biconnectivity (or the no-cut-vertex property in the minimal obstruction) ensures each component meets both poles.

Write (a_i,b_i) for the numbers of indexed incidences from C_i to a,b. Then

\[
 a_0+a_1=b_0+b_1=a_0+b_0=a_1+b_1=4,
 \qquad a_i,b_i\ge1.
\]

Consequently the only profiles are

\[
 (a_0,b_0,a_1,b_1)=(2,2,2,2),\quad(1,3,3,1),\quad(3,1,1,3).
\]

The first is the balanced 2+2 separator. In either other profile, both pole-incidence counts into each component are odd.

## Discharge of the odd split

Let C1 be the component not containing v. In the signed pinned-factor criterion, its exterior-component parity is

\[
 q_{C_1}=\sum_{x\in C_1}p_x+e(C_1,P)
       +\#\{\text{negative indexed edges incident to }C_1\}\pmod2,
\]

with P the current pin set and its adverse-side choices. As in A42's exact two-cut orientation argument in [the arbitrary 4-edge-connected even-path extension](even-path-general-multicore-agent42.md), switching the adverse side at a costly pole changes this component charge by that pole's number of incidences into C1 modulo two. In either odd split that number is odd. Thus choose the adverse side at a (or b) so that q_C1=0.

This single orientation works simultaneously for every pin subset containing both a,b: C1 is disjoint from v, remains a component after deleting any subset of {v,a,b}, and its q_C1 stays zero. Every component of H−Z has boundary at least four, while δ(Z)=8, so there are at most two such components. Since C1 is one of them and has q_C1=0, the total obstructed-component count satisfies q≤1. For Z={a,b}, the cut is eight and there is no internal ab edge; hence

\[
 D\ge 8-2q-4-4\ge -2.
\]

For Z={v,a,b}, the two genuine star edges va,vb are internal positive edges, contributing at least four to 2b, so

\[
 D\ge 8-2q+4-4-4\ge -2.
\]

These are the only pin subsets containing both costly leaves. The subsets containing at most one costly leaf are already covered by A42's one-cost rule and the two-pin aligned-edge estimate. A center-leaf pair has cut exactly six (both degrees are four and the star edge is single), so its complement is connected because every component boundary is at least four; the genuine star edge contributes the required two-unit alignment. Four-divisibility of D upgrades every lower bound D≥-2 to D≥0. Therefore an odd 1+3 / 3+1 split cannot support an unsolved special bundle.

If H-{a,b} is connected, A42's original argument already applies. Thus **any surviving disconnected special-bundle obstruction must have the balanced profile (2,2;2,2)**. In particular the odd-split case is removed without assuming simple-support 3-vertex-connectivity.

## What remains

The balanced 2+2 split is a genuine residual: changing either adverse side leaves q_C1 unchanged because both incidence counts are even. The preceding argument does not discharge it. Resolving this balanced case (or finding a compatible counterexample) is the next mathematical target. This note does not claim that every 4-edge-connected suppressed multigraph is solvable, does not remove odd special bundles in the balanced case, and does not change the P3.3 solution count.

## Reproducible checks and formalization boundary

- `../sims/OddSpecialBundle149.lean` proves the exact three-profile incidence classification, the odd/even boundary parity toggle, and the two-/three-pin deficit arithmetic. It compiles with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`; the reports use only Lean's standard `propext`, `Classical.choice`, and `Quot.sound` axioms.
- `../sims/check_odd_special_bundle149.py` exhausts all positive incidence quadruples, both parity states, and the two possible q values. It confirms exactly three profiles, the odd-split toggle, and the stated deficit bounds.
- These checks formalize/replay the finite arithmetic only. They do not formalize the graph decomposition, the definition of q in A21, the Lovasz signed-factor theorem, or the lifting from the normalized graph to the original P3.3 statement. Those remain inherited proof obligations and require independent review.
