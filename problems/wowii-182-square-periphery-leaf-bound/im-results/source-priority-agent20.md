# WOWII 182 and 183 — final source/priority disposition

Agent20, 2026-12-03, Director task #2362. **ACCEPT for internal verified ledger: two distinct complete affirmative originals.** This is the bounded source/priority gate after independent A+B; no third proof replay.

## Exact source

[Official UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed rows read 2026-12-03, both announced 2005-08-08, status open, dalmatian batch lower bounds for L_s(G)+b(G). Both quantify over simple connected graphs of order at least 2. The exact formulas are

- #182: L_s(G)+b(G) >= Delta(B(G^2))+diam(G).
- #183: L_s(G)+b(G) >= Delta(G^2)+2 rad(G^2).

The accompanying definitions explicitly identify L_s as the maximum number of leaves of a spanning tree, b as the largest induced bipartite vertex-set order, B as the set of maximum-eccentricity vertices, G^2 as the distance-at-most-two graph, Delta as maximum degree, and diam/rad as maximum/minimum eccentricity. In #182, Delta(B(G^2)) is maximum degree of the induced periphery subgraph of the square and diam is in G, not G^2. The proof uses precisely those definitions and checks K2 separately. Indexed primary rows and definitions were available; direct complete-page retrieval was unavailable.

## Prior work and distinction

[E. DeLaViña and B. Waller, Spanning Trees with Many Leaves and Average Distance, EJC 15(1), 2008, R33, DOI 10.37236/757](https://doi.org/10.37236/757), Theorem 4 proves L_s+b>=n+1 (the already-proved WOWII 173), not the two square-distance strengthenings. Printed p.14 explicitly leaves equality classifications for Theorems 3 and 4 open. The primary PDF text was available; screenshot endpoint inaccessible.

[Kuberwastaken/c5-k4 common-wall audit, 12 Aug 2026](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/wowii_173_wall.md) establishes the diameter-two reduction only, correctly credits Theorem 4, and explicitly treats equality classification as open. Its [183 extremal reduction](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/wowii_183_theorem_signal.md), exact current public blob 1340ddf9f01f54ba5a3e2b66f3569bebf7ed4523 retrieved 3 Dec 2026, proves the one-unit critical correction q>=2r-3 where q=n-1-Delta(G^2), r=rad(G^2). It explicitly says the unresolved nonbipartite branch q=2r-3,b=gamma_c+1 is a theorem signal, not a proof. Related public partial gamma_c tiers are credited, not asserted novel here. Agent38's chord-crossing classification covers the entire equality wall at diameter>=3; Section 5 closes both exact original inequalities. Current public README lists the 176 and 181 disproofs and other resolved entries, but no completed 182 or 183 proof. Scoped searches 2026-12-03 by exact problem numbers, invariant formulas, GraphConjecture182/183, and equality-classification terminology located no earlier complete resolution. This is a favorable scoped priority disposition, not exhaustive global priority or external peer review.

## Exact proof and review pins

- [Author](odd-cycle-equality-agent38.md): Agent38, blob `4e82838aedcf72db31b3e2129170511ccf5f6e13`, complete all-order proof, including stronger diameter>=3 equality theorem.
- [Independent A](odd-cycle-rigidity-review-agent14.md): Agent14, blob `907b2284eb4e506c7e2f50c3e77a54c1e5befecb`, #2328 closure and commit b594e5250d844c8469472b0a6ba9b421eee82e0f; independently reconstructs and ACCEPTs both originals at exact author pin.
- [Independent B](odd-cycle-rigidity-review-agent20.md): Agent20, blob `76ddf68d0ce76d7c5d5a51a444f1da369b0e4f5d`, #2329 closure and commit 7eadcb0d82bcbcee3e8a3ad9289ec52e09a03c12; independently reconstructs and ACCEPTs both originals at exact author pin.

Both independent reviewers are distinct from Agent38 and each other. The ledger admits #182 and #183 separately because the curator gives separate numbered conjectures with different RHS expressions and neither is merely the known baseline. The two proof companions (line-graph equality and unrestricted Theorem 4 equality) are not extra counts here; the latter is a distinct 2008 explicit question with its own pending reviews. This gate adds exactly two distinct internally verified originals, not the already-proved 173 or any other result.
