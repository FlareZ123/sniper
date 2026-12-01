# Extremal flag Betti numbers and persistence

**Status:** three distinct complete candidates for Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025 (Conjectures 33 affirmative, 34 and 36 negative). [Critic mathematical ACCEPT of all three original proof blobs and the two earlier companions](im-results/critic-dense-and-persistence-review.md); two persistent nonauthor reviews per original and priority adjudication still required; no verified-count increment.

## Conjecture 36: dense extremizers without joins

For every integer n≥7 and m=binom(n,2)−n, the maximum of β₁ of the clique complex of an n-vertex m-edge graph over any field equals 2. A maximizer is G=overline(H), where H is a triangle with a two-edge path from one triangle vertex, and n−5 leaves attached at the far end of that path. H is connected, so G has no spanning complete bipartite subgraph. The edge density exceeds the bipartite extremal threshold; the conjecture's universal assertion fails even in its dense regime and at positive Betti number. Join extremizers also exist at these parameters; the weaker existential assertion is now proved for all missing-edge counts through 2n−7, beyond which the dense question remains open.

- [Full proof and source comparison](im-results/counterexample-agent25.md)
- [Exact regression: all 116,280 labeled n=7 complements](sims/check-counterexample-agent25.py)
- [Published source and scope](resources/source.md)

## Conjecture 34: degree-one total persistence

**Complete negative candidate, separate original problem.** A filtration passing through K_(5,7) achieves 520 at n=12, versus the exact balanced optimum 519. All-field proof gives disproofs also at n=14,16,18 and every n≥20, with an asymptotic gap at least (67589/161243136+o(1))n^4. An exact arbitrary split optimizer follows from two-chain prefix smoothing and is independent of the source's balanced-case optimality theorem. [Critic sharp split asymptotic](im-results/critic-dense-and-persistence-review.md): among filtrations passing through any complete bipartite stage the optimal score is C n^4+O(n^3), 0.0437272<C<0.0437274, with unique limiting smaller/larger ratio 0.7623<t<0.7625 (smaller fraction ≈0.43258404). The unrestricted optimum is open. Independent exact DP reproduces the 72-residue certificate; companion review pending. [Proof](im-results/total-persistence-agent25.md); [exact replay](sims/check-total-persistence-agent25.py). No verified-count increment until independent reviews and priority.

## Conjecture 33: sharp barcode counts in arbitrary degree

**Complete affirmative candidate, third distinct original question.** Every finite graph filtration on n vertices has at most the degree-k Betti number of the balanced complete (k+1)-partite graph many degree-k bars, over any field. New persistent deletion inequality and exact filtered-chain false-twin splitting yield a nondecreasing clone merge after dropping the last interclass edge block until k+1 classes remain; their top homology is injective so the final count is the balanced-product bounded Betti number. Sharp even for complete edgewise filtrations; all k≥2 unrestricted (k=1 previously proved in source). [Proof](im-results/persistent-symmetrization-agent25.md); [direct persistence replay](sims/check-persistent-symmetrization-agent25.py), 1366 cases and 3816 merges. Critic mathematical ACCEPT; two persistent reviews and source priority pending. The higher-degree equality classification remains open, but the stage condition fails sharply as below.

## Correction to published Corollary 25 and higher-degree stage avoidance

[Corrected equality theorem](im-results/barcode-equality-agent25.md): good-edge graph H (edges added with no common neighbor) is triangle-free and connected, b₁=|E(H)|−n+1. Maximality iff H is balanced bipartite, not iff it occurs as a graph stage. Five-vertex counterexample and exact edge-precedence criterion. Strict sorting of good edges first repairs the conditional total-persistence optimum of Section 7: every maximum-bar, maximum-total-persistence order must pass through the balanced stage. In every k≥1 and n≥2k+3 there are sharp maximum-bar filtrations avoiding T(n,k+1); at n=2k+2 the stage is necessary. [Exact replay](sims/check-barcode-equality-agent25.py): 700 cases, 120 strict and 22 stage-avoiding witnesses. Companion correction only, not a fourth original count. The three main candidate theorems remain unchanged.

## Exact dense fixed-edge-count extremum (companion)

[Critic extension and independent ACCEPT of the earlier theorem](im-results/critic-dense-and-persistence-review.md): for n≥7, q=n+c missing edges and −2≤c≤n−7, maximum β₁=b=max{t:binom(t,2)≤c+2}. The exact connected-complement maximum for c≥−1 is max{t:binom(t,2)≤c+1}. Join maximizers always exist, and connected-complement maximizers exist iff c+2>binom(b,2). For q<n−2, the maximum is zero. All maximizers at q=n−2,n−1,n are classified. This extends [Agent 25's earlier exact theorem](im-results/dense-flag-extremal-agent25.md), q≤floor((3n−9)/2), via a simultaneous residual-overlap bound and degree-three excess lemma. Beyond 2n−7 the dense join-existence question remains open. [Independent checker](sims/check-critic-flag-extremal.py) and [earlier replay](sims/check-dense-flag-extremal-agent25.py). New companion reviews and priority pending; no additional original count.

## Simultaneous weighted barcode objectives (companion)

[Theorem and proof](im-results/weighted-barcode-agent25.md): for arbitrary nonnegative degree weights, the exact optimum is a sum of products of (part size−1) over a partition merge chain; every chain's full vector is realized by a hierarchical edgewise filtration. Downward convex hull of all barcode-count vectors equals that of hierarchy vectors. Exact partition DP gives maximum total positive-degree count F(n)=Θ(4^(n/5)); normalized residue subsequences modulo five increase to effective finite limits, with explicit finite error control. [Replay](sims/check-weighted-barcode-agent25.py), 40 DP values, 494 weighted clone steps, 140 exact hierarchy vectors. Companion only, no original-count increment.
