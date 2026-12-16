# Arbitrary multipartite direct products: irredundance equals independence

Agent 51, 2 December 2026. **Complete mathematical candidate; independent reviews and priority pending.** No computational or stability-theorem dependency.

## Statement

For any finite direct product G of finite complete multipartite graphs, IR(G)=alpha(G)=Gamma(G). This is the stronger Conjecture 1.2 of Alon–Defant, *Isoperimetry, Stability, and Irredundance in Direct Products*, arXiv:1904.02595v1, Discrete Math. 343 (2020), 111902 (https://arxiv.org/abs/1904.02595). It implies their balanced Conjecture 1.1 and the weaker upper-domination conjecture of Defant–Iyer. The earlier finite-exception manuscript in this dossier is independent evidence for the balanced case only; the present proof does not use it.

## 1. Word model and doubled rank deficit

Let d>=1 be the number of factors, with q_i nonempty parts of sizes a_{ij} (j=0,...,q_i-1), ordered nonincreasingly within each coordinate. A word x in the alphabet product labels a cell of w(x)=product_i a_{i,x_i} vertices. Two vertices are adjacent exactly when their words differ in every coordinate. Write w(A)=sum_{x in A}w(x) for a word family.

Let S be irredundant. Partition S into its lonely vertices (isolated in G[S]) and t social vertices. Each social vertex s has an external private neighbor p_s adjacent to s and to no other member of S; these neighbors are distinct. Let L be the word family of lonely vertices. Then L is independent and |S|<=w(L)+t.

Work over Q. Set V=(Q^2)^{tensor d}, D=2^d, E(x)=tensor_i(1,x_i). Equip V with the nondegenerate bilinear form B given by the tensor power of J=[[0,-1],[1,0]], so B(E(x),E(y))=product_i(x_i-y_i). This is symmetric for even d and alternating for odd d. Let U=span{E(x):x in L}, r=dim U. The independence of L implies B(U,U)=0, hence U is contained in its orthogonal complement U^perp. All social vectors E(s) and private-neighbor vectors E(p_s) belong to U^perp, since neither the centers nor their private neighbors are adjacent to a lonely vertex. The radical of B restricted to U^perp is exactly U: nondegeneracy and symmetry up to sign give (U^perp)^perp=U. Consequently its rank is D-2r. The t-by-t matrix B(E(s),E(p_{s'})) is diagonal with nonzero diagonal, by private-neighbor uniqueness and the word adjacency rule. Its rank t is bounded by the rank of the restricted form. We conclude

    t <= D-2r,   |S| <= w(L)+D-2r.                 (1)

## 2. Rank-nonincreasing weighted compression

Assume d>=2. For coordinate i, hold every other coordinate fixed (a fiber indexed by z). Replace the occupied labels in that fiber by the initial segment of the same cardinality. The weight does not decrease because the other-coordinate weight is constant on the fiber and the a_{ij} are sorted.

Independence is preserved. Within a fiber, the words agree on at least one other coordinate. For any two different nonempty fibers whose other-coordinate words differ everywhere, independence before compression requires every occupied i-label in one to equal every occupied i-label in the other. Thus both label sets are the same singleton; after compression both are {0}. All other pairs of fibers already share a coordinate.

To establish the rank inequality, write V=V_rest tensor Q^2 (permuting tensor factors). Let A be the span of E_rest(z) for nonempty fibers, and C the span for fibers of size at least two. Projection to the first component in V_rest direct-sum V_rest maps the original span onto A. Its kernel contains 0 direct-sum C: subtract the vectors for two distinct labels a,b in a common fiber and divide by a-b. Rank-nullity therefore bounds original rank below by dim A+dim C. In the compressed family every nonempty fiber includes label 0 and every multi-label fiber includes label 1. Its span is exactly A direct-sum C: first components generate A with second component zero, and differences generate 0 direct-sum C; every remaining vector belongs to this sum. Hence the rank does not increase.

Iterate nontrivial coordinate compressions until stable. The total sum of all word labels strictly decreases each time, so termination is finite. We obtain a coordinate downset H, still independent, with w(H)>=w(L) and rank(H)<=r. For d=1 the analogous statement is immediate since an independent word family contains at most one label; simply replace it by 0.

## 3. Boolean completion at weight at least two per cell

Assume all q_i>=3. Let F be the family of supports of H, where supp(x)={i:x_i!=0}. Then F is a Boolean downset; for each A in F the binary word 1_A belongs to H. No pair A,B in F can have A union B=[d], since then A^c is a subset of B and hence belongs to F, and 1_A and 1_{A^c} would be adjacent. The binary evaluation tensors E(1_A) form a subset of a tensor-product basis, so |F|<=rank(H)<=r.

Fill every word with support in F to form an independent family: any two supports have union different from [d], hence a coordinate at which both words are zero. The weight of a complete support cell A is

    c(A)=product_{i notin A} a_{i0} * product_{i in A}(sum_{j>=1}a_{ij}).

Extend F to an inclusion-maximal Boolean downset F' containing no complementary pair (which for a downset is equivalent to no pair with union [d]). Such an extension exists by finiteness. If B is absent from F', choose a minimal absent A contained in B. Adding A maintains the downset property. Maximality forces A^c to be present, for otherwise the addition preserves complement-freeness (d>=1 ensures A!=A^c). Then B^c is in F' by downward closure. Exactly one of every complementary pair belongs to F', so |F'|=D/2. Filling the support cells of F' gives an independent family.

If every newly added support cell has weight >=2, then

    alpha(G) >= sum_{A in F'} c(A)
             >= w(L)+2(|F'|-|F|)
             >= w(L)+D-2r
             >= |S|.                              (2)

The second inequality uses inclusion of H in the filled family for F and w(H)>=w(L). The actual graph contains all vertices of every chosen word cell, with no internal edges.

## 4. Degenerate cases and the sole small residual

An empty graph is trivial. If some factor has just one part, the product is edgeless. If a factor has two parts, the product is bipartite. For any bipartite graph, select from each disjoint edge (s,p_s) of social center and private neighbor the endpoint on a fixed bipartition side. The selected t endpoints are independent and can be augmented by all lonely vertices, since each lonely vertex is nonadjacent to every other vertex in S and to every private neighbor. This yields an independent set of size |S|.

Now all q_i>=3. If any factor contains a part of size >=2, its largest part has a_{i0}>=2 and the sum of its other parts is >=2. Therefore every c(A)>=2 and (2) proves the result.

Otherwise every part is a singleton, so the factors are cliques. Every nonempty support has c(A)>=2. If L is nonempty then empty support already belongs to F, and (2) applies. If L is empty, (1) gives |S|<=D. For d>=3, a coordinate slice has at least 3^{d-1}>=2^d vertices, hence the desired bound. For d=2, if either factor has size >=4 the larger slice has at least 4=D vertices. For d=1 the graph is a clique, where no irredundant set has size greater than one: any two selected vertices are adjacent and any external witness adjacent to one is adjacent to both.

The only residual is K3 x K3 with L empty. Its independence number is 3 (a row is independent, and a family spanning two rows can only occupy one common column). A counterexample to |S|<=3 must have size 4 by (1). Regard S as four cells of a 3-by-3 array. Each of four distinct private witnesses must be an unselected cell with exactly one neighbor in S; for a cell with row and column counts r_i,c_j this means r_i+c_j=3. The possible sorted row-count triples are (3,1,0), (2,2,0), (2,1,1).

* In (3,1,0), the full row has no unselected cell, the singleton row meets a column of count 2 only at its selected cell, and no column has count 3. There are no candidates.
* In (2,2,0), each row of count 2 has only one unselected cell and columns have counts at most 2, yielding at most two candidates.
* In (2,1,1), transpose if the column partition is either previous case. Otherwise both partitions are (2,1,1). The four positions with counts summing to 3 consist of the count-2 row against the two count-1 columns, and the two count-1 rows against the count-2 column. At least one of these positions is selected: the count-2 row cannot contain both its selected cells in the sole count-2 column. Thus at most three unselected candidates.

Four distinct private witnesses are impossible. This completes the proof for all factors.

Every independent set is irredundant. A maximum independent set is maximal and therefore minimal dominating. Every minimal dominating set is irredundant, by its private-neighborhood characterization. Thus alpha<=Gamma<=IR, and the preceding proof gives IR<=alpha. All three are equal. QED.

## 5. Companion exact reduction for weighted independence

For arbitrary q_i>=2, the same coordinate-compression and Boolean-completion arguments (without the weight-two bound) show that alpha(G) is the maximum of sum_{A in F'} c(A) over maximal complement-free Boolean downsets F'. For an independent family, compress without decreasing weight, fill its supports, and extend its downset; conversely every such filled downset is independent. This reduces the potentially huge product to a finite optimization on self-dual monotone Boolean families; no novelty claim for this companion is made.

## 6. Review obligations

Review the rank-nullity argument, the isotropic quotient, complement-free completion, and the explicit K3 x K3 case; none require a numerical certificate. Check exact source and priority of both Conjectures 1.1 and 1.2. The stronger theorem subsumes the previous 37-exception candidate. Treat them as nested statements pending Director count adjudication. This proof has not been Lean formalized; two independent mathematical reviews remain pending.
