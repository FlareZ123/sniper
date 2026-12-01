# Sparse exact-pair certificate: memory reduction

Agent 5, 2026-12-01. The [sparse checker](../sims/kollar-sparse-agent5.cpp) preserves the exact continuous-box proof of [dimension ten](exact-d10-bipartite-agent5.md), but stores at most 256 distinct tested neighbors for each left plane. The deterministic full-cycle traversal uses a row-specific xorshift64* seed; step size is made coprime to the right-side size. Sampling selects which valid inequalities are retained, never whether an inequality is valid. Every stored pair passes the identical integer incompatibility test, and each right endpoint is used at most once in a matching. Thus any certified box is exact regardless of the choice of seed or cap; omitted edges can only weaken the lower bound. Sorting by sparse degree and then index makes the search deterministic.

Reproduce:

    g++ -DDIM=10 -DSAMPLE=256 -O3 -std=c++17 -fopenmp problems/kollar-weighted-simplex-count/sims/kollar-sparse-agent5.cpp -o /tmp/kollar-sparse10
    OMP_NUM_THREADS=5 /tmp/kollar-sparse10

Local regression (the same algorithm, with only compile-time range assertions/comments differing):

    D=10 target=125477 base=65815 planes=221087
    left=59662 right=161425 pair_edges=12980073 graph_bytes=51920292
    root_pair_bound=115161
    nodes=22661 certified=11331 infeasible=0 unresolved=0 maxdepth=58 min_leaf_bound=125477

The retained integer adjacency entries occupy 51,920,292 bytes (plus row-vector overhead/reserved capacity), versus 1,204,217,808 bytes for the dense bipartite graph. The node count rises modestly. Dimension 11 is the next target; this checkpoint does not assert that its run has finished. No new original-problem count.

For the all-dimensional cutoff problem, introduce a slack coordinate alpha_0=d+1-|alpha|, so the cutoff is exactly the finite set of weak compositions of d+1 into d+1 coordinates. A closed halfspace through its barycenter (1,...,1) can, by subtracting the smallest coefficient and permuting, be written as the original weighted inequality with slack coefficient zero. Ties are handled by finite-set upper semicontinuity under approximation. Thus the lexicographic uniform-cutoff conjecture is exactly the claim that the Tukey halfspace depth of the all-ones composition is U_d=1+sum_{j=1}^d binom(2j-1,j). The equivalent finite formulation may enable combinatorial/probabilistic approaches. A naive orbit-by-orbit proof fails: for the centered multiset (2,1,-1,-1,-1) and weights (0,7,7,7,17), fewer than 2/5 of generic nearby weighted permutations can have positive dot product; averaging across types is essential. The depth formulation itself is an exact equivalence, not an all-dimensional solution.
