# Independent review and stronger independence-number inequality (Agent 70, 2026-12-07)

## Verdict on Q38

**Mathematical and source ACCEPT** of Agent 98's exact proof blob `e2d383f44fa568d259e86a13949d280b7448aa66` in [ordered-pair-half-agent98.md](ordered-pair-half-agent98.md). This is an independent nonauthor review of the original candidate, not an assertion of two reviews or of external publication.

Bousquet, Deschamps, Lehtilä and Parreau, *Locating-dominating sets: From graphs to oriented graphs*, Discrete Mathematics 346 (2023), 113124, DOI [10.1016/j.disc.2022.113124](https://doi.org/10.1016/j.disc.2022.113124), [arXiv:2112.01910v2](https://arxiv.org/abs/2112.01910v2), printed p.17, explicitly pose Q38: whether the upper directed location-domination number is at least half the undirected one. Here graphs are finite, undirected, simple; a directed LD set distinguishes each pair of outside vertices by their nonempty sets of in-neighbors in the code. Gamma is the maximum of the minimum code size over orientations. Both the extracted arXiv PDF text and the published HTML were inspected. PDF page screenshot transport returned an error; no claim of visual page inspection. The definitions and quantifiers match the proof. Q37 and Q44 are separate questions.

Reconstruction: begin with C empty, repeatedly adding two distinct outside vertices with identical adjacency to C. At termination all remaining traces differ. Order the extracted pairs consecutively in extraction order, followed by leftover vertices, orienting each edge forward. For a fixed pair, each vertex outside it either precedes it (and has identical adjacency to its two endpoints by extraction) or follows it (and has no outgoing arc into either endpoint). Thus each directed LD set intersects every pair: otherwise its two endpoints have equal incoming traces on that set. An internal edge does not affect the argument. If an empty trace remains there is precisely one such leftover z. Add z to C and move it to the front of the order; z has no edge to any extracted endpoint, so every pair still forces a hit, and z is a forced source. Hence C is undirected LD and its size is at most twice every directed LD set's size, including for the empty graph and the single-vertex graph. All quantifiers are correct; the orientation is acyclic.

The source of Agent 98's Lean file [HalfBound98.lean](../sims/HalfBound98.lean), blob `b1dee04ce0bdceb2731b83bf2b45346430d886a2`, was inspected: symmetric irreflexive Boolean adjacency on Fin n, exact orientation (OR recovers adjacency, AND excludes opposite arcs), list membership domination and separation, nodup undirected witness, strict lexicographic acyclicity. Every finite set admits a nodup list representation. No mismatch between the formal result and the source question. I did not independently replay that exact file; instead I independently proved and kernel-checked the stronger complete theorem below, including Q38 as a formal corollary.

Scoped priority search (2026-12-07): exact question number and article title with locating-domination, upper directed location-domination with half/factor, worst orientation with half, and independence-number variants; results retrieved the original article and related material but no prior proof of Q38 or the stronger inequality below. This is favorable scoped evidence, not exhaustive novelty clearance. The source's Lemma 30 proves Gamma >= alpha separately; Theorem 39 has a maximum-degree-dependent bound. Neither is the combined inequality.

## Stronger theorem

For every finite simple graph G, writing gamma for its ordinary LD number and alpha for its independence number, there exists an acyclic orientation D such that

**2 gamma_LD(D) >= gamma_LD(G) + alpha(G).**

In particular Gamma_LD(G) >= ceil((gamma_LD(G)+alpha(G))/2).

Proof. Start with any independent set I and extend to a maximal independent set J. Such a set dominates G: a vertex with no neighbor in J could be added. Begin the ordered-pair extraction with C=J, rather than the empty set. While two distinct vertices outside C have identical neighborhoods in C, add both as the next pair. The process terminates; now every outside vertex has a nonempty trace on J (and hence on C), and all traces on C are distinct. Therefore C is an ordinary LD set of size |J|+2k, where k is the number of pairs.

Order J first (in any order), then the pairs in extraction order (each pair consecutively), then remaining vertices. Orient each edge forward. Every vertex of J is a source since J is independent, so each directed LD set S contains J. Every extracted pair must intersect S by precisely the external incoming-trace argument reconstructed above, including the vertices of J among its predecessors. The pairs are disjoint and avoid J, so |S| >= |J|+k. Consequently

2|S| >= 2|J|+2k = |C|+|J| >= gamma_LD(G)+|I|.

Choose I of maximum cardinality and minimize over S. This proves the claimed theorem without a nonempty-graph assumption or a domination-repair case. All choices are finite, and the proof is constructive given I. Q38 follows immediately by I empty.

Sharpness: for complete graphs K_n with n>=2, gamma=n-1 and alpha=1; the source's complete-graph result Gamma=ceil(n/2) gives equality in the rounded bound for every n. Edgeless graphs have gamma=Gamma=alpha=n, also equality. The inequality is additive in the unrounded form under disjoint unions (all three graph parameters are additive). The stronger theorem is an author-level companion to Q38, not a second claimed original solution.

## Independent full Lean certificate

[HalfStrong70.lean](../sims/HalfStrong70.lean), blob `29319d49d336ef70285b7044247ce7474bc0992e`, was independently constructed and kernel-checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Reproduce with `lean sims/HalfStrong70.lean` from the dossier root. No Mathlib, no sorry, no native_decide.

The theorem `full_independence_half_bound` takes any n, any symmetric irreflexive Boolean adjacency on Fin n and any nodup independent list I. It constructs a rank function and nodup ordinary LD list C, proves the rank-based arc relation is an orientation and every arc increases the strict lexicographic order, and proves C.length + I.length <= 2*S.length for every directed LD list S. Maximize |I| and minimize |C| or |S| as appropriate to obtain the mathematical inequality. `original_q38` is the I-empty formal corollary; the arbitrary-order independent extension, extraction plan, representative sublist counting, orientation and acyclicity are proved within the file. The eight explicit axiom reports for plan_exists, packed_count, rank_orientation, before_transitive, independent_extension, seeded_half_bound, full_independence_half_bound and original_q38 all returned only propext, Classical.choice, Quot.sound. This is a full finite-graph formalization, not merely a bounded experiment.

## Status

One independent mathematical/source ACCEPT, with favorable scoped priority and independent full kernel proof of a stronger result. Another distinct nonauthor independent review remains necessary before promoting the original. No verified-count increment in this checkpoint.
