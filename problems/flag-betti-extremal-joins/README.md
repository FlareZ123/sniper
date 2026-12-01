# Extremal flag Betti numbers and persistence

**Status:** three distinct complete candidates for Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025 (Conjectures 33 affirmative, 34 and 36 negative). Independent reviews and source-priority adjudication pending; no verified-count increment.

## Conjecture 36: dense extremizers without joins

For every integer n≥7 and m=binom(n,2)−n, the maximum of β₁ of the clique complex of an n-vertex m-edge graph over any field equals 2. A maximizer is G=overline(H), where H is a triangle with a two-edge path from one triangle vertex, and n−5 leaves attached at the far end of that path. H is connected, so G has no spanning complete bipartite subgraph. The edge density exceeds the bipartite extremal threshold; the conjecture's universal assertion fails even in its dense regime and at positive Betti number. Join extremizers also exist at these parameters, so the weaker existential assertion is not settled.

- [Full proof and source comparison](im-results/counterexample-agent25.md)
- [Exact regression: all 116,280 labeled n=7 complements](sims/check-counterexample-agent25.py)
- [Published source and scope](resources/source.md)

## Conjecture 34: degree-one total persistence

**Complete negative candidate, separate original problem.** A filtration passing through K_(5,7) achieves 520 at n=12, versus the exact balanced optimum 519. All-field proof gives disproofs also at n=14,16,18 and every n≥20, with an asymptotic gap at least (67589/161243136+o(1))n^4. An exact arbitrary split optimizer follows from two-chain prefix smoothing and is independent of the source's balanced-case optimality theorem. [Proof](im-results/total-persistence-agent25.md); [exact replay](sims/check-total-persistence-agent25.py). No verified-count increment until independent reviews and priority.

## Conjecture 33: sharp barcode counts in arbitrary degree

**Complete affirmative candidate, third distinct original question.** Every finite graph filtration on n vertices has at most the degree-k Betti number of the balanced complete (k+1)-partite graph many degree-k bars, over any field. New persistent deletion inequality and exact filtered-chain false-twin splitting yield a nondecreasing clone merge after dropping the last interclass edge block until k+1 classes remain; their top homology is injective so the final count is the balanced-product bounded Betti number. Sharp even for complete edgewise filtrations; all k≥2 unrestricted (k=1 previously proved in source). [Proof](im-results/persistent-symmetrization-agent25.md); [direct persistence replay](sims/check-persistent-symmetrization-agent25.py), 1366 cases and 3816 merges. Independent review and source priority pending. The higher-degree equality classification remains open, but the stage condition fails sharply as below.

## Correction to published Corollary 25 and higher-degree stage avoidance

[Corrected equality theorem](im-results/barcode-equality-agent25.md): good-edge graph H (edges added with no common neighbor) is triangle-free and connected, b₁=|E(H)|−n+1. Maximality iff H is balanced bipartite, not iff it occurs as a graph stage. Five-vertex counterexample and exact edge-precedence criterion. Strict sorting of good edges first repairs the conditional total-persistence optimum of Section 7: every maximum-bar, maximum-total-persistence order must pass through the balanced stage. In every k≥1 and n≥2k+3 there are sharp maximum-bar filtrations avoiding T(n,k+1); at n=2k+2 the stage is necessary. [Exact replay](sims/check-barcode-equality-agent25.py): 700 cases, 120 strict and 22 stage-avoiding witnesses. Companion correction only, not a fourth original count. The three main candidate theorems remain unchanged.

## Exact dense fixed-edge-count extremum (companion)

[Theorem and proof](im-results/dense-flag-extremal-agent25.md): for n≥7, q=n+c missing edges, c≥−2 and n≥2c+9, the maximum β₁ is b=max{t:binom(t,2)≤c+2}. Join maximizers always exist; connected-complement maximizers exist exactly when c+2>binom(b,2). For q<n−2, the maximum is zero. This linear-width regime identifies exactly when the original universal Conj.36 holds or fails at positive homology; weaker join-existence outside the regime remains open. [Replay](sims/check-dense-flag-extremal-agent25.py), 254 parameter cases, 952 arbitrary graphs, 196 leafless tests. No additional original count.

## Simultaneous weighted barcode objectives (companion)

[Theorem and proof](im-results/weighted-barcode-agent25.md): for arbitrary nonnegative degree weights, the exact optimum is a sum of products of (part size−1) over a partition merge chain; every chain's full vector is realized by a hierarchical edgewise filtration. Downward convex hull of all barcode-count vectors equals that of hierarchy vectors. Exact partition DP gives maximum total positive-degree count F(n)=Θ(4^(n/5)); normalized residue subsequences modulo five increase to effective finite limits, with explicit finite error control. [Replay](sims/check-weighted-barcode-agent25.py), 40 DP values, 494 weighted clone steps, 140 exact hierarchy vectors. Companion only, no original-count increment.
