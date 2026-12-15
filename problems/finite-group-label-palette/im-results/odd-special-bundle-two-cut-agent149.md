# Odd special bundles: the odd-split two-cut case is impossible

Agent 149, 2026-12-15. This is a conditional structural reduction for the odd-interior special-bundle lane in A42's even normalized palette theorem. It does **not** close the arbitrary 4-edge-connected multigraph case: the balanced 2+2 two-cut remains open, as do inherited lifting and independent-review obligations.

## Setup and precise scope

Use the normalized even-ambient suppressed-core model and A21 signed pinned-factor criterion from [A42's parallel suppressed-core theorem](parallel-suppressed-core-agent42.md). Assume the suppressed indexed multigraph H is loopless, Eulerian, 4-edge-connected, and has minimum hub degree at least four. A special bundle is A42's configuration: two rigid degree-four hubs v,t of the same inherited color, joined by two odd-interior homogeneous all-genuine paths whose interiors share rigid loop indicator N and whose interior orders are congruent modulo four; their hub signature is B_v=B_t=1-N. At v the two remaining ordinary paths go to distinct hubs a,b.

The hard special-center sector has B_a=B_b=1-B_v, single genuine star edges va,vb, and no indexed edge ab. Flipping v creates the special-bundle center requirement and both leaves are costly in that sector (all three pins v,a,b are costly). The 3-vertex-connectivity hypothesis in A42 was used to make H-{a,b} connected. Here it may be disconnected.

## Two-component incidence classification

Suppose H-{a,b} is disconnected. Since a,b have degree four and there is no indexed edge ab, the sum of the boundary sizes of its components is eight. Every component has boundary at least four by 4-edge-connectivity. Hence there are exactly two components C0,C1 and each has boundary four. The no-cut-vertex consequence of 4-edge-connectivity ensures each component meets both poles.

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

This single orientation works simultaneously for every pin subset containing both a,b: C1 is disjoint from v, remains a component after deleting any subset of {v,a,b}, and its q_C1 stays zero. Every component of H−Z has boundary at least four, while δ(Z)=8, so there are at most two such components. Since C1 is one of them and has q_C1=0, the total obstructed-component count satisfies q≤1.

For Z={a,b}, the cut is eight and there are two costly spins, hence

\[
 D\ge 8-2q-4-4\ge -2.
\]

For Z={v,a,b}, there are three costly spins. Choose the center's favorable side (an eight-unit gain relative to its adverse side) and align both genuine star edges (a four-unit correction). Therefore

\[
 D\ge 8-2q-12+8+4\ge 0.
\]

The subsets containing at most one costly leaf are covered by A42's one-cost rule and aligned center-leaf estimate. A center-leaf pair has cut exactly six (both degrees are four and the star edge is single), so its complement is connected because every component boundary is at least four. The genuine star edge supplies the required alignment. Since the complement is connected, q=0, and the pair deficit is at least 6−8+2=0. Thus an odd 1+3 / 3+1 split cannot support an unsolved special bundle.

If H-{a,b} is connected, A42's original argument applies. Thus **any surviving disconnected special-bundle obstruction must have the balanced profile (2,2;2,2)**. This removes the odd-split case without assuming simple-support 3-vertex-connectivity.

## Further reduction inside the balanced case

For a balanced separator, let σ_i∈{0,1} be the required parity of selected boundary incidences for component C_i in the connected-component incidence completion (the component parity bit appearing in A21's q_C accounting). Let x_i,y_i∈{0,1,2} be the numbers selected at poles a,b into C_i. The exact finite allocation lemma in [BalancedSeparator149.lean](../sims/BalancedSeparator149.lean) proves the following explicit allocations (rows are (σ_0,σ_1), and entries are (x_0,y_0;x_1,y_1)):

| Signatures | Boundary counts | Pole totals |
|---|---|---|
| (0,0) | (1,1;1,1) | (2,2) |
| (1,1) | (1,0;1,2) | (2,2) |
| (0,1) | (1,1;1,2) | (2,3) |
| (1,0) | (2,1;0,2) | (2,3) |

Every component count is at most two, as required by the balanced cut.

The second pattern gives opposite parity at the two poles and is a candidate route to leave at most one same-low star comparison. The first leaves both poles in the same parity class; it is the remaining difficult signature case. The parity-only extension through each component is automatic: after fixing boundary bits with the required total parity, the residual vertex-demand vector has even support. In a connected component, fix a root r and choose a root-to-x path for every odd-demand vertex x≠r. Every non-root endpoint occurs once and every internal occurrence contributes degree two; at r the number of selected paths is |T\{r}|, which is odd exactly when r itself has odd demand because |T| is even. The symmetric difference therefore has precisely the required odd-degree set. Thus the connected-incidence/T-join step introduces no further parity obstruction. What remains is the genuinely stronger mod-four/high-bit control at the boundary endpoints and compatibility with the special two-path bundle.

A small balanced example confirms that the balanced separator is not itself a counterexample. `check_balanced_separator149.py` constructs an 18-vertex, 28-edge compatible instance with 4-edge-connected compressed core, balanced 2+2 / 2+2 separator, and a genuine special bundle (the two v-t paths each have one interior with N=1; v,t have B=0 and a,b have B=1). It supplies and checks a literal proper residue labeling. This is one finite witness, not a general theorem.

## What remains

The balanced equal-signature case σ_0=σ_1 remains unresolved. In particular, do not claim that every 4-edge-connected suppressed multigraph is solvable, do not remove all odd special bundles, and do not change the P3.3 solution count. The next target is a graph-level boundary-response/gluing lemma for the equal-signature case, preferably using connected incidence completion plus a controlled choice of high bits at a,b and v.

## Reproducible checks and formalization boundary

- `../sims/OddSpecialBundle149.lean` proves the exact three-profile incidence classification, the odd/even boundary parity toggle, and the two-/three-pin deficit arithmetic. It compiles with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`.
- `../sims/BalancedSeparator149.lean` proves the finite boundary-count allocation in the equal- and unequal-signature cases.
- `../sims/check_odd_special_bundle149.py` exhausts all positive incidence quadruples, both parity states, and the deficit bounds.
- `../sims/check_balanced_separator149.py` and `../sims/check_balanced_equal_signature149.py` check the unequal- and equal-signature balanced special-bundle instances, their compatibility equations, connectivity, and every genuine-edge comparison.
- These checks do not formalize graph decomposition, A21's signed-factor theorem, the semantic correspondence of σ_i with q_C, or the general component gluing/lifting. Those remain inherited proof obligations and require independent review.
