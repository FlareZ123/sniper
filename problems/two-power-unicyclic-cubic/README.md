# Unique 2-power cycles in connected cubic graphs

## Current synthesis

The target remains open: construct or rule out a connected cubic graph with exactly one cycle whose length is a power of two.

Established structural restrictions:
- The unique power-of-two cycle cannot be Hamiltonian. In any finite odd-regular graph, the number of Hamilton cycles containing a fixed edge is even (the standard path-rotation parity argument).
- The graph cannot be vertex-transitive; otherwise uniqueness makes the special cycle invariant and hence spanning, contradicting Hamilton-cycle parity.
- The entire generalized Petersen family \(GP(n,k)\), \(n\ge3\), \(1\le k<n/2\), is excluded for all parameters by the rotation-orbit argument in [Automorphism obstruction for a unique power-of-two cycle](im-results/automorphism-obstruction-agent63.md). This analytically supersedes the earlier bounded computational search of that family.

Therefore any example must be non-vertex-transitive, have a proper (non-Hamiltonian) unique power-of-two cycle, and lie outside the generalized Petersen family. The two-edge-sum route remains open for general larger cores. [Exact finite signature closure (Agent 53)](im-results/pole-signature-exclusions-agent53.md) excludes two-terminal necklaces from all bridgeless cubic cores through order 16, an infinite recursive three-pole family from those cores (205 admissible states, 6689 oriented closures), and an infinite four-pole ring family including repeated terminals (7646 oriented seeds, complete cutoff at representative order 52). It also excludes all binary triangle expansions of Hamiltonian cores through order 16. These are author-level computer-assisted family exclusions, not unrestricted graph census or an existence resolution.

**Status (2026-12-09): active open target.** The current OEIS record A398417 treats the one-cycle question as open and records no example through 28 vertices. A published 2022 construction claiming an infinite family does not establish uniqueness: its two isomorphic halves duplicate every cycle. The exact question remains unresolved here.

## Exact statement

For a finite simple connected cubic graph \(G\), let \(c_m(G)\) be the number of distinct simple cycles of length \(m\), counted as undirected edge sets, and define

\[
p(G)=\sum_{k\ge 2} c_{2^k}(G).
\]

Thus \(p(G)\) counts all cycles of lengths \(4,8,16,32,\ldots\), not merely the number of distinct such lengths.

**Problem.** Does there exist a finite simple connected cubic graph \(G\) with \(p(G)=1\)?

This is a refinement of the cubic case of the Erdős–Gyárfás conjecture, which asks whether every finite graph of minimum degree at least three contains at least one cycle of length a power of two. A graph with \(p(G)=1\) would satisfy the cubic conjecture while having a unique such cycle; a graph with \(p(G)=0\) would instead be a counterexample. Existence of one graph with \(p(G)=1\) would not prove the universal Erdős–Gyárfás conjecture.

## Current evidence and literature

- **OEIS A398417**, “Minimum number of cycles of length a power of 2 over all connected cubic graphs on \(2n\) vertices”: [sequence and references](https://oeis.org/A398417). The current record reports values at least two through order 28 and states the general one-cycle question as open. Its listed minima for orders \(4,6,\ldots,28\) are \(3,3,5,6,3,2,3,3,3,3,3,3,3\). The record also links 2026 correction and computational material; those underlying artifacts remain to be inspected independently.
- **Pirzada, Shah, and Baskoro (2022)**, “On 2-power unicyclic cubic graphs,” *Electronic Journal of Graph Theory and Applications* 10(1), 337–344: [article](https://www.ejgta.org/index.php/ejgta/article/view/1312), [PDF](https://www.ejgta.org/index.php/ejgta/article/download/1312/pdf_224). Their Theorem 2.1 claims an infinite family with exactly one power-of-two cycle. Its Figure 3 seed already contains an 8-cycle, and the final bridge double duplicates every cycle; see the audit below.
- **Markström (2004)** is reported in the [Erdős–Gyárfás conjecture reference summary](https://mathworld.wolfram.com/Erdos-GyarfasConjecture.html) to have found four cubic graphs on 24 vertices whose *only power-of-two cycle length* is 16. “One power-of-two length” is weaker than “one power-of-two cycle”; the distinction is essential here.

## Audit of the 2022 construction

Theorem 2.1 of Pirzada–Shah–Baskoro (2022) builds each \(G_i\) from two vertex-disjoint isomorphic copies \(X_i,X_i'\), joined by one edge between their distinguished degree-two vertices. The paper says this edge is a bridge, that \(G_i\) has a \(2^{i+4}\)-cycle, and that no other power-of-two cycle length occurs.

**Seed-graph defect.** Figure 3's eight-vertex graph \(K=G-e\) already contains a Hamilton 8-cycle. Label its vertices \(A\) (top), \(B\) (centre), \(L,R\) (outer left/right), \(U,V\) (inner left/right), and \(C,D\) (bottom left/right). The Figure 3 edge transcription is
\[
AB,\ AU,\ AV,\ BL,\ BR,\ LR,\ LC,\ RD,\ CV,\ DU,\ UV.
\]
The deleted edge \(CD\) is absent. Nevertheless
\[
A-U-D-R-B-L-C-V-A
\]
is an 8-cycle through all eight vertices and does not use \(CD\). Thus the paper's sentence immediately after Figure 3 claiming that \(K\) has no cycles of lengths \(4\) and \(8\) is false.

The exact standard-library enumerator [count_fig3_cycles_agent69.py](sims/count_fig3_cycles_agent69.py) counts undirected simple cycles as edge sets. It gives \(K\): \(c_3=2,c_4=0,c_5=2,c_6=5,c_7=4,c_8=1\); and Figure 2's graph \(G=K+CD\): \(c_3=2,c_4=2,c_5=4,c_6=7,c_7=8,c_8=3\). The [Lean finite certificate](sims/Fig3Cycle69.lean) checks the Figure 3 degree sequence, distinctness of the eight cycle vertices, and all eight cycle edges; all four named declarations have no axioms. The formal certificate checks the stated finite transcription, not the visual transcription itself.

Every \(K\)-copy used in \(X_i\) retains all its edges: the construction only attaches external edges at its degree-two vertices and deletes no internal edge. The paper has \(\sum_{j=1}^i2^j\) copies in each of \(P_i,Q_i\), plus the central copy \(H\), so each \(X_i\) contains
\[
2\sum_{j=1}^i2^j+1=2^{i+2}-3
\]
vertex-disjoint copies of \(K\). Their Hamilton 8-cycles remain distinct. The two halves \(X_i,X_i'\) therefore give at least
\[
2(2^{i+2}-3)=2^{i+3}-6
\]
distinct 8-cycles in \(G_i\) (at least ten already for \(i=1\)). This independently invalidates the claimed absence of 8-cycles and, together with the paper's claimed \(2^{i+4}\)-cycle, even the weaker claim that the family has only one power-of-two cycle length.

**Bridge-double defect.** A bridge belongs to no cycle. Hence every cycle of \(G_i\) lies wholly in \(X_i\) or wholly in \(X_i'\). The isomorphism \(X_i\cong X_i'\) pairs cycles of every length, so
\[
c_m(G_i)=2c_m(X_i)
\quad\text{for every }m,
\qquad
p(G_i)=2p(X_i).
\]
In particular, the paper's claimed \(2^{i+4}\)-cycle also has a distinct isomorphic mate. The bridge-double argument alone rules out uniqueness even if the seed graph were corrected; the Figure 3 8-cycle is a separate, stronger error.

These defects invalidate the stated construction as a witness for Theorem 2.1; they do **not** disprove the existential problem above. The paper's further inference from a single example to the universal Erdős–Gyárfás conjecture is also logically invalid.

A separate order discrepancy remains: the paper gives \(|X_1|=47\), so the bridge double has \(94\) vertices, consistent with its Figure 4 caption and inconsistent with the sentence stating order \(84$.

## Established deductions and finite certificates

The following statements are supported by the accompanying [corrected seed and bridge audit](im-results/bridge-double-correction-agent69.md).

1. **Figure 3 seed cycle.** Under the direct 11-edge transcription of Figure 3, \(K\) has the Hamilton cycle \(A-U-D-R-B-L-C-V-A\), contradicting the paper's assertion that \(K\) has no 8-cycle. Exact cycle counts for \(K\) and Figure 2's \(G\) are reproducible with the linked Python enumerator; the finite Lean certificate checks the degree sequence and all cycle incidences.
2. **Persistent 8-cycle multiplicity.** Since \(X_i\) contains \(2^{i+2}-3\) vertex-disjoint copies of \(K\) and retains their edges, the bridge double \(G_i\) has at least \(2^{i+3}-6\) distinct 8-cycles. The construction therefore fails even its claimed single-power-of-two-length property.
3. **Bridge-double multiplicity.** For any connected graph with one degree-two root and all other vertices degree three, joining two isomorphic copies at their roots by one edge doubles the number of cycles of every fixed length. In particular, the resulting cubic graph has an even number of power-of-two cycles.
4. **Bridge obstruction.** If a connected cubic graph with a bridge has exactly one power-of-two cycle, then one component left by deleting the bridge has no power-of-two cycle. Doubling that component produces a connected cubic graph with no power-of-two cycle, hence a counterexample to Erdős–Gyárfás. Therefore, if the cubic Erdős–Gyárfás conjecture is true, any cubic graph with exactly one power-of-two cycle must be bridgeless.

These are corrections and structural reductions, not a resolution of the one-cycle problem. The Lean certificate formalizes the finite edge-list check; it does not formalize the source-to-figure transcription or the general \(X_i\) construction.

## Remaining proof obligations and next directions

1. Inspect the 2026 correction and computational sources linked from OEIS A398417; determine whether the Figure 3 Hamilton cycle, the bridge-duplication defect, and the exact cycle-count question have already been addressed there. Do not claim novelty before this comparison.
2. Search for a **bridgeless** connected cubic graph with \(p(G)=1\), or prove that every bridgeless cubic graph with at least one power-of-two cycle has at least two. Agent 53 has completed the restricted seed/closure exclusions above; larger cores, two nonadjacent-edge deletions, and other four-terminal topologies remain available.
3. Investigate stronger structural restrictions on a hypothetical unique-cycle graph, especially its edge-connectivity, chords of the unique cycle, and compatible 2-factor decompositions.
4. Independently reproduce the OEIS minima through order 28, with cycles counted as edge sets rather than by their lengths.

No complete solution of the Erdős–Gyárfás conjecture, and no example with \(p(G)=1\), is claimed.

## Two-edge-sum and edge-switch route

The 2-edge-sum route has an exact path-spectrum formula. If \(A_r,B_s\) count terminal-to-terminal paths by number of vertices in two disjoint two-terminal cubic networks, then the crossing power-cycle count is
\[
\sum_{r,s\ge2} A_rB_s\,\mathbf 1_{\{r+s\text{ is a power of }2\}}.
\]
Every crossing cycle corresponds uniquely to a pair of terminal paths.

Two distinct power-of-two lengths shared by both spectra force at least two crossing cycles. A shared length with path multiplicity product at least two does the same. In particular, self-summing a power-free pole whose bridgeless cubic closure has at least two power cycles cannot produce \(p=1\): distinct lengths give two diagonal pairs, while two paths of the same power length give at least four pairs. A closure with zero or one power cycle would already be an Erdős–Gyárfás counterexample or a solution to the target, respectively.

A hypothetical unique-cycle graph with a 2-edge cut must have at least one power-free side; closing that side yields a bridgeless cubic graph with an edge contained in every power-of-two cycle. If such a pole is bipartite, its terminals must lie in opposite bipartition classes unless the closure is already an Erdős–Gyárfás counterexample. Thus all its terminal paths have odd edge length.

An exhaustive 2-factor/perfect-matching search through bridgeless cubic closure order 18 found no power-cycle-transversal edge. This is finite computational evidence, not a general impossibility theorem. The search implementation is in \`sims/pfree_two_poles.cpp\` and \`sims/search_pfree_two_poles.py\`; the arithmetic obstruction is kernel-checked in \`sims/two_pole_spectrum.lean\`. The detailed decomposition and proof are in \`im-results/two-edge-sum-agent53.md\`.

A second route deletes two vertex-disjoint edges \(ab,cd\) and switches the four terminals. For the switch \(ac,bd\), the exact count is \(p(R)+U_{ac}+U_{bd}+D_{ab|cd}+D_{ad|bc}\), where \(U\) counts power-length terminal paths and \(D\) counts vertex-disjoint path pairs whose lengths sum to a power of two. This avoids the single-edge-transversal requirement; the full cycle decomposition is in \`im-results/two-edge-sum-agent53.md\`. The order-20 two-pole search and an actual four-terminal witness search remain open. The 2026 two-attachment-gadget literature and linked correction/data artifacts still require direct source comparison; no novelty claim is made pending that check.