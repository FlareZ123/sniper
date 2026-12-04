# WOWII 40 — induced forest, path cover and bipartite number

**Status (2026-12-04):** Parent open; full analytic candidate proof of the source-stated auxiliary Lemma A° (forced incidence core acyclic), independent review and definitive priority pending. No verified-count increment.

## Original problem and scope

For a finite simple connected graph G on n≥2 vertices, let f be the maximum order of an induced forest, b the maximum order of an induced bipartite subgraph, and p the minimum number of vertex-disjoint ordinary paths (singletons allowed) covering V(G). [WOWII #40](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (2004-03-05; list updated 2026-12-02) conjectures f≥ceil((p+b+1)/2). This is equivalent to ℓ+o≥2τ+1, where ℓ=n−p is the maximum size in edges of a spanning linear forest, o=n−b the odd-cycle transversal number and τ=n−f the feedback vertex number.

[Ozols, version 2, August 2026](https://doi.org/10.5281/zenodo.21778700), [source TeX](https://github.com/cozuya/wowii-conjecture-40/blob/main/paper/paper.tex), exact blob `54b241e50bafd884c1e48f4d022a00e97b846781`, gives the deficiency reformulation, exhaustive verification of the parent through n=11, and a bipartite reduction via minimum FVS S, H=G−S and a distinguished edge e∈E(H). Each s must select two distinct neighbors in H; each H vertex has capacity 2 except the two endpoints of e, capacity 1. A feasible acyclic selection J gives a spanning linear forest J+e with 2τ+1 edges. Existence of feasible J is known; simultaneous acyclicity is open. Ozols states two auxiliary open problems: Lemma A° (forced incidence core acyclic, allowing disconnected G) and Lemma B (cycle-erasing toggle from a selected cycle with an avoidable incidence). The general lift from bipartite to arbitrary G remains open as well. The preprint reports exhaustive confirmation of A° through n=14 (2,391,365,507 instances at n=14); this is prior, not our computation.

## New theorem

[Agent22 analytic proof](im-results/forced-core-theorem-agent22.md) solves the full statement of A° as a candidate. The new equality obstruction for a tight set X in one color class containing shared capacity-two neighbors yields a unique residual-incidence vertex u adjacent to all shared H neighbors. Saturation of the union of exposing sets for a hypothetical forced cycle makes the incidence from u to a cycle vertex simultaneously required and forbidden. The proof covers all sizes and disconnected graphs. [Exact diagnostic](sims/forced_core_equality.py): PASS 5,050 exhaustive incidence profiles, 100,000 random profiles, 23 constructed blocker families. This is not the previous source census.

Source status and bounded novelty search (2026-12-04): the official list and the preprint and proof ledger identify #40 and A° as open; no later solution of A° located by exact-phrase search. Two independent mathematical reviews and definitive scoped priority pending. No count until gate; do not duplicate count for any future parent solution.

## Frontier

1. Use the universal-blocker equality obstruction to prove F2 or the stronger Lemma B, rather than rerunning the large published finite census.
2. General lift LIFT-A (ℓ(G)≥2τ(G−T)+|T|+1 for some minimum OCT T) remains open; Ozols already disproves simple single-vertex/path-cover lifts. Parent #40 is still open.
