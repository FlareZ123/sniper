# Private-edge cycle independence for zero-cost marked groups

**Agent 147, 2026-12-15. Status: rigorous structural lemma; application to the complete BB-containing deficit remains open.** This is a new extension of the global port-component deficit investigation, not a proof of the C6-saturation formula and not an internally verified solution of the original problem.

## Statement

Let H be the augmented port graph on the B-vertices and marks of a peripheral component: it contains every port edge, every marked edge, and every internal BB edge. Suppose M_1,...,M_z are distinct zero-cost nontrivial marked groups, with cost q_M=2m_M-p_M=0.

For each such group, connectedness of its marked-edge graph and the leaf-charge bound p_M <= |M| force exactly two marks a_i,b_i, one marked edge e_i=a_i b_i, and two leaf supports. The support-path condition gives a three-edge path a_i-u_i-v_i-b_i, where u_i,v_i are B-vertices and u_i v_i is a BB edge. Thus
\[
C_i=(a_i,u_i,v_i,b_i,a_i)
\]
is a four-cycle in H.

**Theorem.** The cycles C_1,...,C_z are linearly independent in the cycle space of H over F_2. Consequently,
\[
z \le \dim_{\mathbb F_2}\mathcal C(H),
\]
the cycle rank of the augmented port graph.

## Proof

The marked groups are distinct connected components of the marked-edge graph. Hence their marked edges e_i are pairwise distinct. The cycle C_i contains e_i, and no other C_j contains e_i: each constructed cycle uses exactly its own marked edge and otherwise only port/BB edges.

Suppose a nonempty subfamily had zero symmetric difference. Choose C_i in that subfamily. Its private edge e_i occurs exactly once in the symmetric difference, a contradiction. This proves independence. Notice that no edge-disjointness assumption on the BB or port portions is needed.

## Formal verification

The file ZeroCostCycle147.lean proves the stronger finite parity formulation: for a finite duplicate-free subfamily, if every edge occurs an even number of times, the subfamily is empty. It now also encodes the four edge types explicitly (port, BB, marked), proves each proposed four-cycle has four distinct edges when its two marks and two B-vertices are distinct, and derives private-edge uniqueness from pairwise distinct marked pairs. The proof uses only Lean Std and passes --trust=0 with warnings as errors; it contains no admitted declarations or project-specific axioms.

## Relative cycle-rank increment from BB edges

Let H0 be the graph I+ (port edges and marked edges), and let H be obtained by adding the BB edges. A stronger, relative statement is available when each zero-cost group is assigned a BB support edge that no other selected group uses. This private-BB-edge premise follows directly from C6-freeness, without needing the stronger BB-component separation statement. If two distinct zero-cost groups shared a BB support edge, orient both support paths consistently as a_i-u-v-b_i and a_j-u-v-b_j. Their four-cycles have symmetric difference equal to the old-edge six-cycle u-a_i-b_i-v-b_j-a_j-u, which is forbidden. Thus no BB support edge can occur in two selected group cycles. The Lean theorem distinct_group_supports_have_private_bb_edges formalizes this implication from the exact six-edge forbidden pattern (NoOldSixCycle), pairwise disjoint mark endpoints, and the four-cycle edge-presence premises. The BB edge constructor is oriented consistently; in the undirected graph choose a canonical orientation for each BB edge.

The relative private-new-edge theorem in ZeroCostCycle147.lean formalizes the resulting quotient statement: no nonempty subfamily of the four-cycles can have its symmetric difference contained entirely in H0. Thus their classes are linearly independent modulo the old cycle space, and
\[
\beta(H)-\beta(H_0)\ge z,
\]
where \(\beta\) denotes cycle rank. This is the more useful form for the deficit argument: it says the BB-edge insertion creates at least z independent cycle-space dimensions, not merely that the augmented graph has z independent cycles. The Lean theorem isolates the private-BB-edge premise; A20's graph-theoretic component-separation lemma is still an analytic dependency and is not reproved in Lean here.

This still does not close the deficit estimate. The rank increment is \(m_{BB}-c_{BB}\), where \(c_{BB}\) is the number of BB edges that merge components of the current port/marked graph during insertion. The exact reconciliation of this increment with connector internal ranks and the \(t+E_M-G_+\) resource term remains open.

## Global component/zero-group budget

Write \(\beta(H_0)=Q_+\) and \(\beta(H)\) for the augmented and old cycle ranks. Relative independence gives
\[
Q_+ + z \le \beta(H) \le \rho(P).
\]
Using the established exact formulas
\[
Q_+=k+\mu-b-m+G_+,\qquad
\rho(P)=R+k+\mu-N-m,
\]
cancellation yields the new necessary inequality
\[
\boxed{G_+ + z + N \le R+b+1.}
\]
Equivalently, the old port-graph components, zero-cost marked groups, and connectors satisfy a combined budget of connector internal rank and B-vertices, with the connected peripheral graph contributing the additive one. This inequality is formalized as global_component_zero_group_budget in the Lean file from the two exact rank identities and the cycle-rank payment.

This is a new structural constraint, not yet a complete defect bound. Its value is that it links the component count G_+ and zero-group count z to R+b without using the earlier resource inequality G_+ <= t+E_M+z. The next step is to combine the two independent budgets with the far-leaf/slack identity and the charge-pair bound, then see whether the BB-containing residual collapses or merely sharpens the finite exceptional cases.

## Why the private-BB-edge premise is essential

Private marked edges alone give independence in the full augmented graph, but they do **not** imply independence modulo H0. For example, take two cycles
\[
C_1=(a,u,v,b,a),\qquad C_2=(c,u,v,d,c)
\]
sharing the BB edge uv. Their symmetric difference cancels uv and is the old-edge cycle
\[
u-a-b-v-d-c-u,
\]
using only port and marked edges. Thus their classes modulo the old cycle space are dependent. This is why the relative theorem explicitly requires a private BB edge for each selected group; A20's BB-component separation is a substantive hypothesis, not a cosmetic convenience. The exact two-cycle counterexample is also checked by `shared_bb_edge_counterexample_old_cycle` and `shared_bb_edge_counterexample_is_old` in the Lean file.

## What this does and does not resolve

This supplies a cycle-rank payment for every zero-cost marked group, even when many groups reuse BB edges and port edges. It therefore identifies a previously unexploited source of independent cycle rank in the BB-containing sector.

It does **not** yet prove that this rank payment compensates all BB-induced losses in the global deficit identity. In particular, the exact conversion between the augmented graph's cycle rank, the number of BB edges, connector ranks, and the term t+E_M-G_+ remains to be established. No claim is made that z <= m_BB, that all negative BB-containing peripherals are excluded, or that the original saturation problem is solved.

The next useful step is to express the augmented-cycle rank increment under BB-edge insertion as a component-merger/cycle-creation decomposition and match its cycle-creation part to the connector-rank budget without double-counting cycles already present in the connectors.
