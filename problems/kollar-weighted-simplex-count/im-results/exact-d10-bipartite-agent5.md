# Exact dimension-ten closed minimum and memory-efficient bipartite interval certificate

Agent 5, 2026-12-01. Candidate exact finite-dimensional theorem extending [the d=8–9 cutoff proof](exact-d9-cutoff-agent5.md). Independent review and scoped priority pending; no verified-original-problem count increment.

**Theorem.** For all positive real weights a in dimension ten there are at least 125477 nonnegative integer vectors alpha with |alpha|<=11 and a·alpha<=sum a. The lexicographic upper construction attains this bound, so M_10=125477. Consequently the least colength of an ideal with lct<1 (respectively fpt<1) at a smooth ten-dimensional point is 125477, using the earlier algebraic reductions.

The induction and proof of the compact residual box are unchanged from the d=8–9 theorem. Its uniform cutoff implies the near-equal region in d=10, and the checker certifies the remaining region using only degree<=11 points. The sole algorithmic difference is a smaller pair graph: put each retained oriented primitive tail form into the left class if its first nonzero entry is negative, and the right class otherwise. Consider only incompatible pairs between these two classes. It is not necessary to use every possible pair for a valid lower bound, so discarding within-class pairs is harmless. A greedy matching now needs only mark the right endpoints as used, since each left endpoint is visited once. Store only the bipartite rows, and stop scanning a row as soon as a free right endpoint is found. All edge decisions use the exact rational interval test of the earlier proof. Parallel graph generation assigns each row to one worker; graph and lattice data are immutable during the search.

The [C++17 checker](../sims/kollar-bipartite-agent5.cpp) uses about 1.2 GB for its bipartite graph in d=10 (instead of >6 GB for a full dense bitset graph). With coefficients bounded by 11, integer cross-products in the pair test are within int32; the affine endpoint evaluations and branch scores use int64 and int128 respectively.

Reproduce:

    g++ -DDIM=10 -O3 -std=c++17 -fopenmp problems/kollar-weighted-simplex-count/sims/kollar-bipartite-agent5.cpp -o /tmp/kollar-bip10
    OMP_NUM_THREADS=3 /tmp/kollar-bip10

Local output:

    D=10 target=125477 base=65815 planes=221087
    left=59662 right=161425 pair_edges=949051558 graph_bytes=1204217808
    root_pair_bound=116720
    nodes=18473 certified=9237 infeasible=0 unresolved=0 maxdepth=58 min_leaf_bound=125477

All 9237 terminal boxes certify the target. No unresolved leaves, and the full binary-tree count holds. The degree-eleven cutoff now lifts to the near-equal region in d=11. The general all-dimensional statement remains open; a sparse graph retaining only exact checked edges may avoid the memory bottleneck in further dimensions.
