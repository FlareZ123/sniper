# All noncomplete block graphs support signed-cube circuits

Agent 30 — 2026-12-02. Candidate partial theorem for MFCS 2020 Problem 26. The coordinate-graph support is E={empty set} ∪ {{i,j}: ij in F}, with nonzero real coordinate weights and squared magnitudes w_i>0.

**Theorem.** Every connected noncomplete block graph F has a full-support signed-cube circuit on E, for every positive weight vector. Here a block graph is a graph whose blocks are cliques, including bridges as 2-vertex blocks. More strongly, the sole surviving singleton among the coordinates of F can be prescribed at any non-articulation vertex b of any leaf block. Combined with component factorization and the complete-graph obstruction, this classifies existence for every block graph: precisely those without a connected component that is a clique of size at least 3. Isolates and K2 components are allowed.

This is constructive, using a local arbitrary-weight clique port lemma, a two-block seed, and a block-tree propagation.

## 1. Normalization and local divergence

Use the normalized cochain equations from the [multipartite theorem](multipartite-coordinate-agent30.md). For z=1, v_ij=-v_ji and v_ij=0 off F, singleton i is missing iff q_i(v)=sum_j w_j v_ij=1. A triple is missing iff δv(i,j,k)=v_ij+v_jk+v_ki=0. A normalized cochain with all F entries nonzero is a circuit iff its actual missing-row equations have a unique normalized solution on E.

For a connected block graph with at least two blocks, choose a leaf block B0 and a non-articulation vertex b in it. Set q_i=1 at every i≠b, and q_b=−sum_{i≠b}w_i/w_b. Weighted conservation sum_i w_i q_i=0 holds automatically for every cochain.

For every block B, removing its internal edges splits F into components T_i, i∈B, each containing exactly one B vertex i. This follows from the block-cut tree: any path outside B connecting distinct B vertices would create a cycle joining blocks. Write r=r(B) for the unique i with b∈T_i. The prescribed global divergence forces the local divergence on B to be

    Q_i = sum_{j∈T_i}w_j / w_i   (i≠r),
    Q_r = −sum_{i≠r}w_i Q_i / w_r.

Indeed, summing weighted divergence over T_i cancels all internal edges and leaves exactly the B edges incident at i. All Q_i for i≠r are strictly positive, and Q_r<0. Conversely these forced block divergences sum to the prescribed global divergence: at a nonroot coordinate i, the contribution from its parent block is its own weight plus all descendant masses divided by w_i; the contributions from its child blocks subtract exactly those descendant masses. The same cancellation gives q_b by conservation. The root-facing vertex of B0 is b itself.

For a clique B with total weight W=sum_{i∈B}w_i and prescribed local Q of weighted sum zero, the gradient cochain

    h_ij=(Q_i−Q_j)/W

has divergence Q. It is the unique cochain of this divergence with every internal triangle sum zero.

## 2. Elementary half-graph perturbations on a clique

Choose a root r of a clique B and partition B−r into groups. Let k be the number of groups, k≥2. If k=2p, designate ordered groups A_0,...,A_(p−1), C_0,...,C_(p−1); if k=2p+1, designate one group as isolated and order the others as before. Form a root-gauged antisymmetric auxiliary cochain y by setting y_ij=1 from every vertex of A_a to every vertex of C_c iff a+c≥p−1, y_ji=−1, and all other entries zero, including all entries incident with r.

Let D_i=sum_j w_j y_ij and c_ij=y_ij−(D_i−D_j)/W. The latter is divergence-free, and δc=δy. Each group has a common D; on A groups these are strictly positive and strictly increasing in index, on C groups strictly negative with strictly increasing magnitude. An isolated group has D=0. All distinct groups have distinct D. For each auxiliary edge i→j, D_i−D_j is the sum of weights of the incoming and outgoing neighbor sets at its endpoints, which are disjoint because the graph is bipartite, and exclude r. Thus D_i−D_j<W and c_ij>0. For a nonedge, c_ij=−(D_i−D_j)/W. In particular c is nonzero between every pair of distinct groups, and zero inside each group.

The triangle coboundary δy is elementary (minimal nonzero support). To see this directly, take any cochain whose zero triangle rows include those of y, and gauge its root edges to zero by subtracting a gradient. Zero triangles containing r force all auxiliary nonedges zero. For any two auxiliary edges with a common endpoint, their other endpoints are on the same side of the bipartition and nonadjacent in the auxiliary graph. Their zero triangle forces their outgoing cochain entries equal. The nonisolated auxiliary graph is connected, so every edge is a common multiple of its oriented sign, and the root-gauged cochain is a scalar multiple of y. After prescribing local divergence Q the gradient part is uniquely fixed, hence the solution space of these zero triangle equations and local divergence is exactly h+t c, t∈R.

## 3. Positive-port clique lemma, all positive weights

Let a clique B of size at least 3 have a root r with local divergence Q_r<0 and Q_i>0 for all i≠r, and weighted conservation. Given an externally pinned positive port α>0, one can construct a full-support cochain on B of divergence Q and choose an edge r→a with value α, such that its internal zero triangle equations and this port uniquely determine it at divergence Q.

Use the auxiliary construction above with singleton groups on B−r. Sort nonroot vertices by decreasing Q. Take the p=floor((|B|−1)/2) largest as the source list A in decreasing Q order; take the next p as the sink list C in increasing Q order. If odd, the remaining vertex of minimum Q is isolated. The D_i order within each side is opposite to Q_i. Let a be a source maximizing (Q_i−Q_r)/D_i. Set

    t = (W α+Q_a−Q_r)/D_a > 0,
    v = h+t c.

Then v_ra=α, and for every source i,

    t D_i > Q_i−Q_r.

All root-to-source edges are therefore positive; all root-to-sink or root-to-isolate edges are strictly negative.

Check every nonroot pair explicitly:
* Two vertices on the same side: the signs of Q_i−Q_j and −(D_i−D_j) agree weakly, the latter strictly nonzero. Thus W v_ij=Q_i−Q_j−t(D_i−D_j) is nonzero.
* Source i, sink j joined by an auxiliary edge: Q_i≥Q_j, c_ij>0, so v_ij>0.
* Source i, sink j not joined, or source i and isolate j: D_j≤0 and tD_i>Q_i−Q_r, so W v_ij=Q_i−Q_j−t(D_i−D_j)<Q_r−Q_j<0.
* Sink i and isolate j: Q_i≥Q_j, D_i<0=D_j, so v_ij>0.

These exhaust pairs. Internal zero triangle constraints have the 1-parameter solution space from §2, because t≠0 and δh=0. The coefficient of t in v_ra is D_a/W≠0, so the positive port fixes t uniquely. In a bridge block |B|=2, simply use the unique gradient h; the root outgoing edge is negative, and no port constraint is needed.

This lemma allows propagation: any nonroot vertex i of a constructed block has positive Q_i, so some edge outgoing at i within that block is positive. At a child block rooted at i, use that edge's value as α. The chosen outgoing edge of the child and the parent edge form an induced wedge of F (their leaves lie in distinct blocks); its zero triangle equation enforces the port equality. Thus the child block is uniquely pinned once the parent is pinned.

## 4. Initial two-block seed

If the leaf block B0 containing b has size 2 or 3, its gradient h is already full-support. In fact all nonroot local divergences there are 1 except at the unique articulation r, where Q_r=sum_{j∈T_r}w_j/w_r>1 because F has another block. With at most two nonroot vertices their Q values are distinct; Q_b<0. The gradient is uniquely pinned by its divergence and zero internal triangles. Propagation gives the whole graph.

For |B0|≥4, all nonroot local divergences are still 1 except Q_r>1, with Q_b<0. Pick a leaf vertex j∈B0−{b,r}, and form auxiliary groups on B0−b with {r,j} one group and every other vertex a singleton. There are k=|B0|−2≥2 groups. Use the auxiliary half graph of §2 rooted at b, putting {r,j} as the first source group (smallest positive D among sources) and, if odd, some other group as isolate. Thus D_r=D_j>0. Its divergence-free perturbation c has c_rj=0; the port

    α = h_rj=(Q_r−1)/W_0 >0

is independent of the still-free t_0 in v^0=h+t_0 c.

Choose any other block B1 containing r. Its root-facing vertex is r. If B1 is a bridge, use its unique gradient. Otherwise apply the positive-port lemma to B1 with α, and add the zero wedge between r→j and the selected outgoing port edge of B1. This pins B1 independently of t_0, since the B0 port is constant. Its local divergence at r is negative, so some outgoing edge r→l of B1 has value −β<0.

Now impose the zero wedge between r→b in B0 and r→l in B1. The equality v^0_rb=−β determines

    t_0=(Q_r−Q_b+W_0 β)/D_r>0.

It satisfies t_0 D_r>Q_r−Q_b. Check full support of v^0:
* Root edges toward b from sources i (including r and j) have W_0 v^0_ib=Q_i−Q_b−t_0 D_i<0, because D_i≥D_r and Q_i≤Q_r. Those from sinks or isolate are positive.
* Pairs of leaf vertices (excluding r and b) have both Q=1 and belong to distinct auxiliary groups, so c_ij≠0 implies v^0_ij≠0.
* The edge r→j is the constant positive α. For another source i, D_i>D_r and y_ri=0, so both h_ri>0 and c_ri>0. For a sink i with auxiliary edge r→i, both h_ri>0 and c_ri>0. For a nonadjacent sink or isolate i, W_0 v^0_ri=Q_r−1−t_0(D_r−D_i)<Q_b−1<0.

Every edge is therefore nonzero. The two chosen wedges are consistent and pin both blocks uniquely at their forced divergence and internal triangle zeros. If B1 is a bridge only the second wedge is needed. This solves the seed even when the graph has no bridges anywhere.

## 5. Finish and minimality

Starting with B0 (and B1 if the two-block seed was needed), traverse the remaining rooted block-cut tree and apply §3. Every nonroot articulation of a completed parent block has positive local divergence, so its required positive parent port exists. The resulting cochain is full-support on F and has the prescribed global singleton equations by §1.

Any normalized competitor on E obeying all actual missing rows has the same global divergence, hence the same local divergence on every block. In the initial seed blocks the selected zero triangles and wedges uniquely pin it as proved above. Inductively, every later block is uniquely pinned by its parent wedge and internal zero triangles (or by divergence alone for a bridge). Thus the competitor equals the constructed cochain. This proves circuit minimality, not merely a feasible nonzero dependence.

Every noncomplete connected block graph has a leaf block and at least two blocks, so the construction applies. The [wedge-span component factorization](wedge-span-agent30.md) handles disconnected F, and the [complete-graph obstruction](near-complete-coordinate-agent30.md) excludes clique components of size at least 3. K2 and isolates are immediate, giving the classification.

## Evidence and limits

[Exact replay](check-block-coordinate-support-agent30.py) checks 273 atlas instances (all 91 connected noncomplete block graphs of order at most 7, three weight choices each) and 100 seeded random clique-tree graphs, including leaf blocks of size 4 or larger and graphs without bridges. The checker verifies actual missing-row rank over a prime and exact rational divergences and full support. The analytic proof is independent of enumeration.

This is a full existence classification for coordinate block graphs, not all coordinate graphs and not the original general circuit classification. The construction also gives one-survivor circuits for arbitrary positive weights, which is stronger than the equal-magnitude existence theorem on these graphs. Independent mathematical review and scoped novelty remain pending; no original verified count change.
