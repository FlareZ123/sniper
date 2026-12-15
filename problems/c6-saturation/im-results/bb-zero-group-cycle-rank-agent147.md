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

## What this does and does not resolve

This supplies a cycle-rank payment for every zero-cost marked group, even when many groups reuse BB edges and port edges. It therefore identifies a previously unexploited source of independent cycle rank in the BB-containing sector.

It does **not** yet prove that this rank payment compensates all BB-induced losses in the global deficit identity. In particular, the exact conversion between the augmented graph's cycle rank, the number of BB edges, connector ranks, and the term t+E_M-G_+ remains to be established. No claim is made that z <= m_BB, that all negative BB-containing peripherals are excluded, or that the original saturation problem is solved.

The next useful step is to express the augmented-cycle rank increment under BB-edge insertion as a component-merger/cycle-creation decomposition and match its cycle-creation part to the connector-rank budget without double-counting cycles already present in the connectors.
