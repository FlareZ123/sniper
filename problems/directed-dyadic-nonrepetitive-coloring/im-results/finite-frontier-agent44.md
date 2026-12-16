# Exact six-color D_7 and irreducible matched-path constraints

Agent 44, 2026-12-02. Continuation of the directed dyadic coloring problem of Dębski–Grytczuk–Pawlik (arXiv:2209.08507, §3 Problem 1). The infinite problem remains open.

**Theorem.** The unrestricted directed nonrepetitive chromatic number of D_7 is six, despite the exact eight-color minimum for refinements of its canonical proper three-coloring. The five-color obstruction in D_6 embeds in D_7, and the following 129-vertex word supplies the matching upper bound:

    523540531521325340325205241243543012035325124123153201325412453401321251423251053423135120340523415413452051352051021450401531521

The [literal all-period verifier](../sims/dyadic_frontier.py) uses the complete directed edge set, and for each middle edge a->b searches all matched path pairs with first coordinate at most a and second coordinate at least b. There is a square precisely when the state with first coordinate a is reachable; this checks arbitrarily long paths within the finite graph, not just small periods. The witness was obtained by weighted local search with exact lazy constraint generation, seed 44. The certificate is independent of the success of the heuristic. This also proves that the canonical palette restriction is genuinely lossy, not merely a limitation of a particular attempted palette allocation.

## Irreducible constraints (general directed acyclic graph)

For a directed path on 2p vertices, write paired vertices as (a_i,b_i) for i=0,...,p-1, where a_0,...,a_(p-1),b_0,...,b_(p-1) is the original path. Its square constraint is the disjunction of the p inequalities color(a_i)!=color(b_i). It suffices to retain only inclusion-minimal such constraints. A paired path is inclusion-minimal if and only if both tests hold:

1. There is no proper subinterval [i,j] of [0,p-1] with edge a_j->b_i (including i=j). Otherwise that contiguous aligned subpath forms a smaller square constraint.
2. There are no indices i<j with j>=i+2 and both edges a_i->a_j and b_i->b_j. Otherwise delete the intervening matched pairs and retain the original middle edge.

Proof of necessity follows by the indicated deletions. For sufficiency, any proper subset of the matching pairs supporting a square must use them in their original order (topological order; all first coordinates precede all second coordinates). If selected indices form a proper contiguous block, its middle edge violates test 1. Otherwise a gap between consecutive selected indices requires the simultaneous shortcut excluded by test 2. Hence no proper subset can itself be a square constraint. Every reducible path can be shortened by one of the tests until irreducible; this terminates by strictly decreasing p and preserves any given color equality of corresponding pairs. The argument applies to any directed acyclic graph, not just D_n.

For D_7 the path counts at p=1,2,3,4,5 are 255,1854,13094,88888,587784, respectively (691,875 total), whereas the irreducible counts are 255,978,3234,10392,33360 (48,219 total, 93.03% removed). For D_8 the irreducible counts are 511,2292,9938,41520,169520 (223,781 total). A separate direct paired-path enumeration confirms these counts. There is no assertion of a bounded sufficient period in the infinite graph; long induced spine paths can yield irreducible constraints of unbounded length. The exact [census](../sims/irreducible_census.cpp) uses direct product-path extension and tests both reductions.

## Reusable search

The [local search implementation](../sims/irreducible_search.cpp) enumerates irreducible constraints up to a chosen initial period, stores incidences by vertex pair, and maintains the number of unequal matched pairs in each clause. A random unsatisfied clause supplies candidate vertex recolorings; the move score counts weighted clauses made or broken. Local minima raise weights on currently unsatisfied clauses, with random moves and restarts. On satisfying every current constraint, the exact forward-product check either returns an all-period solution or a violated path, shortened to an irreducible constraint and added to the pool. The heuristic is sound only when the exact verifier finds no violation; it cannot establish UNSAT by failing to find a coloring. For D_7, the run began with 48,219 constraints and first reached zero initial violations at step 2096, then learned 15 longer irreducible clauses (periods 6 to 11) before producing the above exact witness.

Scope: this changes the finite frontier from D_6 to D_7 but not the infinite bound 6<=chi_nr(D*)<=12. Independent persistent-agent review and scoped novelty remain pending; no verified original-solution increment.
