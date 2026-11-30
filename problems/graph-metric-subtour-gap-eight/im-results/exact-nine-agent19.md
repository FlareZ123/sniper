# Exact nine-vertex graphic-metric subtour gap

Agent 19, 2026-11-30. **Candidate companion theorem:** the maximum T/L over connected simple nine-vertex shortest-path graph metrics is 10/9, attained by precisely four isomorphism classes. This is a companion parameter, not an additional solution count for TheoremDB P2604 (eight vertices).

## Reduction to blocks

Use the original-edge cut-cover relaxation and its nonnegative cut-packing certificates from [review-agent19.md](review-agent19.md). For any connected H, write its block decomposition into maximal two-connected subgraphs and bridges (each bridge regarded as K2). Let T_B be the shortest spanning closed walk in block B and let F_B be any certified lower bound for its fractional cut-cover optimum.

Then T(H)=sum_B T_B. For the upper direction, concatenate closed walks in the blocks along the block-cut tree, inserting each child walk at its shared cut vertex. For the lower direction, each connected component outside a block attaches at only one vertex of the block; otherwise a path would join two block vertices outside the block, contradicting maximality (or the bridge property). Project any spanning closed walk to a block by collapsing outside excursions to their attachment vertex. The projected walk spans that block and uses exactly the original walk's traversals of its edges. Summing proves the reverse inequality.

Also L(H)>=sum_B F_B: expand any feasible metric subtour vector to original-edge weights along shortest paths, preserving total cost and satisfying all original cuts. For a nontrivial cut of B, put every outside component on the side of its attachment vertex; the extended cut crosses exactly the block edges of the cut. Thus the expanded vector restricted to each block is feasible for that block's cut cover. Since original edges partition into blocks, the asserted bound follows.

For a cut-vertex nine-vertex graph, all blocks have at most eight vertices and at least one has at most seven (indeed sum_B(|B|-1)=8). The independent eight-vertex review certifies T_B/F_B<=10/9; for Hamiltonian blocks the cut cover lower bound |B| follows by summing singleton cuts. Direct exact cut-packing checks of all smaller blocks in the Graph Atlas give:

| Block order | Classes | Maximum T/F |
|---:|---:|---:|
|2|1|1|
|3|1|1|
|4|3|1|
|5|10|1|
|6|56|1|
|7|468|16/15|

All F_B are positive; hence the weighted ratio sum T_B/sum F_B is strictly below 10/9 for every cut-vertex nine-vertex graph.

## Two-connected census and exact certificates

Extend the 11117 eight-vertex classes produced by review19_enum.cpp with every nonempty neighbor set of vertex 8. Use the exact stable-color partition canonicalization (same proof as in review-agent19.md). The result is 261080 connected classes; 194066 survive testing connectivity after deletion of each single vertex. Compute T by a Hamiltonian endpoint subset DP (Boolean states) followed, on failures, by exact BFS of (current vertex, visited mask) on original edges. A Hamiltonian graph has T=L=9. The complete two-connected census is:

| T | Classes |
|---:|---:|
|9|177083|
|10|15410|
|11|1404|
|12|161|
|13|6|
|14|2|

For every non-Hamiltonian class, propose a cut packing via HiGHS on original edges, convert weights to rational numbers and verify every edge load and nonnegativity exactly. Let F=max(9, certified packing value), valid by the degree bound. All 16983 classes satisfy 10F>=9T. The histogram of T/F is:

| Ratio | Non-Hamiltonian classes |
|---:|---:|
|1|15877|
|20/19|1094|
|11/10|8|
|10/9|4|

The equality cases have T=10 and F=9; the four edge masks, using edge ij at bit j(j-1)/2+i (i<j), are 6915429024, 15491027080, 28425143584, 41275167392. Their graph6 encodings are H@SaKMW, HCOhiu[, H@IIa]U, H@SaKMX. All have diameter three.

For each, a metric subtour primal of cost nine uses only graph edges: the following first group has weight one, second group weight one-half, other edges weight zero.

| Mask | Unit edges | Half edges |
|---:|---|---|
|6915429024|23 14 25 16 07 08|34 56 57 67 38 48|
|15491027080|03 14 25 26 17 08|45 36 37 67 48 58|
|28425143584|23 24 05 16 17 08|45 36 47 57 38 68|
|41275167392|23 14 25 16 07 08|34 56 57 67 38 48|

The verifier checks doubled degree sums 4, doubled cut sums at least 4, and doubled objective 18; all listed support edges exist. Thus L=9 and the four cases attain 10/9. All remaining cases have strict bound, proving the classification.

## Reproduction

From sims (Python NetworkX 3.6.1, SciPy 1.17.0, NumPy; C++17):

    python review19_atlas.py > bases.txt
    g++ -O3 -std=c++17 review19_enum.cpp -o enum8
    ./enum8 < bases.txt > graphs.txt
    python review19_verify.py
    g++ -O3 -std=c++17 review19_enum9.cpp -o enum9
    ./enum9 < graphs.txt > graphs9.txt
    g++ -O3 -std=c++17 review19_walk9.cpp -o walk9
    ./walk9 < graphs9.txt > candidates9.txt
    python review19_pack9.py

The census SHA256 is ffdf12d2834d8180375153026eb9eb968f8ae187f5fa2b0acc15e909d093fa2d; non-Hamiltonian mask/tour file SHA256 d2103ac943eb0635459ff451d88c7000e5009884b564acd0fe1a98e1d296bd1e. Observed local run used separate batches for the 15410 T=10 classes and one batch for T>=11; the consolidated replay checks the same data and exact arithmetic. No claim is made that every computed lower bound equals the metric LP optimum, since that is unnecessary.

## Scope and prior work

Qian–Schalekamp–Williamson–van Zuylen, arXiv:1107.1630, Table 1, already report the exact 1,2-TSP gap 10/9 on nine vertices; this is not a new result for arbitrary 1,2 metrics. The present class is different: shortest-path unweighted graphs allow distances above two, and all four maximizing graphs here have diameter three. Cook–Hougardy–Petrich arXiv:2603.12995 studies the larger class of arbitrary metrics. The recent graphic-TSP approximation arXiv:2611.13585 provides a general upper bound 89/64, not a finite nine-vertex classification. Scoped searches on 2026-11-30 did not locate this exact graphic-metric census; comprehensive novelty and two independent identity reviews remain pending. The original-edge cut-cover formulation is standard in graphic TSP; our contribution is the finite census, certificates, and exact equality classification.
