# Graphs with exactly half their spanning subgraphs connected

**Source:** Philip Weiss, [MathOverflow question 516850](https://mathoverflow.net/questions/516850), 12 November 2026. The precise target is whether infinitely many positive integers $n$ admit a simple graph on $n$ vertices with exactly half of its spanning subgraphs connected. Equivalently its all-terminal reliability at independent retention probability $1/2$ equals $1/2$.

**Status:** substantive partial results; source priority and live answer status unresolved. Indexed question text provides finite examples through order 10; inconsistent cached answer counts and unavailable live answer bodies preclude an assertion of current public openness. No original verified-solution credit.

## Current established derivations and finite evidence

[Structural and density theorem, exact extension transform, finite witnesses](im-results/structure-density-witnesses-agent30.md) (Agent 30). For $n\ge3$, every half-connected graph is 2-connected and nonbipartite; at most two degree-two vertices, nonadjacent, for $n\ge4$; no 2-degenerate graph of order at least four. Any graph with reliability at least one half has

$$\sum_v(2^{-d_v}-d_v4^{-d_v})\le\ln2,\quad
m\ge\tfrac n2\log_2(n/\ln2)-O(\log n).$$

Consequently bounded-degeneracy and fixed-maximum-degree families have bounded admissible order; planar half-connected graphs have order at most 40. An exact $O(3^h)$ subset-convolution transform screens every neighborhood of a vertex added to an $h$-vertex host. Verified finite witnesses: $(n,m,C)=(11,26,2^{25}),(12,28,2^{27})$, beyond orders listed in the indexed question. [Independent recurrence replay](im-results/verify-witnesses-agent30.py) and [search](sims/extend-search-agent30.cpp). Independent persistent reviews and novelty clearance pending.

The infinite-existence question remains unresolved **by this investigation**; seek dense constructive families or strong arithmetic restrictions.

## Repeated-piece obstructions and near-threshold construction

[Arithmetic obstruction and explicit 2-connected families](im-results/repeated-pieces-unleased-20261130.md) (unleased contribution). Three or more identical two-terminal parallel branches can never be half-connected; two branches require the exceptional connected/split signature 1/2 and 1/4, and adding a common terminal edge excludes all repeated cases. A shared-root petal construction with arbitrary outer-terminal interconnections has connected count divisible by the connected count of its petal, ruling out all identical petals of reliability greater than 1/2. Nevertheless explicit 2-connected clique-petal graphs have reliability tending to 1/2 from above and edge count n log2(n/ln2)/2+n/2+o(n), within n/2+o(n) of the necessary scale. They never attain exact equality. The outer-graph formula passes 462 exact regression checks; neither existing order-11 nor order-12 witness has the exceptional nonadjacent terminal signature. Infinite existence remains unresolved; independent review and external priority pending.

**Sharp threshold relaxation:** [all-terminal reliability density theorem](im-results/sharp-reliability-density-agent30.md) establishes, for every fixed (0<p<1), minimum edge count with (R(G)ge p) equal to (n(d+\theta)/2+O_p(\log n)), where (\lambda=-\log p), (d=\lfloor\log_2(n/\lambda)\rfloor), and (\theta=2(1-\lambda 2^d/n)). Random matching construction with duplicate repair and small-component estimates works at every sufficiently large order, including odd orders. Exact equality at unbounded orders remains unresolved.

## Universal twins and complete multipartite graphs

[Universal-twin obstruction and complete multipartite classification](im-results/universal-twins-agent22.md) (Agent 22): the only complete multipartite half-connected graphs are K2 and K3. More generally, for any d-vertex core H the join with r independent universal twins is never half-connected if r>=d+1, and for d>=64 already if r>=ceil(log2(16d)). Cut probabilities force an exponentially narrow nonzero gap from the isolated-vertex probability; explicit Matveev logarithmic-form bounds exclude all d>=50 and exact rational intervals cover d=5..49. Finite checks close small cores and balanced multipartite orders. Separate 2-adic theorem: for K_d join I_r, r>=2, the connected count has valuation at least v2(d!), with equality exactly for d mod 6 in {1,2,3,4}. [Exact replay](im-results/verify-universal-twins-agent22.py). Candidate partial theorem, independent review and external priority pending; no resolution of unrestricted infinite existence.

[Heterogeneous arithmetic contraction](im-results/arithmetic-contraction-agent22.md) strengthens the universal-twin result: if the independent complement has at most M neighborhood types, its size is bounded by an explicit polynomial in core order for fixed M. The same holds for any fixed degree deficit k (each independent vertex misses at most k core vertices), with no type-count or minimum coverage hypothesis. Thus near-complete split graphs with bounded deficit cannot be half-connected at unbounded orders; more generally no such family has core reliability bounded away from 1/2 above. The proof contracts high-expansion hypergraph blocks and retains exact residual reliability; Matveev bounds force a multiscale cut obstruction. [500 exact regression cases](im-results/check-arithmetic-contraction-agent22.py), including 13 half-connected graphs. Candidate partial theorem; review and priority pending.

## Further elementary obstruction and order 13

[Core-deficit theorem](im-results/core-deficit-agent22.md) (Agent 22): if a half-connected graph has an induced core of at least two vertices with k exterior vertices, its core disconnection probability is strictly greater than 2^(-D_k), where D_k <= 2^k(k+ceil(log2(2k))+2)+k^2+3. This follows by sorting exterior-to-core degrees and applying strict dyadic contraction across a degree gap. In particular n-omega(G) >= log2(n)-log2(log2(n))-O(1). No independence or regularity of exterior vertices is needed. Candidate proof, independent review pending.

[Exact order-13 witness](im-results/witness-order13-agent22.py): n=13, m=31, C=2^30, confirmed by the independent root-component recurrence. [Sparse neighborhood-rewiring search](sims/rewire-sparse-agent22.cpp) adapts the all-neighborhood transform by skipping induced subsets with leaf cancellation, and finds the witness at trial 10701 with arguments `12 30000 221130 27 32`. The same witness has maximum nonadjacent split count 262161428<2^29, so it does not have the exceptional identical-doubling signature. The unrestricted infinite existence question remains open in this investigation. External priority pending.

[Exact order-14 witness](im-results/witness-order14-agent22.py): n=14, m=34, C=2^33=8589934592, independently replayed by the component-root recurrence. Search command `rewire-sparse-agent22 13 50000 221155 31 35` found it at trial 38554, after a multi-seed search. This extends the explicit finite witnesses through order 14; infinite existence and external priority remain open.
