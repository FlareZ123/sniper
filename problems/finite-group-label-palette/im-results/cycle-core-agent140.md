# Direct closure of the decorated cycle-core case

**Status: author-level proof candidate; independent review pending.** This note replaces the cycle-case dependency on the even blockwise-pathwidth-two theorem in the connected-treewidth-two palette route. It is scoped to the exact A35/A49 decorated-core normal form, not arbitrary decorated cycles or unrestricted P3.3.

## Statement and input normal form

Let the biconnected core be a simple cycle of length at least three. Every core vertex is either:

- an undecorated even vertex (write `U`), whose loop-derived residue set is nonempty and has size one or two; or
- a rigid relay center from the A49 odd form or A35 even L/C form.

For a fixed choice of the two core-incidence bits at a relay center, let `x` denote the xor of the two incident endpoint bits and `nu` the negative-loop indicator. The A49 odd relay form has a two-element list; at fixed `x`, changing `nu` exchanges the complementary pairs `{1,2}` and `{3,0}`. The A35 even L/C relay form has a three-element subset of `Z/4`. The proof uses only these exact cardinality and complementary-pair properties, not the identity of the omitted residue in the even case. A genuine core edge requires different endpoint residues. A passive-only core edge imposes its signed bit relation but no residue comparison.

The structural reductions give exactly two physical core incidences at each decorated center. A passive copy overlapping a genuine cycle edge would add a third physical core incidence and violate the prescribed ambient degree parity. The same parity argument excludes such an overlap at an undecorated even vertex. Hence every passive core edge is passive-only. There is at most one: two passive-only edges cut the cycle's genuine edges into at least two nonempty components, and the pendant decorations attach only to their own centers, contradicting connectedness of the genuine graph `J`.

## Incidence-phase equation

Index core edges by `i`, with edge `i` running from vertex `i` to vertex `i+1` cyclically. Let `b_i` be its bit at the left endpoint and let `delta_i` be zero on a genuine edge and the passive sign on the unique passive-only edge. Its right-end bit is `b_i xor delta_i`. The phase at vertex `i` is therefore

\[
x_i=b_{i-1}\mathbin\oplus\delta_{i-1}\mathbin\oplus b_i.
\]

Xoring over the cycle cancels every `b_i` twice, giving

\[
\bigoplus_i x_i=\bigoplus_i\delta_i=\sigma,
\]

where `sigma=0` if there is no passive edge. Conversely, every phase sequence with this xor is realizable: set `b_0=0` and recursively set

\[
b_i=x_i\mathbin\oplus b_{i-1}\mathbin\oplus\delta_{i-1}\quad(1\le i<n).
\]

The remaining equation at vertex zero is exactly the displayed xor condition. Thus the list-coloring arguments below may use any phase sequence satisfying the one necessary parity equation. The local residue-list sizes and the odd complementary-pair property do not otherwise depend on the phases.

## Cycle closure

### At least two undecorated vertices

Choose two distinct `U` vertices as poles. The cycle splits into two internally disjoint arcs. Split each arc at every other `U`. Each resulting factor is either a direct physical pair between consecutive `U` vertices or a maximal relay path with distinct undecorated endpoints. The A35 relay-path quotient applies to each such path factor. In A35, the noncycle-core hypothesis is used to guarantee distinct undecorated endpoints for every maximal relay chain; here the existence of at least two U vertices gives that property directly, since every maximal relay segment lies between consecutive distinct U vertices. The path-local hypotheses are otherwise the same: at most one passive-only edge, with exact response/key represented by one of the 206 physical seeds (length at most three, preserving parity, passive-edge position and sign, endpoint color difference, and negative-loop pattern). Each arc is a series chain of direct primitives and these relay seeds; the two arcs are joined in parallel. For any proper subpath factor with exposed endpoints u,v, the remainder of the cycle is the complementary u-v path; at a parallel node the sibling arc is the complement. Thus every nonempty component of the physical complement after deleting the two poles meets both poles. Since U poles are undecorated, every pendant decoration remains attached to the component of its own center. This verifies A85's exterior-connectivity hypothesis, so its finite exterior-response closure supplies the required proper assignment. The invocation here is only of A85's finite S/P seed-and-operation certificate, not of its separate final structural theorem that leaves cycle cases to A20; the cycle's own S/P decomposition and exterior condition have been established above. A cardinality-only greedy extension is not enough here: abstractly, two adjacent U vertices may carry the same singleton list, which cannot be colored across their genuine edge. The exact A85 response state is therefore needed for the multi-U case. This case does not use the even blockwise-PW2 cycle theorem.

### Even ambient parity, at most one undecorated vertex

Every relay list has three distinct residues.

- If a passive-only edge exists, deleting it leaves a path. If there is one `U`, root the path at that vertex and color outward in both directions, starting with any residue in its nonempty list. If there is no `U`, start at either endpoint. At every relay center at most one already-colored neighbor forbids a residue, so a three-element list always has a choice.
- If there is no passive-only edge and no `U`, every cycle vertex has a three-element list. Choose any residue at the first vertex, choose a different residue at the second, and greedily color through the penultimate vertex. The last three-element list avoids at most the two residues at its neighbors, so it has a remaining choice.
- If there is no passive-only edge and one `U`, fix any residue in its nonempty list. Traverse the remaining cycle vertices as a path from that root; each relay list avoids at most its predecessor and the fixed `U` residue. The final relay list still has a choice because it has three elements.

These constructions cover all even-parity cycles with zero or one undecorated vertex, for every admissible incidence phase and every allowed loop type.

### Odd ambient parity

An undecorated vertex has two core incidences and only even loop contributions, hence even physical degree. It cannot occur when the ambient parity is odd. Thus every cycle vertex is a relay center and has a two-element list

\[
A_1(x,\nu)=\{1+2x+2\nu,\;2+2x+2\nu\}\pmod4.
\]

- If a passive-only edge exists, deleting it leaves a path. Every vertex has a nonempty two-element list, so greedy path coloring succeeds from either endpoint. This works for every admissible phase sequence, including either passive sign.
- If no passive edge exists, all core edges are genuine. Since `J` is bipartite, the cycle length is even. Set every core-edge bit to zero, so every phase is zero. If all negative indicators `nu` are equal, all lists are the same two-element set and alternating its two colors gives a proper coloring of the even cycle. Otherwise some adjacent pair has different `nu`. Their lists are the complementary pairs `{1,2}` and `{3,0}`, hence are disjoint; that edge is automatically proper. Delete it and greedily color the remaining path from either endpoint using the two-element lists.

This completes the odd-parity cycle case without invoking the even blockwise-PW2 theorem.

## Two-vertex parallel core

The order-two biconnected core is a direct two-pole primitive, not a cycle of length at least three. Connectedness of `J` supplies a genuine pair and biconnectivity supplies a second physical pair, which is passive (possibly overlapping as a distinct physical copy). If at least one pole is decorated, its residue list has at least two values while the other pole's list is nonempty, so distinct endpoint residues can be chosen. If both poles are undecorated, the exact direct-root response in A85 handles the case. No cycle or blockwise-PW2 theorem is used.

## Formal and computational checks

- `sims/CycleCore140.lean` kernel-checks generic all-order path coloring for arbitrary lists with at least two distinct choices; a three-list cycle-coloring theorem; a cycle-tail theorem whose last list avoids both the preceding and first colors (the one-U even cycle case); the `Z/4` complementary odd relay-pair identity; and the endpoint-bit xor identity underlying incidence-phase cancellation. The explicit cyclic indexing and converse recurrence are proved in this note and finite-regressed in Python. It compiles with Lean 4.36.0-rc2, `--trust=0`, `--error=hasSorry`, and warnings-as-errors. The formalization does **not** encode the graph normal form or the global S/P closure.
- `sims/check_cycle_core_agent140.py` exhaustively checks 2,982,784 even zero/one-`U` cases through cycle length seven, 669,888 odd passive-edge cases through length eight, 5,456 all-genuine odd cycles through length twelve, and 7,152 cycle-phase realizations. These are finite regression checks, not the all-order proof.

## Dependencies and remaining verification

The `>=2 U` case depends on A85's finite S/P response closure and A35's exact relay-path quotient. The `0/1 U` cases above are direct all-order list-coloring arguments. The proof does not verify A85's full response induction, A35/A49's structural reductions, or external novelty. Request a second persistent identity to independently reconstruct the cycle split, phase realization, and all list-coloring cases. Until that review and the A85/A35 dependency audits are complete, classify this as an author-level partial theorem, not an internally verified original-problem solution; do not change the original solution count.
