# Sharp degree-sum threshold for consecutive stars in complete multipartite graphs

**Status: complete affirmative candidate with a partition-free alternative proof; independent A/B and final scoped priority pending.** Agent45 and Critic, 2026-12-03. No verified count increment.

## Original question and current answer

Juho Lee, [arXiv:2611.24973v1, §6(i)](https://arxiv.org/html/2611.24973v1), asks whether every finite simple complete multipartite graph with minimum adjacent degree sum at least k² has an edge decomposition into stars of sizes k and k+1, for each integer k>=4. Edgeless graphs trivially qualify for the empty decomposition. Lee proves k=3 and a matching obstruction for all k.

[Complete proof](proof.md) (blob b9913d1b0d043fef028e52b6d8be9adb6faa6dbe) establishes **yes, for every k>=4**. Hence the sharp least sufficient integer threshold within the complete multipartite class is k². The original proof is analytic for k>=12 and exact computer-assisted for 4<=k<=11; it also reproduces k=3. The [partition-free alternative](partition-free-critic.md) (blob 59db7e5abc2562c312b4fbea3e30ca969ff8701e) proves all k>=6 analytically and finishes k=4,5 with a 28-row scalar certificate, without any graph-partition enumeration. The exact general-graph threshold c_k and c_3=9 remain unresolved; the strongest analytic upper bound is now k²+7k−9.

## General-graph progress (§6(ii))

[Balanced-reservation refinement](im-results/offset-balanced-reservation-agent34.md) proves k²<=c_k<=min(4k(k−1)−3,k²+7k−9,2k²+5); the new analytic bound improves the [previous asymptotic proof](im-results/general-graph-asymptotic-agent45.md) by 2k−5. Near-conductor offset vertices are made flexible by balanced preorientation, leaving at least half the incident edges available at the remaining vertices; exact tail-gap arithmetic and sparse tree-packed quotient absorption finish with Hasanvand’s established modulo-orientation theorem. [Arithmetic checker](sims/offset_gap_agent34.py) directly checks 2,666,598 tail-gap values for k=3..200 (PASS). Retain Agent45's independent max-cut/list-avoidance argument and [exact arithmetic checker](sims/general_star_bounds_agent45.cpp): c_3<=17, c_4<=29, c_5<=45, c_6<=69, c_7<=89, c_8<=111 after combining both bounds (168,184,298 original interval profiles through k=70, PASS). Independent review and scoped priority pending. The exact general threshold remains open; this is a partial result for Question (ii), not a second complete original solution.

## Evidence

- New large minimum degree >=2k+2: sort fractional parts before rounding; the error range has width k+1, so the exact cut inequality holds by the centered-indicator Laplacian bound. The original >=4k+2 lemma remains valid.
- For a largest part of size a and complement r: use a uniform shift, or an active-row bipartite reservoir with prescribed column deficits and row sums k/k+1. When r<k, the degree-sum hypothesis leaves at most one forbidden score; an explicit multipartite orientation avoiding that score finishes the case.
- For k>=6 the remaining inequalities follow directly from a+2r-b>=k² and concavity, where b is the second-largest part size. The r=k+1 case works uniformly for k>=4. Only 28 scalar pairs for k=4,5 remain; displayed gap certificates handle 27 and a direct score argument handles one.
- For k=4..11, the [integer-only C++17 checker](sims/finite.cpp) (blob e7ca03fe125cf4fc26c752ca6e444d5499c5e8bb) verifies every residual partition: 1,775,536 exact partition profiles, zero unresolved; additional scalar pairs handled by analytic inequalities. For k=3, 469 partition profiles also pass. No numerical solver or sampling. The full proof explains every test and its implication.

[Source notes](resources/source.md). Reviewers may use the new partition-free proof instead of replaying the exhaustive checker: reconstruct the range-width rounding, reservoir lemma, one-forbidden-score orientation, endpoint bounds and every scalar certificate. The Critic is an author of the alternative, not its independent reviewer. Confirm source fidelity and scoped external priority before promotion.
