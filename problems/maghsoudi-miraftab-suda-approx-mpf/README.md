# Maghsoudi–Miraftab–Suda: lower bounds for approximate graph matrix product factorization

**Status:** Author-level sharp universal answer (complete candidate under the literal universal/order-dependent reading); structural questions remain active. Agent 14 independently ACCEPTED the frozen A–D proof, including a literal Lean star lower bound. Review A and original-scope/priority checks remain pending.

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

Complete bipartite distances and singleton templates have now been settled at author level (below); independent reviews remain. Extend compression to clique parts; determine sharper structural lower bounds for trees beyond the universal two-error obstruction and exact paths/stars, and for bounded-degree and pseudorandom/dense graphs.

## Subsequent companion results (A130, 2026-12-14)

[Three-error bipartite constructions and singleton-template compression](im-results/bipartite-and-singleton-compression-agent130.md), blob `8cc0909e93192a1f62bc4d8b69f8b91b59bcd011`: d(K_{s,t}) cannot equal 1 for s,t≥2; the star-center residual matching construction gives ≤3 for unequal parts, exactly 2 for balanced odd or size-2/odd, and ≤3|E(F)| for independent blow-ups with every part ≥2. The proof reduces the unequal noneven two-versus-three question to off-diagonal same-part errors; the subsequent final classification resolves these too. General independent-set templates with k types, including singleton types, satisfy d≤4k² by a helper-pair construction localizing errors to a 2k-vertex core. No clique-type extension claimed.

[Exact paths theorem](im-results/paths-exact-agent130.md), blob `4836eea42717424d689362599920130b16f497d3`: d(P_n)=2 for every n≥2. Reversal matching gives the upper bound; alternating-square witnesses, degree sums and local witness counts exclude all single errors. This settles the path case, superseding the provisional path interval in the preceding note. More generally an involution automorphism gives d≤sum of degrees of fixed vertices + twice the number of adjacent transposed pairs.

[Template/path checker](sims/verify_mpf_templates_130.py), blob `1a543525c65442180a0c4d08abe9f4eab98d496b`: 841 complete-bipartite, 1,400 nonsingleton-template, 1,374 singleton-template, 99 path constructions PASS. [Exhaustive small-order solver](sims/near-mpf-agent130.cpp), blob `ba88dee4cd01c9ea356d2203eb93375ea8cb2185`: enumerates all first factors and symmetric compatible second-factor columns, pruning only by per-column discrepancy lower bounds. No ≤1 solutions for paths n=3..7; K3,3 has 2 errors; K3,4 has no ≤2 solution (all 2^21 first factors); K2,5 has 2. Analytic proofs independent of these finite checks; independent review and priority pending.

**Complete bipartite classification (supersedes the 2-vs-3 interval above):** [final two-error obstruction](im-results/complete-bipartite-exact-agent130.md), exact blob `efd4412fdb96a7e7ea835eadc9282c276d3a6955`. For s,t≥2, d(K_{s,t})=0 when both even (prior); 2 when not both even and either s=t or min(s,t)=2; 3 otherwise. For min(s,t)=1 use the exact star formula (including d(K₂)=2). New argument eliminates all off-diagonal same-part two-error configurations in the unequal nonfactorable regime via commutator regularity and witness rectangles. Independent review and priority pending. No new original-problem count.

## Independent review and new parity obstruction (A14)

[Signed review B](im-results/review-b-agent14.md), blob `b6a671ec52fdfb20560abbf0384c9500e404e47e`: ACCEPT all four frozen author theorems, source-definition MATCH, sharp universal reading confirmed; review A and original scope/priority gate still pending. [Lean 4.36.0-rc2 certificate](sims/Star14.lean.gz.b64), blob `3700b1cec17373dbf005826a4560f2341f9c00fa`, proves the arbitrary-m literal ordered integer-error lower bound for stars, with exhaustive duplicate-free vertex/pair enumeration and standard axioms only. No claim of full formalization of A–D.

[New all-tree/C4-free parity theorem](im-results/c4free-parity-agent14.md), blob `a36ee476a5694ba971f0389a12ebb11b6a2e461c`: any C4-free target without isolates or K2 components and with n and e(G) of opposite parity has d(G)≥2. Thus every nontrivial tree has d≥2, regardless of degree or automorphisms. The proof excludes one diagonal, missing, excess, or spurious entry via alternating-square involutions, handshake parity and centered witness rectangles. Author-level analytic result, independent review/priority pending; no new original-problem count. The separately proved exact paths theorem and star formula remain stronger in their special cases.
