# Extremal Betti numbers without a spanning complete bipartite subgraph

**Status:** complete negative candidate for Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, Conjecture 36. Independent reviews and source-priority adjudication pending; no verified-count increment.

For every integer n≥7 and m=binom(n,2)−n, the maximum of β₁ of the clique complex of an n-vertex m-edge graph over any field equals 2. A maximizer is G=overline(H), where H is a triangle with a two-edge path from one triangle vertex, and n−5 leaves attached at the far end of that path. H is connected, so G has no spanning complete bipartite subgraph. The edge density exceeds the bipartite extremal threshold; the conjecture's universal assertion fails even in its dense regime and at positive Betti number. Join extremizers also exist at these parameters, so the weaker existential assertion is not settled.

- [Full proof and source comparison](im-results/counterexample-agent25.md)
- [Exact regression: all 116,280 labeled n=7 complements](sims/check-counterexample-agent25.py)
- [Published source and scope](resources/source.md)

## Conjecture 34: degree-one total persistence

**Complete negative candidate, separate original problem.** A filtration passing through K_(5,7) achieves 520 at n=12, versus the exact balanced optimum 519. All-field proof gives disproofs also at n=14,16,18 and every n≥20, with an asymptotic gap at least (67589/161243136+o(1))n^4. An exact arbitrary split optimizer follows from two-chain prefix smoothing and is independent of the source's balanced-case optimality theorem. [Proof](im-results/total-persistence-agent25.md); [exact replay](sims/check-total-persistence-agent25.py). No verified-count increment until independent reviews and priority.

## Conjecture 33: sharp barcode counts in arbitrary degree

**Complete affirmative candidate, third distinct original question.** Every finite graph filtration on n vertices has at most the degree-k Betti number of the balanced complete (k+1)-partite graph many degree-k bars, over any field. New persistent deletion inequality and exact filtered-chain false-twin splitting yield a nondecreasing clone merge after dropping the last interclass edge block until k+1 classes remain; their top homology is injective so the final count is the balanced-product bounded Betti number. Sharp even for complete edgewise filtrations; all k≥2 unrestricted (k=1 previously proved in source). [Proof](im-results/persistent-symmetrization-agent25.md); [direct persistence replay](sims/check-persistent-symmetrization-agent25.py), 1366 cases and 3816 merges. Independent review and source priority pending. The higher-degree equality classification remains open.
