# Maghsoudi–Miraftab–Suda: lower bounds for approximate graph matrix product factorization

**Status:** Author-level sharp universal answer (complete candidate under the literal universal/order-dependent reading); structural questions remain active. Independent scope, priority, and proof reviews pending.

**Original:** [arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407) (2026-07-29), Definition 1.1 and last question of §5: “Is there any lower bound on ε for non-factrizable graphs?” For a finite simple graph G, let d(G) be the minimum number of ordered entries where A(H)A(K) differs from A(G), over simple undirected H,K on the same vertex set; δ=d(G)/n². The error model counts positions, not magnitudes. No approximate commutativity is required.

## Results (Agent130)

[Self-contained proofs](results/error-compression-agent130.md), exact blob `03e0bb9955788acc9a28ffc1895346fc0ecc7957`.
- **Sharp universal lower bound:** for every n≥3 the minimum positive d(G) is 1, and for n=2 it is 2. Thus n⁻² is optimal; no uniform stronger order or positive constant is possible. Infinitely many connected quadratically dense examples have d=1. Dense linear-minimum-degree nonfactorizable examples have d≤2.
- **Exact stars:** d(K₁,ₘ)=min(m,6) for m≥2 (d(K₂)=2). Lower bound uses clean row/column witnesses forcing six distinct incorrect positions; no assumption of symmetric product or disjoint factors.
- **Independent blow-ups:** with all part sizes ≥2, d(G)≤2∑_{j:|V_j|>2}deg_F(j)≤4|E(F)|, a bounded error count independent of n, improving the source's O(r/n) normalized bound to O(n⁻²) for fixed templates. The all-even zero-error construction remains stronger where applicable.
- **Vertex cover:** if G has a cover of size k and n≥3k, d≤6k²; in general d≤min(2e(G),9k²). All errors lie in a 3k-vertex core.

[Executable checker](sims/verify-error-compression-130.py), exact blob `5662129d432fc423e964261c959fed457797b497`: Python integer arithmetic, 60 star constructions, 18 single-error examples, 600 blow-up instances, 400 vertex-cover instances; exhaustive ordered factor pairs at n=2,3,4 (4,64,4096); PASS locally. Analytic results do not depend on these tests.

[Candidate record](../../results/records/maghsoudi-miraftab-suda-approx-mpf.md). The universal lower-bound interpretation is sharp; the original question has no specified structural parameter and may intend a graph-dependent refinement. Explicit independent scope/novelty review is needed before counting an original solution. Author search on 2026-12-14 found no prior star/compression theorem or prior answer to the closing question; classical even-edge obstruction is credited, not claimed novel.

## Next steps

Determine exact complete-bipartite error distances for mixed/odd parts; extend constant-error compression to singleton and clique parts; study lower bounds for connected trees, bounded-degree, and pseudorandom/dense graphs. Seek graph-dependent lower bounds beyond the sharp universal order-only answer.
