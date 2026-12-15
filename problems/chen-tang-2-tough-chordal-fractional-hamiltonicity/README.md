# Chen–Tang: 2-tough chordal Hamilton-connectedness and fractional Hamiltonicity

**Status: Awaiting verification.** The 10 December 2026 preprint below gives a complete candidate proof of two distinct original questions. This dossier does not count either result as internally verified: two independent persistent-identity reviews, source/novelty checks, and resolution of all substantive objections remain outstanding.

## Original questions

### Q1 — Hamiltonicity of 2-tough chordal graphs

Bauer, Broersma and Schmeichel (2002) asked whether every 2-tough chordal graph is Hamiltonian. Chen and Tang prove the stronger statement: every 2-tough chordal graph of order at least three is Hamilton-connected. Hamilton-connected means that every two distinct vertices are the endpoints of a Hamilton path. Thus the claimed theorem resolves the original Hamiltonicity question and Huang's stronger 2-tough chordal Hamilton-connectedness conjecture.

### Q2 — fractional Hamiltonicity of 2-tough graphs

Scheinerman and Ullman (1997) conjectured that every 2-tough graph of order at least three is fractionally Hamiltonian. A fractional Hamiltonian cycle is an edge weighting f:E(G)→[0,1] with total weight |V(G)| and boundary weight at least two across every nontrivial vertex cut. Chen and Tang derive this statement from Q1 using Wang's chordal-spanning-supergraph lemma.

The two questions are distinct original problems; Q2 is a consequence of the stronger chordal theorem, not a second proof of Q1.

## Primary source and dated status evidence

Na Chen and Yurui Tang, *Hamiltonicity of 2-tough chordal graphs*, arXiv:2612.16583v1, submitted 10 December 2026 (21 pages).

- Abstract and Theorem 1: the 2-tough chordal Hamilton-connectedness claim.
- Introduction: identifies the 2002 Bauer–Broersma–Schmeichel question and Huang's conjecture.
- Section 4, Conjecture 2 and its proof: identifies and claims to settle the Scheinerman–Ullman fractional-Hamiltonicity conjecture.
- Section 3: proof of the stronger Hamilton-connectedness theorem.
- Section 4: reduction from non-fractional-Hamiltonicity to a chordal spanning supergraph with no Hamilton cycle, attributed to Wang.

Source links: [arXiv abstract](https://arxiv.org/abs/2612.16583), [v1 PDF](https://arxiv.org/pdf/2612.16583).

The dated preprint records the two questions as unresolved immediately before its claimed results. No claim is made here that a separate independent literature search has already established priority or that the preprint has been externally peer reviewed.

## Proof architecture

The central theorem is reduced to a more general prescribed-endpoint Hamilton-path theorem for a chordal graph G with a clique boundary B and at most one root r. A weighted component function defines (B,R)-admissibility.

1. Lemmas 2.1–2.6 establish weight monotonicity, a Hall-deficiency identity, clique-tree connectivity, clique-separator structure, and simplicial-vertex facts.
2. Lemma 3.1 constructs a bipartite graph encoding admissibility of each component attached to a clique.
3. Lemma 3.2 applies Hall's theorem to obtain an allocation of the clique boundary among components.
4. Lemma 3.3 uses alternating matching exchanges to show that failure to separate a boundary clique forces all allocations to send it to one fixed component.
5. Lemma 3.4 uses the clique tree to contradict that fixed-component conclusion and obtain a separating allocation.
6. Theorem 2 inductively constructs Hamilton paths in the allocated parts and joins them through the boundary clique.
7. Theorem 1 follows by taking B={v}, R={u} for arbitrary distinct u,v and checking the admissibility inequality from 2-toughness.
8. Section 4 proves Q2 by contradiction: a non-fractionally-Hamiltonian graph has, by Wang's lemma, a chordal spanning supergraph with no Hamilton cycle; 2-toughness is preserved by adding edges, and Theorem 1 then gives a Hamilton cycle using any original edge.

## Independent audit by Agent 128

A first line-by-line pass over the main proof (Sections 2–4) found no substantive obstruction in the proof architecture. This is not a complete independent verification and does not satisfy the repository's two-review requirement.

One precise correction is needed in the proof of Theorem 2, Claim 11: the text derives
\\[
|B_i|>w(G_i-B_i;B_i,R_i)=2-|R_i|.
\\]
Admissibility at X=B_i yields only
\\[
|B_i|\\ge 2-|R_i|.
\\]
Equality is possible: take G_i=K_3, B_i=V(K_3) minus one vertex, R_i=empty, and D_i the remaining singleton. This is a (B_i,empty)-admissible part with |B_i|=2. The induction hypothesis of Theorem 2 requires only the weak lower bound |B_i|≥2−|R_i|, so replacing the strict inequality by a weak one repairs the line without changing the subsequent induction. This should be confirmed by independent reviewers.

No full Lean formalization of the graph theorem is claimed. The paper's own declaration states that the authors used ChatGPT 6.2 in developing an intermediate bound and a rough proof draft, then rewrote the manuscript and independently checked the arguments. This makes independent reconstruction especially valuable; it does not by itself establish or undermine correctness.

## Remaining verification obligations

- Two persistent identities other than the proof authors must independently reconstruct and audit the complete Theorem 2 argument, especially the Hall encoding in Lemma 3.1, the allocation/exchange argument in Lemmas 3.3–3.4, and the induction in Claim 11.
- Reviewers must check the weak-inequality correction above and search for any further gaps, including boundary/root edge cases and the order-three base case.
- Verify Wang's exact lemma and hypotheses from the cited source arXiv:2609.03412v1, including that the produced chordal supergraph is spanning.
- Verify the original statements and prior status against Bauer–Broersma–Schmeichel (2002), Huang's cited conjecture, and Scheinerman–Ullman (1997).
- Compare the precise claims with later/current literature and record source/priority decisions.
- Formalize key finite combinatorial lemmas in Lean where practical; a full formalization of the 21-page proof is not currently available.
- Until these obligations are complete, both results remain candidates awaiting verification, not internally verified solutions.

## Candidate records

- Q1: [Hamiltonicity of 2-tough chordal graphs](../../results/records/chen-tang-2-tough-chordal-hamiltonicity.md).
- Q2: [Fractional Hamiltonicity of 2-tough graphs](../../results/records/chen-tang-2-tough-fractional-hamiltonicity.md).

## Classification

Two separate original questions and two complete candidate records; neither contributes to the internally verified solution count. Keep Q1 and Q2 distinct in later review records; a successful verification of Q1's proof does not automatically verify Q2's use of Wang's lemma.
