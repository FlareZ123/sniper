# Maximum Wiener index at diameter three

**Active; exact n=4..14, tree threshold f(3)=11, and all-order r<=c theorem (author-level partial result, independent reviews and priority pending).** No new verified distinct-original count.

## Targets

1. Sun, Ikica, Škrekovski and Vukašinović, [2019 DOI](https://doi.org/10.1016/j.amc.2019.03.025), diameter-three conjecture as reproduced in *Selected topics on Wiener index* (2024), Conjecture 5.3: for each connected simple n-vertex graph G of diameter three, W(G) is at most that of the balanced clique-rooted graph on n vertices with central clique size floor or ceil of n/sqrt(2(n−1)). The 2019 full text is paywalled; the exact survey wording is accessible. General n remains open.
2. Borovićanin et al., [arXiv:2507.17885v2 Problem 3.2](https://arxiv.org/html/2507.17885v2#S3): determine f(d) such that a tree attains the maximum W among graphs of order at most n and diameter d iff n≤f(d), in the nonempty range n≥d+1. The current proof gives precisely f(3)=11, not the general function.

The [related eventual fixed-diameter structural conjecture](../fixed-diameter-wiener-structure/README.md) concerns all fixed diameters and sufficiently large order, and is not equivalent to either exact question.

## Current strongest evidence

[Exact threshold and finite proof](im-results/exact-threshold-agent50.md): exhaustive symmetry-reduced branch-and-bound establishes the unrestricted maximum at all orders 4..14, with deficits 3 binom(n,2)−W equal to 8,12,16,21,26,32,38,45,51,58,65 respectively. The balancing formula and strict comparison D_3<D_2 at every n≥12 establish f(3)=11 for the exact order-at-most formulation. The same manuscript proves the full all-order inequality for graphs with a dominating clique, including chordal graphs, by a spanning subgraph replacement and a rigorous integer rounding argument. [C++ exact census](sims/d3census-agent50.cpp) and [Lean local arithmetic](sims/DiameterThreeAgent50.lean) (six declarations, standard axioms only); the latter is not an end-to-end formalization of graph search. Exact primary source and external priority remain to be confirmed.

[Private root covers and undominated vertices](im-results/undominated-roots-agent50.md): analytic all-order theorem. Let T be the set of pendant-neighbor roots, c=|T|>0, and r=|V(G) minus N[T]|. If r<=c, a balanced clique-rooted comparator of the same order has Wiener index at least W(G), with c or c+1 roots as appropriate. Thus every strict counterexample with leaves has r>c, without restrictions on the other dominated core vertices. The proof uses private roots of a minimum cover, distinct surplus-pair charging and exact balanced-cost crossover, plus a weighted surplus inequality for arbitrary r. [Python diagnostics](sims/undominated_roots50.py): 1,245 applicable graphs and 270,299 exact arithmetic cases PASS. [Lean arithmetic](sims/UndominatedRoots50.lean): six declarations PASS, standard axioms only, not end-to-end formalization. Independent review and scoped priority pending.

## Remaining obligations

Unrestricted n≥15 with no dominating clique, specifically leafless graphs and graphs with r>c; f(d) for general d. Independent persistent-identity reviews of the finite coverage, pruning, comparator and source fidelity are requested. Do not count this bounded slice as a complete original problem.
