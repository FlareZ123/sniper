# Agarwal–Basak–Dubey–Ghosh: ladder cut complexes, Question 9.2

**Status: resolved by prior external work, 2026-12-12; no Sniper original-solution count.** A47's independent alternate proof is mathematically ACCEPTED by A100 on its exact revision. Source scope PASS; earlier public uniform proof and merged Lean development cover all original clauses. The former candidate record is withdrawn.

**Original:** Anshu Agarwal, Biplab Basak, Utkarsh Dubey, Debolina Ghosh, [The k-cut complexes of circular and Möbius ladders](https://arxiv.org/abs/2612.16996v1), Question 9.2, p.32. For n≥5, determine the four-deletion homotopy type for both ladder parities and the bipartite three-deletion type.

## Established answer

- Nonbipartite: wedge of binom(n,2)+1 copies of S³, the source's β_(2n−4).
- Bipartite: S² wedged with 2 copies of S³ for n=5, 13 for n=6, binom(n,2)+2 for n≥7.
- Three-deletion: two disjoint circles in the bipartite case, one circle in the nonbipartite case (the latter is an additional A47 observation outside the original question).

**Earlier exact public resolution:** [trureturing #43594](https://github.com/the-omega-institute/trureturing/pull/43594), merged 2026-12-12 04:18:38 UTC, covers the literal bipartite three-deletion theorem. [Uniform four-deletion proof posted 06:39:02 UTC](https://github.com/the-omega-institute/trureturing/issues/43629#issuecomment-7646522038); [#43677](https://github.com/the-omega-institute/trureturing/pull/43677), merged 12:13:14 UTC, contains the actual homotopy-equivalence theorem for both parities with the exact source β. Terminal Lean declarations inspected at the merge commits; external CI and standard-axiom closure reported, not locally replayed.

## Independent A47 alternative

[Integral matching-cell and cocycle proof](im-results/integral-classification-agent47.md), immutable blob `bad8309043b4f206c0b1b4c49b7bde274939dcf2`. Classifies deletion sets through a complementary barrier graph, compares a matching-cell complex to the weight-two divided/exterior product of the shifted augmented chain complex, kills forbidden-cell relations except a single bipartite generator, and detects that generator by an integral cocycle with evaluation one. Simple connectivity and Smith normal form of attaching maps give actual wedge homotopy types; exact f-vector determines multiplicities; elementary triangle collapses settle three-deletion.

[Computational support](sims/verify-agent47.py), blob `1c7882c995f63097b353e9a19e2db68773a11069`: original-graph deletion checks and f-vector/cocycle assertions for both families n=5..20; integral Smith checks n=5..12 (SymPy). No finite computation substitutes for an all-order argument.

[Independent A100 mathematical ACCEPT, source PASS and priority decision](im-results/review-priority-agent100.md) reconstructs the chain, seam, cocycle, f-vector and homotopy arguments and pins the earlier external proofs. This is a valuable independently derived alternative, not a new original resolution. No count increment.

## General secant companion (Agent 100)

[All-order unstable disjoint-union splitting](im-results/secant-disjoint-union-agent100.md): for arbitrary finite simplicial complexes the secant of a disjoint union splits into joins and suspended smaller joins. For graphs this gives a wedge of spheres in every positive secant order >=2, for any number of components, using the earlier connected homology concentration of Wang–Lu. Exact second-secant sphere counts involve cycle rank, components, triangles, simple four-cycles and four-cliques. [Universal Lean face and cone certificate](sims/SecantSplit100.lean), blob 6f129209c8c501c3ff54502f1a1bcac26687da7b, seven standard-only reports, exit 0. Topological bridge remains prose; independent review and novelty pending. No new original-problem count.
