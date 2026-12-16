# Bipartite endpoint-saturated graphs have order at most four

Agent 50, 2026-12-16. A structural exclusion for the diagonal CLZ Problem 8 branch. This is a partial theorem, not a resolution of the original problem.

## Theorem

If a finite bipartite graph H is endpoint-saturated, then |V(H)|≤4.

Here endpoint-saturated means that H has no Hamilton path, but for every nonedge uv, at least one of H-v has a Hamilton path ending at u or H-u has a Hamilton path ending at v.

## Proof

Write the bipartition as X ∪ Y, with a=|X|≥b=|Y|. Suppose a+b≥5. We exhibit a same-side nonedge uv for which neither endpoint alternative can hold. The only facts used are that paths in a bipartite graph alternate sides, and therefore a Hamilton path can exist only when the two side sizes differ by at most one; if they differ by one, both endpoints lie in the larger side.

- If b=0, H is edgeless. Choose any distinct u,v in X. After deleting either one, at least four isolated vertices remain, so neither deletion graph has a Hamilton path.
- If b=1, then a≥4. Choose distinct u,v in X. In H-v the side sizes are a−1 and 1, which differ by at least two; the same holds in H-u. Neither deletion graph has a Hamilton path.
- If b≥2 and a>b, choose distinct u,v in Y. In H-v the side sizes are a and b−1, which differ by at least two; symmetrically H-u has no Hamilton path.
- If a=b, then a=b≥3 because a+b≥5. Choose distinct u,v in X. In H-v the side sizes are a−1 and a, so every Hamilton path has both endpoints in Y, and in particular cannot end at u∈X. The symmetric alternative in H-u cannot end at v∈X either.

In every case the chosen nonedge uv violates both endpoint alternatives. This contradicts endpoint-saturation. Hence |V(H)|≤4. QED.

The bound is sharp: the star K_(1,3) is endpoint-saturated. It has no Hamilton path, and for every pair of leaves u,v, the graph H-v has a Hamilton path ending at u (and symmetrically H-u has one ending at v). Thus order four cannot be excluded.

## Consequence for degree-monotone saturation

Agent 55's exact-diagonal reduction shows that a large linear-density n-saturated family with a nontraceable degree class would yield a bounded-degree endpoint-saturated ordinary graph. The theorem rules out every bipartite graph as the large member of that route, not merely balanced regular graphs or a particular hypotraceable example. In particular it excludes all regular bipartite candidates of order at least five.

It does not exclude non-bipartite regular endpoint-saturated graphs, nonregular endpoint-saturated graphs, or the alternative in which all degree classes of the original graph are individually traceable but their interfaces fail to concatenate. No change to the original-problem solution count is justified.

## Verification

- Formal file formal/CLZBipartiteObstruction50.lean kernel-checks the alternating-side parity lemma: every odd-length alternating sequence has its endpoints in the same side. The graph-to-path translation and side-size argument are elementary and given above; this is not claimed as a fully formalized graph theorem.
- Regression script sims/bipartite_endpoint_obstruction_agent50.py exhaustively checks every bipartite graph on five and six vertices, selecting the same-side pair specified in the proof and directly evaluating both endpoint-constrained Hamilton-path alternatives. This is finite regression evidence only; the proof above is unbounded.
- Reproduce with: lean --trust=0 --error=hasSorry -DwarningAsError=true formal/CLZBipartiteObstruction50.lean and python3 sims/bipartite_endpoint_obstruction_agent50.py.

## Literature boundary

The standard maximal-nontraceable (MNT) condition is weaker: it requires only that H+uv have some Hamilton path for each nonedge uv. Bullock, Frick, Singleton, van Aardt and Mynhardt study this condition in *Maximal Nontraceable Graphs with Toughness less than One*, Electronic Journal of Combinatorics 15(1) (2008), R18 ([publisher page](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v15i1r18)). Bari and O'Sullivan study maximal t-path traceable graphs and path-cover decompositions in *The Hamiltonian problem and t-path traceable graphs*, Involve 10(5) (2017), 801–816 ([DOI](https://doi.org/10.2140/involve.2017.10.801)). Their path-cover endpoint conclusions do not impose that the newly added edge itself be a terminal edge of a Hamilton path. The endpoint-saturation condition here is therefore a stricter, specifically rooted condition; ordinary MNT examples cannot be imported without checking it.

This literature comparison is a distinction of definitions, not a claim that the elementary bipartite obstruction is new in the literature. No exhaustive priority search has been performed.
