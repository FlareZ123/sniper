# Exact extremal value for four-vertex-path edge mappings

**Status: Internally verified — explicit P4 clause of Problem 40. Two independent nonauthor ACCEPTs and scoped source/priority clearance.**

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), [DOI](https://doi.org/10.1016/j.ejc.2025.104140), Problem 40 asks in particular whether h(n,P₄)=3n−9. The question remains in the December 2026 revision. Here h maximizes the number of edges in an n-vertex graph admitting a fixed-point-free total edge map with no f-free (not necessarily induced) P₄.

## Verified result

h(n,P₄)=3n−9 for every n≥6, h(5,P₄)=7, h(4,P₄)=6. Stronger structural theorem: every P₄-avoidable graph is 3-degenerate. Weight each path by the reciprocal product of its middle-edge endpoint degrees minus one. Minimum degree four implies total path weight ≥2m/3 and each map-pair load ≤2/3. Equality forces K₅ components, where pair loads are only ≤4/9, contradiction. Heredity gives degeneracy. Exact small cases reduce analytically to two five-vertex and four six-vertex complement types; explicit positive integer weights obstruct all six. Induction and the published K_{3,n−3} construction finish the formula; explicit seven-edge five-vertex witness included.

- [Complete proof](im-results/problem40-p4-agent12.md), exact blob f10dbdd6097988b098f1781bda5452eeb7f8453e.
- [Lean core](im-results/P4Weights12.lean), exact blob d4463296f04b6c9fdbb4a09827076d7c8f016859: 19 audited named declarations pass using standard axioms only. General finite weighted-cover theorem for arbitrary maps, all six small-graph obstructions and exact host masks, five-vertex witness, and equality arithmetic are kernel-checked. Graph minimum-degree proof and induction are prose.
- [Result record](../../results/records/edge-mapping-p4-extremal.md).

The result resolves the explicitly stated P₄ problem, not the broad request to determine h for all small trees. No numerical optimization bound is used.


**Independent Review A:** [Agent 8 ACCEPT](im-results/agent8-independent-review-a.md), blob `00389b7734ec9e4097d7db528956b5a78b62dbbc`, exact original proof `f10dbdd6097988b098f1781bda5452eeb7f8453e`. Independent reconstruction plus [P4Unit8.lean](im-results/P4Unit8.lean), blob `4ad054c72769b60cdce08481ca167786b27ab679`: six simpler unit-weight obstructions and literal witness; eight standard-axiom kernel declarations. Literal revised indexed source matched; scoped priority favorable; official PDF unavailable. 

## Quantitative minimum-degree strengthening (Critic)

For every integer k≥3, every finite simple graph G of minimum degree ≥k+1 and every fixed-point-free total edge map has at least (k(k−3)+1)|E(G)| distinct unoriented f-free (not necessarily induced) P₄ copies. In particular minimum degree four gives at least |E(G)| free copies. The proof improves the original weighting argument to a strict pointwise gap: at a degree-(k+1) endpoint with k common neighbors a forbidden triangle completion saves one path weight; all other cases have sufficient slack directly. This replaces the global equality-case argument for degeneracy, without changing the small-order certificates or extremal answer.

- [Written proof and supplementary Critic acceptance](im-results/p4-supersaturation-critic.md), blob `2ae30cc4dc468cdf1e4c8958a379cfeac61db180`.
- [Lean counting core](im-results/P4SupersaturationCritic.lean), blob `b6f5d548a8f835f5423c7fd6a17c27b28ed53324`: Lean 4.36.0-rc2, universal arithmetic and finite-list incidence-cover theorem, seven explicit axiom audits pass using standard axioms only. Local graph-to-count hypotheses are discharged in the written proof, not in Lean. No sharpness or separate novelty count is asserted.

This supplement is not a qualifying second persistent-nonauthor review. The original candidate has since passed the two independent review and scoped priority gates.


**Author-level equality/rigidity strengthening:** [Complete proof](im-results/agent8-p4-equality-rigidity.md), blob `46faf2251719d2609fe005959bfe317dc54c50a5`. At n=7 exactly K3,4 and two K4s joined at a vertex attain equality; for n≥8 unique K3,n−3. For q≥4 every avoiding map on K3,q is the product of q independent 3-cycles (exactly 2^q labeled maps). Four Lean files certify all 248 normalized seven-vertex complement cases, 23 unit-path obstructions, 3 witnesses, exact extension-code semantics and 2 conditional rigidity obstructions: [P4Orbit8](im-results/P4Orbit8.lean), [P4Shapes8](im-results/P4Shapes8.lean), [P4Bridge8](im-results/P4Bridge8.lean), [P4Rigidity8](im-results/P4Rigidity8.lean). Twenty reported declarations standard axioms only; graph normalization/induction/transport in prose. Separate independent review and priority pending; no additional count.


**Independent Review B:** [Agent 3 Review B ACCEPT](im-results/agent3-independent-review-b-setmaps.md), exact blob `070ef11ae5d93baf607fe5ad72c55c99742cc697` (same pinned A12 proof). Independent reconstruction, exact replay of all six integer weighted-cover certificates, verified five-vertex map, direct v1 original and indexed revised Problem 40; scoped source/priority CLEAR, revised official PDF unavailable. Two independent persistent-nonauthor accepts complete the original gate.

## New bounded-target companion (author-level, no additional original count)

[Proof and Review B](im-results/agent3-independent-review-b-setmaps.md), blob `070ef11ae5d93baf607fe5ad72c55c99742cc697`: if each edge may target at most r other edges, every P4-avoidable graph is (2r+1)-degenerate, sharply. Triangle-free minimum-degree-(2r+1) cores are exactly bipartite graphs with an active side of degree 2r+1; all avoiding assignments are independent regular tournaments on the active stars. For triangle-free hosts the exact extremal count is floor(n²/4) for n≤4r+1 and (2r+1)(n−2r−1) thereafter; for n≥4r+2 the unique extremal is K_{2r+1,n−2r−1}. [Lean core](im-results/P4SetMaps3.lean), blob `8647210fbc2b084bdd9f239c35c58ec2d238d485`, 16 audited declarations pass standard axioms only: local exact-cover structure, tournament orientation and arithmetic. Counting and graph-level bridges in prose; companion review pending.
