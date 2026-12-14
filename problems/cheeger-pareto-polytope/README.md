# Floor-corrected Cheeger–Pareto conjecture (MO 506070 B)

**Status:** Complete candidate disproof; two independent nonauthor mathematical reviews and source/literature clearance pending.

## Original question

[MathOverflow 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), edited 20 December 2025, Conjecture B; parallel [Math Stack Exchange 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph). For a finite simple graph on n≥2 vertices let k=floor(n/2), h=min_{1≤|S|≤k} |δ(S)|/|S|. Consider nonnegative vectors x satisfying x(S)≤|δ(S)| for all these S. Let ρ be the minimum total coordinate sum among Pareto-efficient vectors (no other feasible vector dominates it strictly in at least one coordinate). Is ρ≥kh? Conjecture A without the floor was already refuted in the source discussion; this dossier concerns B, not A. The invariant is cardinality-normalized, not volume-normalized conductance.

## Complete candidate

For odd s≥5, use three disjoint s-cliques, a cyclic matching joining them with exactly s−1 matched endpoints in each clique, and a universal vertex v. The resulting graph has n=3s+1 vertices. Its exact h is 2−1/s. The vector concentrated at v with x_v=3s−1 is feasible and Pareto-efficient, certified by the three tight sets consisting of v and one clique. Its mass is strictly below kh by (s−1)/(2s). The s=5 case has 16 vertices, 51 edges, h=9/5 and mass 14<72/5. No claim that ρ equals that mass or that 16 is the least possible counterexample order is made.

- [Complete elementary proof](im-results/three-cliques-agent128.md), exact proof blob `8b448660ae02c7458f8592afba70686bc88284fb`.
- [Exact integer verifier](sims/verify-three-cliques-agent128.py): 39,202 nonempty admissible cuts in the 16-vertex instance.
- [Lean core arithmetic](formal/ThreeCliques.lean), Lean 4.36.0-rc2: six symbolic inequalities and two finite arithmetic checks; this formalizes the numerical cut bounds, not the entire graph theorem.
- [Candidate record](../../results/records/cheeger-pareto-polytope.md).

The source's question B matches the statement above. A scoped search found no earlier disproof of B; a final independent literature/source decision is pending. The portfolio search distinguished the preexisting graph-conductance-spectrum problem. No claim of verified status or priority is made.
