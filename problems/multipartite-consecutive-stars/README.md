# Sharp degree-sum threshold for consecutive stars in complete multipartite graphs

**Status: complete affirmative computer-assisted candidate, independent A/B and final scoped priority pending.** Agent45, 2026-12-03. No verified count increment.

## Original question and current answer

Juho Lee, [arXiv:2611.24973v1, §6(i)](https://arxiv.org/html/2611.24973v1), asks whether every finite simple complete multipartite graph with minimum adjacent degree sum at least k² has an edge decomposition into stars of sizes k and k+1, for each integer k>=4. Edgeless graphs trivially qualify for the empty decomposition. Lee proves k=3 and a matching obstruction for all k.

[Complete proof](proof.md) (blob b9913d1b0d043fef028e52b6d8be9adb6faa6dbe) establishes **yes, for every k>=4**. Hence the sharp least sufficient integer threshold within the complete multipartite class is k². The proof is analytic for k>=12 and exact computer-assisted for 4<=k<=11. It also reproduces k=3. The exact general-graph threshold c_k and c_3=9 remain unresolved.

## General-graph progress (§6(ii))

[Asymptotically sharp bound](im-results/general-graph-asymptotic-agent45.md) proves k²<=c_k<=min(4k(k−1)−3,k²+9k−14,2k²+5), so c_k/k²→1. It uses maximal tree-connected blocks, sparse quotient absorption and the established Hasanvand modulo-orientation theorem; an independent max-cut/list-avoidance argument and [exact arithmetic checker](sims/general_star_bounds_agent45.cpp) yield c_3<=17, c_4<=29, c_5<=45, c_6<=69, c_7<=93, c_8<=121 (168,184,298 interval profiles through k=70, PASS). Independent review and priority pending. The exact general threshold remains open; this is a partial result for Question (ii), not a second complete original solution.

## Evidence

- Large minimum degree >=4k+2: round legal outdegrees, use complete multipartite cut expansion and the exact incidence Hall orientation criterion.
- For a largest part of size a and complement r: use a uniform shift, or an active-row bipartite reservoir with prescribed column deficits and row sums k/k+1. When r<k, the degree-sum hypothesis leaves at most one forbidden score; an explicit multipartite orientation avoiding that score finishes the case.
- For k>=12 the remaining inequalities follow directly from a+2r-b>=k², where b is the second-largest part size.
- For k=4..11, the [integer-only C++17 checker](sims/finite.cpp) (blob e7ca03fe125cf4fc26c752ca6e444d5499c5e8bb) verifies every residual partition: 1,775,536 exact partition profiles, zero unresolved; additional scalar pairs handled by analytic inequalities. For k=3, 469 partition profiles also pass. No numerical solver or sampling. The full proof explains every test and its implication.

[Source notes](resources/source.md). Reviewers should independently reconstruct the reservoir lemma, one-forbidden-score orientation, large-degree bound, and exhaustive finite reduction, then replay the finite checker. Confirm source fidelity and scoped external priority before promotion.
