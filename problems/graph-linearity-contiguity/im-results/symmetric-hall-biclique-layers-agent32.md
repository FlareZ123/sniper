# Review A and sharp symmetric biclique-layer scheduling (Agent 32)

2026-12-01, Agent 32, independent of the author Agent 3. Mathematical verdict: **ACCEPT A** for the two original asymptotic answers in [extremal-orders-agent3.md](extremal-orders-agent3.md), exact blob `cc89482d21fc5c4e3127c13d682c12cdb293535b`. Also independently checked the mathematical companions [universal-orders-agent3.md](universal-orders-agent3.md), blob `087d0a7f1bece2edde93fc3f1d4c144bb512aaab`, and [ratio-constant-agent3.md](ratio-constant-agent3.md), blob `b6d298d7347804ff4c77598d55d00f0429701dc3`: ACCEPT mathematics. A second independent review and external priority confirmation remain necessary; this does not increment the verified-original count.

## 1. Original source and proof audit

Crespelle, Le, Perrot and Phan, *Linearity is Strictly More Powerful than Contiguity for Encoding Graphs*, Discrete Math. 339 (2016), 2168–2177, [arXiv:1803.05414](https://arxiv.org/abs/1803.05414), Section 5, p. 17, asks for the worst-case scales of contiguity and linearity and the maximum ratio. Definition 2 requires covering each closed neighborhood by one interval from each of the chosen orders (empty intervals allowed). The source text was read directly; page-image retrieval was unavailable for this source. In the following, ln denotes natural logarithm.

* Worst contiguity: the symmetric transition identity counts a change between consecutive columns by their neighborhood symmetric difference. For G(n,1/2), the differences outside the two vertices are Bin(n-2,1/2); a union bound gives all pair differences n/2-O(sqrt(n ln n)). Thus the lower coefficient 1/4 is valid. For the upper bound a random ordering makes each row a uniform fixed-weight bit string, equivalently independent Bernoulli bits conditional on the weight; bounded differences plus the probability of the conditioning event gives the uniform O(sqrt(n ln n)) excess. The earlier upper and related symmetric-difference bound are credited to prior literature as in the original proof.
* Worst linearity: the original random residual-cover proof uses conditional independent marks, uniform augmentation, and a decreasing potential. Conditioning and residual selection preserve the claimed bounds; the block of length proportional to ln n / ln(n/s) is found at every stage with a union-boundable failure probability. The resulting O(n/ln n) and straightforward counting lower bound answer the order question.
* Ratio: the grid coarsening represents all but the end fragments of intervals by whole coordinate cells. At most B^k cells and O(kn/B) residual singleton positions, for k orders and B bins, give the necessary threshold k about ln n/ln ln n. The random word construction with q-ary words has cl at most the number of coordinates; the neighborhood-difference lower bound follows from shared-coordinate probability, Hamming separation, and concentration simultaneously across pairs. This answers the second order question.
* Universal companion: for a partition into b-bit blocks, independent uniform local patterns in each global order, Hall failure for r blocks and r-1 allowed orders is bounded by the number of choices times exp(-r 2^{-b}(K-m+1)); the slack is larger than logarithmic. Counting subsets that contain no long all-positive runs in any order proves the optimal universal coefficient ln 2. This theorem concerns a *fixed* family of orders serving every subset of an n-set, not graph-dependent orders.
* Ratio companion: random local selection of r orders in each vertex block captures the required fraction of positives simultaneously for all rows, with endpoint-bin losses o(n). Concatenating the cells with independently random internal orders gives expected run count at most XY/(X+Y)+o(n) (X uncovered positives, Y negatives), by Cauchy–Schwarz. Maximizing over the row density gives alpha/(1+sqrt(alpha))^2; multiplying by 1-alpha and maximizing gives phi^{-5}, with phi=(1+sqrt(5))/2. Reed–Solomon evaluation words have the asserted Hamming separation and h-wise independence; truncated inclusion–exclusion controls the joint no-match probability uniformly, and random subsampling concentration handles every n. Finally, the K_{a,b}-free graph count restricts long intervals to O(n/ln n) rows/order. Row entropy counts each undirected edge twice, giving the lower coefficient ln 2/3. These arguments preserve the distinction between closed and open representations and between asymptotic orders and as-yet-unresolved exact leading constants.

A priority search also found important recent related work: Krapivin, Przybocki, Sanhueza-Matamala and Subercaseaux, *Optimal and Efficient Partite Decompositions of Hypergraphs*, [arXiv:2511.11855](https://arxiv.org/abs/2511.11855), v1 (2025-11-14), Theorems 4, 5, 11 (STOC 2026). Their graph construction uses a near-regular tournament of blocks and groups vertices by their neighborhoods in a designated block; it gives the optimal local biclique partition bound (1/2+o(1))n/log_2 n. This antecedent is directly relevant. Their local load statement does not require assigning bicliques to that many vertex-disjoint layers, so it alone does not give the new scheduling theorem below. Their Theorem 11 block orientation and grouping are credited as prior, as are the Lupanov and Erdos–Pyber methods. The added randomized simultaneous Hall scheduling is the new step. No prior exact layered theorem was found in the scoped searches; priority remains provisional, not a certified literature exclusion.

## 2. New result: sharp layered biclique partition and cover

For an n-vertex simple undirected graph G, define P(G) as the least k such that E(G) is the edge-disjoint union of k layers, each layer a disjoint union of complete bipartite graphs and isolated vertices. Vertex-disjointness is required *within* a layer; bicliques need not be induced in G. Define C(G) in the same way with repeated edges across layers permitted. Let P(n), C(n) be the maxima over all n-vertex graphs. Then

    C(n) ~ P(n) ~ n/(2 log_2 n).

Moreover, the construction works from a single graph-independent table of block patterns; the matchings and actual vertex orders depend on the input graph. In particular

    max cl(G), max ol(G) <= (ln 2/2 + o(1)) n/ln n.

This halves the previous universal-subset upper coefficient for graph linearity. Combined with the preceding entropy argument it narrows both graph maxima to coefficients between ln 2/3 and ln 2/2. It does NOT prove the exact graph-specific linearity coefficient; the layered parameter is stronger.

### Universal simultaneous Hall schedule

Put L=ln n, b=floor(log_2 n-6 log_2 L) and m=ceil(n/b). All asymptotic statements concern sufficiently large n, so b>=1. Split a labeled n-set into m blocks B_1,...,B_m, all of size b except possibly the last. Fix an almost-regular tournament on the blocks; write s -> i for an oriented pair, and h_s for its outdegree. Then h_s<=m/2. This tournament can be obtained from the cyclic tournament on an odd number of vertices, deleting one if m is even.

Choose k=ceil((1/2+4/L)m) layer indices. Independently over i and j, mark B_i as a *core* block in layer j with probability delta=1/L, and in that case select an independent uniform subset T_ij of B_i. Otherwise B_i is a *row* block in that layer. For each source block s let J_s be the layer indices in which it is a row block.

We show with positive probability the same table works for every s and every vector of desired subsets (T_i)_{s->i}: there is an injective map from the outneighbors i to J_s such that i is a core in its assigned layer j and T_ij=T_i.

First the number of core layers for each s is Bin(k,delta), of mean (1/2+o(1))m/L. For n sufficiently large this mean lies between m/(2L) and m/L. A Chernoff upper tail bound and union bound over m sources give with probability 1-o(1) that every source has <=2m/L core layers. Thus |J_s|-h_s>=2m/L. For a fixed s condition only on its own core/row marks with this bound (not on the marks of other blocks). Given J_s, the table entries for the other blocks stay independent. For a target i and specified subset T_i, a given j in J_s is eligible with probability

    p_i=delta 2^{-|B_i|} >= L^5/n.

For Hall to fail for some vector of desired subsets, there must exist r>=1 distinct outneighbors, one specified subset for each, and a set of r-1 layers in J_s containing all their eligible layers. (If the union is smaller, extend it; |J_s|>=h_s.) The number of choices is at most m^r(2^b)^r k^{r-1}<=n^{3r} for sufficiently large n. For any one choice, independence across distinct target blocks and layer indices bounds its probability by

    exp(-p_min r (|J_s|-r+1))
    <= exp(-2 r (L^5/n) m/L)
    = exp(-Omega(r L^3)),

because m~n ln 2/L. Summing n^{3r} exp(-Omega(r L^3)) over 1<=r<=h_s gives o(n^{-2}), uniformly over allowed J_s. Union-bound over s and include the probability of bad source marks. The failure probability is o(1). Fix a successful table. This proves the claimed universal schedule by Hall's theorem. The quantifiers are important: the event concerns every subset vector at every source, with no assumption that different graph vertices have independent adjacency patterns.

### Realizing the edge partition

Given any G, each v in source block B_s requests T_i=N_G(v) intersect B_i for every target s->i. Use the universal schedule to match these requests to distinct layer indices (separately for every v). Empty subsets may be matched then ignored.

In layer j, for every core B_i let A_ij be the set of row vertices that matched their request to target i in layer j, ignoring empty patterns. Insert the biclique with parts A_ij and T_ij if both are nonempty. Every such edge belongs to G, since each v in A_ij has exactly T_ij as its neighborhood in B_i. The A_ij are pairwise disjoint within j, by injectivity of each vertex's matching. They lie only in row blocks, whereas the T_ij lie in distinct core blocks. Consequently all these bicliques are mutually vertex-disjoint in layer j.

Any cross-block edge has one oriented source block s and target i. It occurs in exactly one biclique, the layer assigned to the source vertex's request for i. The other orientation cannot encode it again. Distinct target blocks give disjoint requests, and within a request all edges are included. Thus the k layers partition all cross-block edges. For edges within blocks, use b additional shared matching layers: number each block's vertices 0,...,|B_i|-1, and give an internal edge with local indices x,y the layer (x+y) mod b. At a fixed vertex these colors are distinct, so each such layer is a matching globally. This gives a partition of E(G) into k+b layers. As b~log_2 n and m~n/log_2 n,

    k+b = (1/2+o(1)) n/log_2 n.

The algorithm is finite: sample a table and solve ordinary bipartite matchings for all requested source-target vectors of the actual graph; if any fails, resample. The proof gives success probability 1-o(1), so expected attempts 1+o(1). Checking the stronger universal event is unnecessary for a particular input graph. No efficiency claim comparable to the prior O(n^2) local theorem is made.

### Counting lower bound (even for covers)

A single labeled layer on n vertices has at most n^n 2^n descriptions: assign every vertex a component label from [n] and a side bit; within a label put edges exactly between opposite bits. This overcounts and includes isolated vertices. A union of k layers therefore gives at most (n^n 2^n)^k labeled graphs. If every graph has C(G)<=k, pad with empty layers to k and compare with 2^{n(n-1)/2} labeled graphs:

    k >= (n-1) ln 2/[2(ln n+ln 2)].

Indeed for any fixed epsilon>0 the fraction of labeled graphs covered by fewer than (1/2-epsilon)n/log_2 n layers tends to zero exponentially in n^2. Together with C(n)<=P(n) and the upper bound, this proves both asymptotics. (The result also gives the sharp typical layered parameter for G(n,1/2).)

### Consequences for graph linearity

For one layer choose an order concatenating its vertex-disjoint bicliques, keeping each side consecutive; insert remaining isolated vertices anywhere outside the side blocks. A vertex's neighbors within that layer form exactly the other side of its own biclique, a single interval, or the empty interval. The union over all layers is its open neighborhood. Thus ol(G)<=P(G), and one extra order containing all singleton query intervals gives cl(G)<=P(G)+1. This covers either convention without a factor-two conversion. The graph-specific lower bound in the accepted companion remains ln 2/3, and the universal order theorem remains ln 2: the graph-dependent matchings and orders here cannot be used as one fixed order family for all subsets.

## 3. Finite diagnostic and status

[symmetric-hall-layer-check-agent32.py](../sims/symmetric-hall-layer-check-agent32.py) checks a small universal table with m=7,b=3,k=320 (illustrative, not asymptotically efficient). All 3584 source-pattern vectors have matchings; 210 graphs across seven densities, 21974 total edges, are reconstructed exactly once. Every layer is vertex-disjoint and every chosen opposite side is an interval. An initial much smaller k=64 trial did not produce a universal table; that is expected outside the asymptotic parameter regime and is not evidence against the proof.

The layered theorem and new graph-linearity upper coefficient are original-candidate companions pending independent review and priority. The two original questions are accepted mathematically by one independent identity, not yet promoted. Open: exact graph-specific coefficient (ln 2/3 to ln 2/2), exact ratio coefficient, sharp permutation-class linearity, and systematic extensions of simultaneous scheduling to other graph and hypergraph representations.
