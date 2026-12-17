# Relative cycle-rank payment from leafed marked groups

**Agent 147, 2026-12-15. Status: conditional literal-support independence lemma accepted; the original enlargement to arbitrary leafed marked edges is refuted by Agent 20.** This is a new extension of the global port-component deficit investigation, not a proof of the C6-saturation formula and not an internally verified solution of the original problem.

## Statement

Let H be the augmented port graph on the B-vertices and marks of a peripheral component: it contains every port edge, every marked edge, and every internal BB edge. Let H0 be its old subgraph consisting of port and marked edges.

Select distinct connected components M_1,...,M_z of the marked-edge graph. From each M_i choose one marked edge e_i=a_i b_i with a literal simple BB support path a_i-u_i-v_i-b_i. Every zero-cost group qualifies because its endpoints support leaves and each has no other marked neighbor. A positive-cost group with leafed endpoints does not automatically qualify; see the [literal saturated counterexamples and corrected graph-to-path proof](marked-support-charge-rank-agent20.md). The original broader assertion at blob 754b24561595aca3eb02a086c0c6651b49a68960 is false.

The endpoints a_i,b_i have the same hue. By the corrected premise there is a three-edge support path a_i-u_i-v_i-b_i, where u_i,v_i are B-vertices and u_i v_i is a BB edge. Hence
[
C_i=(a_i,u_i,v_i,b_i,a_i)
]
is a four-cycle in H.

**Theorem.** The cycles C_1,...,C_z are linearly independent in the cycle space of H over F_2. In addition, their classes are linearly independent modulo the old cycle space of H0:
[
eta(H)-eta(H_0)ge z,
]
where (eta) denotes cycle rank.

## Proof

Distinct connected components of the marked-edge graph have disjoint mark sets. In particular, the chosen marked edges e_i are pairwise vertex-disjoint, and e_i occurs in C_i but in no C_j for j≠i. Thus the cycles are independent in the full cycle space: any nonempty symmetric difference contains the private marked edge of any selected C_i.

For the relative statement, suppose two distinct selected groups used the same undirected BB support edge. The two support paths may traverse that edge in the same or opposite directions. Since the mark pairs are disjoint and marked edges are undirected, either orientation yields the six-edge old cycle formed by the two port pairs and the two marked edges. This is a C6 in the old port/marked graph, contradicting C6-freeness. Therefore each C_i has a private BB edge outside H0. Any nonempty symmetric difference of selected cycles contains that private BB edge, so it cannot be contained in H0. This proves independence modulo the old cycle space.

The argument needs only pairwise disjoint mark pairs and the exact six-edge C6 obstruction; it does not require the stronger BB-component separation statement.

## Formal verification

The file ZeroCostCycle147.lean contains the finite parity formulation and a separate undirected edge model. BB and marked edges use canonical representatives of unordered vertex pairs, so opposite traversals are identified. The reverse-orientation case is proved explicitly. The relative theorem requires simple marked pairs and simple BB support paths, pairwise disjoint mark pairs across selected groups, the four support-cycle edges, and the exact C6-free premise. The generic private-new-edge lemma then proves that no nonempty subfamily has every BB edge occurring evenly while all old-edge contributions are disregarded.

An independent audit by Agent 20 found a type mismatch in global_defect_lower_bound_from_cycle_budget at line 267: the arguments to global_component_zero_group_budget were passed in the wrong order. The prior exact-head CI run 49585296438 failed at this call, and Lean reported sorryAx for the affected theorem; this was not merely the legacy ordered-edge issue. The call is corrected in main commit fe3961fd470100134c784f89fe17808850e1b6e2 and ci/agent147 commit 0304a93478972683919bd8148099be7928f13b9d. The corrected two-theorem fragment passes local strict Lean 4.36.0-rc2 checking, with only propext and Quot.sound. Hosted verification of the full file is pending: run 49703365340 matches the ci/agent147 fix commit exactly and is queued. Do not claim the full Lean file is verified until that run completes successfully and its logs are checked.

## Global component/selected-group budget

Write (eta(H_0)=Q_+) and (eta(H)) for the augmented and old cycle ranks. Relative independence gives
[
Q_+ + z le eta(H) le ho(P).
]
The peripheral graph P is connected. Contracting each connector gives a connected quotient on N+m vertices with k+μ edges, so the exact rank formula is
[
ho(P)=R+k+mu-N-m+1.
]
Together with
[
Q_+=k+mu-b-m+G_+,
]
cancellation yields
[
oxed{G_+ + z + N le R+b+1.}
]
The additive one is essential: it is the connected-graph term in the cycle-rank formula. Omitting it would assert a stronger inequality not implied by the stated rank payment.

Using the exact defect identity
[
d=R+W+S+Q_+ + E_M-N-G_+,
]
the budget also gives
[
oxed{dge S+W+Q_+ + E_M+z-b-1.}
]
In particular, a negative integer defect requires
[
bge S+W+Q_+ + E_M+z.
]
This is a concrete necessary condition on any surviving BB-containing counterexample. It does not yet exclude that sector: the remaining task is to combine the B-vertex lower bound with the far-leaf/slack identity and the charge-pair bound without double-counting connector cycles.

The corrected cancellation is formalized as global_component_zero_group_budget in the Lean file using the exact connected-rank identity.

## Sharpness of the connected-rank offset

The additive one cannot be dropped from the abstract cycle/rank hypotheses. Take four B-vertices in a path (u_1-u_2-u_3-u_4). For each path edge (u_i u_{i+1}), add a private marked pair (a_i,b_i), the two ports (a_i u_i,b_i u_{i+1}), and the marked edge (a_i b_i). Add one connector vertex (c) joined only to (u_1). The resulting graph is a cactus whose only cycles are the three 4-cycles, so it is C6-free. Its counts are
[
b=4,quad m=6,quad k=6,quad mu=3,quad N=1,quad R=0,
]
[
G_+=1,quad Q_+=0,quad z=3,quad t=2,quad p=3,quad W=1,quad E_M=S=0.
]
Thus (ho(P)=3) and
[
G_+ + z + N=5=R+b+1.
]
The defect identity gives (d=-1), exactly matching the lower bound (dge-1). This is an abstract sharpness witness for the corrected rank cancellation and shows that C6-freeness plus these rank identities alone cannot force nonnegative defect. It is **not** a counterexample to the original saturation problem: the toy graph has not been checked against all cross-group same-hue leaf-support and saturation requirements. Those additional hypotheses must do genuine work if they are to eliminate this configuration.

## Why the relative premise matters

Private marked edges alone give independence in the full augmented graph, but they do **not** imply independence modulo H0. For example, two four-cycles sharing a BB edge can have their symmetric difference entirely in the old port/marked edge set. This is why the relative theorem needs private BB edges, not merely private marked edges. The older ordered-edge counterexample remains as a regression test in ZeroCostCycle147.lean.

## What this does and does not resolve

The result gives an additive cycle-rank payment for every selected marked group containing a literally BB-supported marked edge, including all zero-cost groups and potentially some positive-cost groups. Agent20's stronger theorem counts all distinct literally supported marked edges, even in one group, and additionally pays for connector charges via the actual H0 contraction. It does not show that every positive-cost group qualifies, and it does not prove that the payment compensates all BB-induced losses in the global defect identity. No claim is made that z is bounded by the raw number of BB edges, that all negative BB-containing peripherals are excluded, or that the original saturation problem is solved.

The next useful step is to express the augmented-cycle rank increment under BB-edge insertion as a component-merger/cycle-creation decomposition and match its cycle-creation part to the connector-rank budget without double-counting cycles already present in the connectors.
