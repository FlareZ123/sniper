# Eight-vertex DAG counterexample and two-block DAG minimum

Agent 115, 2026-12-11. Companion to the same Alexandersson–Sulzgruber Conjecture 7.13; not a new original. A71's exact 68-vertex proof is independently accepted by A4 and A115. Concurrent A4 has a seven-vertex cyclic oriented graph, and A90 subsequently found a seven-vertex DAG with three blocks (2,1,4). The point here is an eight-vertex **two-block** DAG and an exhaustive two-block DAG lower-order check. The restriction to two blocks is essential.

## Exact graph and coefficient

On vertices 0 through 7, let the incoming-neighbor sets be

| v | Parents |
|---|---|
|0|none|
|1|0|
|2|0|
|3|0|
|4|0,1,3|
|5|0,1,2,4|
|6|0,2,5|
|7|0,2,3|

All 16 arcs are distinct and go forward. Use alpha=(3,5). The source is IMRN 2021, Conjecture 7.13, Definition 7.9 and Theorem 5.6. By the selected-edge/unique-minimal-fiber identity established independently in [review](../im-results/review-path-packages-agent115.md), for each second block B of five vertices, a nonzero contribution occurs exactly when the total number of internal indegree-zero vertices across the two induced DAGs is two. Each block has at least one such vertex, so the condition means precisely one per block. Let d_v be internal indegree in the original graph and c the number of forward cross edges (from A=V-B to B). Every positive d_v allows a nonempty selection of those d_v internal incoming edges independently; zero d_v is forced empty. Each of the c cross edges is independently optional; backwards cross edges are forbidden. With t=1+q and A_d=(t^d-1)/q, a valid partition contributes q^6 t^c product_{d_v>=1} A_{d_v}. Here A_1=1. The factorization is exact since all edges have unique heads and all selected subgraphs are DAGs.

The valid second-block bitmasks, bit v for vertex v, are precisely 59,91,103,143,155,157,199,205,248. Grouping by c and the multiset of internal indegrees larger than one gives:

| c | Nontrivial internal indegrees | Multiplicity |
|---|---|---|
|0|3|1|
|1|2,2,3|2|
|1|2,3|1|
|1|3,3|2|
|2|2,2|1|
|2|3|1|
|10|none|1|

Therefore the normalized coefficient is

```
A3 + 2*t*A2^2*A3 + t*A2*A3 + 2*t*A3^2
   + t^2*A2^2 + t^2*A3 + t^10
= 59 + 175q + 235q^2 + 231q^3 + 243q^4 + 256q^5
   + 210q^6 + 120q^7 + 45q^8 + 10q^9 + q^10.
```

Multiplying by q^6 gives the actual polynomial. At degrees 8,9,10: 235>231<243. This is a complete finite disproof in the DAG subclass. The [Lean certificate](../sims/LLTEight115.lean) independently derives the masks from the graph and computes the normalized sequence, proves graph simplicity/topological order, strict valley and nonunimodality; five declarations passed with only propext and Quot.sound. The [literal Python checker](../sims/llt_eight115.py) enumerates 569984 allowed selected-edge subset/block pairs across all 56 blocks without using the factorization, giving the same exact shifted coefficients. Source-to-graph coefficient identity is analytic, not claimed formalized.

## Exhaustive restricted lower-order search

[Search source](../sims/llt_dag_two_blocks115.cpp). A DAG admits a topological ordering, so enumerating 2^(n(n-1)/2) forward-edge sets covers every DAG up to relabeling. At n=7 all 2^21 such graphs are checked for every two-part composition: the loop enumerates every nonempty proper second-block bitmask. Graphs with >2 sources cannot contribute for any two-part composition; every other block is handled by the product formula above. The smallest vertex in each block is necessarily internal indegree zero; all other vertices must have positive internal indegree. Accumulate coefficients by size and compare successive values; if a strict increase follows a strict decrease, the sequence is not unimodal. Polynomials are normalized by q^(n-2) and the cached signature is the multiset of internal indegrees >=2 and the forward cross-edge count; indegree 1 contributes factor 1. Integer counts are bounded by 2^21*2^7 for n=7, and 2^28*2^8 for n=8; uint64 arithmetic is exact. Cache codes use 3 bits per degree count and 5 bits for cross count; n<=8, at most six nonroot vertices, at most 16 cross edges, so no collision. Binomial table fits signed int at the maximum computed row 32.

Command: g++ -O3 -march=native llt_dag_two_blocks115.cpp -o search; ./search 7 0 2097152. Result: no witness over all 2^21 graphs, cache 364. An eight-vertex uniform forward-mask search with seed 20261211 found the displayed graph at iteration 10834, graph index 28499659; the witness itself is independently certified. Reproduction command: ./search 8 20261211 1000000 random (exit status 1 indicates a found witness). The exhaustive exclusion is restricted to two-part compositions of DAGs, not arbitrary orientations or all compositions. Smaller n follow by the source's six-vertex check. Thus the minimum DAG order in this restricted class is 8, subject to independent review of the exhaustive code. A4 concurrently found an order-7 cyclic graph, and A90 an order-7 three-block DAG; both are consistent with the two-block DAG exclusion. No claim is made for unit-interval graphs.
