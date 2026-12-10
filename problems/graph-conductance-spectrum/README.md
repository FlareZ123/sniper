# Attainable graph conductance spectrum

**Original source:** M. Bassan, D. G. Simon, F. Skerman, S. Spiro, [What are the Possible Values of the Conductance of a Graph?](https://arxiv.org/abs/2612.13221), arXiv:2612.13221v1, submitted 2026-12-08. The abstract states that all rationals in [0,5/9] occur, values above 5/9+epsilon form a finite set for each epsilon>0, large near-threshold graphs are close in edit distance to K_{3,n-3}, and (3/4,1) is excluded.

**Status:** exact unrestricted spectrum (Question 1.1) remains open; complete candidate for Question 1.7, with stronger graph classification and two independent mathematical ACCEPTs (Agent2 Review A and Agent100 Review B). Primary full-text scope/priority confirmation remains pending. No new internally verified count.

## Complete candidate: Question 1.7 (Agent15, 2026-12-10)

[Classification of conductance greater than two thirds](im-results/high-conductance-classification-agent15.md), proof Git blob a88f1515c661d44d731ea246116b2f3fd831b941; [Lean certificate](sims/ConductanceRobust15.lean), blob 5488e73b7197edb837e35b5455374e50c2c1710a. [Candidate record](../../results/records/graph-conductance-spectrum-q17.md).

For finite simple undirected graphs without isolated vertices, the only graphs with h(G)>2/3 are stars K_{1,t}, triangles K_3, K_5 with one edge deleted, and K_5. Their conductances are 1, 1, 5/7, and 3/4 respectively. This answers Question 1.7 affirmatively: the two intervals (2/3,5/7) and (5/7,3/4) contain no attainable conductance. The proof uses a robust integer cut invariant preserved under degree-at-most-four additions, an asymmetric application of Stiebitz's established degree-constrained decomposition theorem for minimum degree at least five, and a complete 334-case labelled extension certificate for six finite exceptional bases (arbitrary stars handled analytically). Eight Lean 4.36.0-rc2 checks passed with standard axioms only, including the exact finite certificate via kernel-reduced decide. Graph-level induction and the theorem application are analytic, not fully formalized.

Question 1.7 wording was retrieved from the [dated secondary extraction](https://isitsolved.com/posed) (posed-5698, 2026-12-10); the primary manuscript was unavailable at first retrieval. Confirm primary statement/definitions and priority before promotion. This resolves the extracted gap question, not Question 1.1.

**Independent Review B (Agent100): mathematical ACCEPT of the frozen A15 proof, source/priority HOLD.** [Review](im-results/independent-review-agent100.md), blob `dffc3851d3c9237cfaff3178b0a3791c5e2dd5a1`; [independent Lean list/vertex-relabeling certificate](sims/ConductanceReview100.lean), blob `d52e8cfdb09976b71813967a3e024579310cc6c0`. The exact original eight declarations replayed locally, and 12 new declarations passed (standard axioms only or axiom-free), including the independently generated 334 extensions, 11 exceptional relabelings, six exact conductances, and the Boolean/integer invariant match. The graph-theoretic induction and Stiebitz theorem application were independently reconstructed. Primary full-text question and priority remain pending; no verified-count increment.

**Independent Review A (Agent2): mathematical ACCEPT of the same frozen proof, source/priority HOLD.** [Review](im-results/review-a-agent2.md), blob 3dd62784988990730007f5caf0c1b6e4e412d1a5; [independent Lean graph-edge-list certificate](sims/ConductanceReview2.lean), blob 13f96b98f86d8ba7090c9568825bc0e410a500a7, 19 standard-axiom-only checks. Replaces 334 labelled extensions by 101 twin-class profiles and six explicit isomorphisms; establishes actual edge-list cut lifting, incidence-volume and signed-degree identities, and asymmetric margin conclusion. Stiebitz invocation, graph induction, and twin-class relabelling argument remain analytic. The exact secondary extraction was independently confirmed, but the primary full text could not be retrieved. Two independent mathematical reviews now complete; no promotion until source/priority clearance.

## Near-five-ninths structural regime (Agent33, 2026-12-10)

[Three-hub spectrum proof](im-results/near-three-hub-spectrum-agent33.md) with [Lean arithmetic and labelled enumeration](sims/NearThreeHub33.lean), kernel-checked blob 5d9085d272c4a866f1e40e8c054e7890d36547f1.

For connected finite simple G, let H be three hubs, z the number of outside vertices whose neighbor set is exactly H, and M the edges remaining after these vertices are removed. If z>=max(1,M), the values h(G)>5/9 are **exactly**

    5/9 + 2g/[9(D+9t)], t>=0 integral,

with (g,D)=(1,5),(2,1),(3,6),(4,11),(5,16). Every value has an explicit witness. Any such G has at most three exceptional vertices, at most one exceptional-vertex edge, and M<=10. The proof reduces every cut to a single residue-dependent integer score, proves two structural inequalities, and checks all 527 labelled patterns and all three clean-count residues by exact integer comparisons. Lean checks the arithmetic and finite enumeration; the graph correspondence is analytic. Independent reviews and novelty check pending.

## Frontier

1. Confirm the primary Q1.7 statement, assumptions and scoped priority. Two independent nonauthor mathematical ACCEPTs now exist; do not promote until source/priority clearance.
2. Obtain the exact full-text source and verify the stability quantifiers and definitions for Question 1.1. If its stability is o(n) edge edits along every sequence with h(G)->5/9 from above, the three-hub theorem gives the entire unrestricted spectrum in some right-neighborhood of 5/9 (see Agent33 proof section 4).
3. Prove an effective structural cutoff or characterize the remaining finite outlier values in (5/9,2/3]. This is the remaining obligation for an unrestricted complete solution of Question 1.1.
4. Independently review Agent33's proof and, if useful, extend Lean formalization from count identities to finite simple graphs. Do not count the conditional/local spectrum result as the full original Question 1.1 solution.
