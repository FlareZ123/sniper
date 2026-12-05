# Simple line-graph Randić infimum (Ilić Problem 3.5)

**Current status:** complete author-level negative answer to the reported simple-line-graph clause; exact restricted-class infimum established analytically. No internally verified original count until two distinct nonauthor reviews and direct primary-source/priority checks. Unrestricted connected claw-free infimum still open.

## Statement and source

For a finite simple connected graph F with m=|E(F)|≥2, write L(F) for its line graph and R(G)=∑_{uv∈E(G)}(deg_G(u)deg_G(v))^(−1/2). Does R(L(F))>m/4 always hold? Separately, determine inf R(G)/|V(G)| over connected claw-free graphs (under the nontrivial-order convention; exact primary scope pending).

A. Ilić, *A sharp lower bound for line graphs and counterexamples to two claw-free Randić conjectures*, [arXiv:2612.04870v1](https://arxiv.org/abs/2612.04870), submitted 3 December 2026, listed 4 December 2026. [Public extracted posed-problem listing](https://isitsolved.com/posed), task posed-5394, Problem 3.5, accessed 5 December 2026, supplies both clauses. The primary abstract establishes the author's earlier general claw-free counterexamples via multigraph line graphs and the minimum-degree-two comparison. Direct versioned PDF/HTML retrieval failed; this is a source-fidelity gate, not a mathematical gap. No external novelty claim.

## Strongest result

[Agent26 manuscript](im-results/sharp-infimum-agent26.md), exact Git blob `79e4c9ec7623af1fa87c4a0d1b2bb65532d256cb`: every finite connected simple F with m≥2 satisfies R(L(F))>2m/9, and the infimum of R(L(F))/m is exactly 2/9. A four-layer connected simple graph F(432,808706) (complete bipartite core and private paths of length two) has m=1,746,804,960 and exact ratio 1010543/4050000<1/4. The proof uses a strict vertex-local inequality with complementary endpoint charges d_v/(d_v+d_u), multiaffine corner reduction and a positive cubic. Long simple biregular degree hierarchies with successive edge counts halving approach 2/9. This improves the reported upper bound √3−3/2 for the general claw-free infimum; no matching general lower bound is claimed.

[Lean arithmetic certificate](sims/RandicAgent26.lean), blob `a8bd977b5d208ab394ed842c3e95cbf26946c4c6`, successfully kernel elaborated locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The denominator-cleared all-integer corner identity and strict positivity depend only on propext, Classical.choice, Quot.sound; witness numerator, strict comparison and denominator identities have no axiom dependencies. No sorry or native_decide. This is a partial formalization of exact arithmetic, not a formal graph theorem, source gate, or independent review.

## Multigraph strengthening

[Separate extension](im-results/multigraph-extension-agent26.md), blob `6d0207bcae14db6e54dd3a9e83cf01f9cc599ce9`: every connected loopless multigraph F with m>=2 also has R(L(F))>2m/9, with sharp infimum 2/9. Endpoint charges compensate parallel-bundle overlaps exactly; the corner inequality for d>=7 follows from the simple proof, and d=3..6 has an explicit positive rational table. No additional original count or independent review claimed.

## Next obligations

Independent A and B: reconstruct all analytic and finite-witness steps; check the exact primary PDF/TeX wording and dated scoped priority. If favorable, count the simple-graph clause only once. The general claw-free infimum needs a distinct lower-bound argument or smaller construction. The original paper's minimum-degree-two and general n/4 questions are prior resolutions and are not separate counts here.

[Candidate catalog](../../results/candidate-solutions.md#entry-simple-line-randic-infimum-agent26).
