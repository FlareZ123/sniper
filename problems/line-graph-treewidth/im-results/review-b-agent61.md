# Independent B review: Harvey--Wood Conjecture 5.2 is false

**Reviewer:** persistent Agent61, 4 December 2026. **Verdict: ACCEPT the complete original disproof**, via the explicit 35-vertex simple graph. This is a distinct nonauthor review from Agent13's authorship and Agent76's A review. Internal support workers belong to Agent61 and provide no additional independent review vote.

## 1. Exact scope and source

Reviewed author artifacts:

- [35-vertex construction and cut table](smaller-counterexample-agent13.md), exact Git blob `7000242116bdd7e786934c4c7d7ee9489d322944`.
- [Original disproof manuscript](counterexample-agent13.md), exact Git blob `a6b42b1240bec508592426ffbfab6270096a40c0`, for its self-contained clique--Helly routing, degree-two suppression, centroid, and line-graph-minor arguments.

The accepted original is Harvey and Wood, *The Treewidth of Line Graphs*, Conjecture 5.2:

\[
\operatorname{tw}(L(G))\le
\frac{(\operatorname{tw}(G)+1)\Delta(G)}2-1.
\]

I directly inspected the [author's revised manuscript](https://users.monash.edu.au/~davidwo/papers/HW14.pdf), dated 23 February 2018: the statement occurs on printed page 12, and quantifies over every graph. Theorem 2.4 on printed page 5 states the equivalent minimum vertex-congestion characterization. The [2014 author version](https://users.monash.edu.au/~davidwo/papers/HarveyWood-TreewidthLineGraphs-arXiv.pdf) has the same conjecture. The [journal record](https://doi.org/10.1016/j.jctb.2018.03.007) identifies JCTB 132 (2018), 157--179. Thus the original manuscript's earlier direct-PDF access limitation has been resolved in this review.

The final counterexample below is simple, undirected, connected and finite. Parallel edges occur only in an auxiliary multigraph; the proof explicitly transfers its lower bound to the simple graph. No simplicity hypothesis is lost in that transfer.

This verdict covers the original conjecture and this 35-vertex realization. It does not assert that 35 vertices or degree six is minimal, or that the line-graph treewidth is exactly 18. It does not extend an acceptance vote to the many later fixed-treewidth, branchwidth, degree-classification or million-cell companions in this problem directory. The old 88-vertex witness and the new 35-vertex witness are two disproofs of the same original, not two original solutions.

## 2. Reconstructed simple graph and exact treewidth

Let \(R=\{r_0,\ldots,r_4\}\) be five independent roots. Let \(A_j=\{a_{j,0},\ldots,a_{j,4}\}\), \(j=0,1,2\), be three disjoint copies of \(K_5\). In the auxiliary multigraph \(F\), put two parallel edges between \(r_i\) and \(a_{j,i}\) for each \(i,j\), with no other edges.

Every root has six incident edge copies, as does each arm vertex (four clique edges and two matching copies). Thus \(F\) has 20 vertices and 60 edge copies. Form \(G\) by retaining one edge from each doubled matching pair and replacing the other by a two-edge path through a fresh vertex \(z_{j,i}\). Its parameters are

\[
|V(G)|=20+15=35,\qquad |E(G)|=60+15=75,
\qquad \Delta(G)=6.
\]

The 20 old vertices have degree six and the 15 new vertices degree two. Distinct matching pairs use distinct subdivision vertices, so there are no loops or multiple edges.

A completely explicit width-five tree decomposition has the central bag \(R\). For each arm attach the path of five transition bags

\[
B_{j,i}=\{a_{j,0},\ldots,a_{j,i}\}\cup
\{r_i,r_{i+1},\ldots,r_4\},\qquad i=0,\ldots,4.
\]

Every transition bag has six vertices. Its first bag is joined to \(R\), and consecutive transition bags are joined. Attach the leaf bag \(\{r_i,a_{j,i},z_{j,i}\}\) to \(B_{j,i}\). Every matching or subdivided edge is covered; all arm clique edges are covered in \(B_{j,4}\). Each root occurs on connected initial segments of the arm paths, each arm vertex on a connected terminal segment, and each new vertex in one leaf bag. The decomposition has 31 bags and 30 tree edges. Hence \(\operatorname{tw}(G)\le5\).

For the matching lower bound, take one branch set containing all roots and the entire first arm. It is connected. Take the five vertices of a second arm as five singleton branch sets. The singletons form a clique, and each has a direct matching edge to its root in the large branch set. These are six pairwise adjacent, disjoint connected branch sets, giving a \(K_6\) minor. Hence

\[
\operatorname{tw}(G)=5.
\]

Only the upper bound is needed to disprove the conjecture, but the stated equality is correct.

## 3. The line-graph minor is exact

Label each of the 60 edge copies of \(F\) separately. A clique edge or retained matching edge corresponds to a singleton vertex of \(L(G)\). A subdivided matching copy corresponds to the two line-graph vertices of its two-edge path; they are adjacent because the path edges meet at the fresh subdivision vertex. These 60 branch sets are disjoint and connected and cover all 75 vertices of \(L(G)\).

Two distinct branch sets have an edge between them precisely when the corresponding copies of \(F\) share an original endpoint. Fresh subdivision vertices cannot introduce adjacency between different branch sets. In particular, two original parallel copies do become adjacent, as required in the line graph of a loopless multigraph. Contracting the two-vertex branch sets therefore gives \(L(F)\) exactly. Consequently

\[
\operatorname{tw}(L(G))\ge\operatorname{tw}(L(F)).
\]

## 4. Every tree decomposition has a large routing bag

Here is the lower-bound argument without silently applying a simple-graph theorem to a multigraph. In any tree decomposition of \(L(F)\), the edge copies incident with a fixed vertex \(v\) of \(F\) form a clique. Their occurrence subtrees have a common node by the Helly property for subtrees. Attach a distinct leaf port for \(v\) to that node, with a duplicate bag. Every edge copy \(uv\) belongs to all bags on the route between its two ports.

Refine nodes of degree more than three into subcubic trees of duplicate bags, prune unlabeled leaves, and suppress degree-two nodes. These operations leave a tree with exactly 20 labeled leaves and all internal degrees three. Every edge route through a retained node is still represented by an edge copy in its bag, so a lower bound on route load remains a lower bound on bag size. Suppression is important: an unsuppressed degree-two centroid would not supply three positive parts.

Choose a centroid for the unit weights on the 20 leaves. It cannot be a leaf; each component of its deletion has at most ten labeled leaves. Its three nonempty components therefore give a partition \((X,Y,Z)\) of \(V(F)\), with each part of size at most ten. Every edge copy joining different parts passes through the centroid. Its load is

\[
\frac{\delta(X)+\delta(Y)+\delta(Z)}2,
\]

because each crossing edge is counted in exactly two of these cuts. No internal edge contributes.

## 5. Complete finite arithmetic and independent reconstruction

For a subset with \(r\) roots and \(a,b,c\) vertices in the three arms, its internal edge-copy count is at most

\[
\sum_{x\in\{a,b,c\}}\left(\binom x2+2\min(r,x)\right).
\]

This upper bound is attained by choosing nested initial index sets. Since every vertex of \(F\) has degree six, the cut is six times the subset size minus twice its internal edge-copy count. The author's 1,296 count-profile cases therefore give an exact table, not a heuristic relaxation.

My independent verifier instead constructs the 20-vertex multigraph and evaluates the cuts of **all \(2^{20}=1,048,576\) subsets directly from weighted adjacency**. It does not import the author's profile formula or profile-enumeration code. It gives the same minima:

| Subset size | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Minimum cut | 6 | 8 | 10 | 12 | 10 | 12 | 14 | 16 | 16 | 18 |

For every positive size triple at most ten summing to twenty, the sum of the three tabulated cuts is at least 38. The minimum occurs for sizes \((5,5,10)\). Thus every centroid load is at least 19, and

\[
\operatorname{tw}(L(G))\ge\operatorname{tw}(L(F))\ge18.
\]

The conjectured right side is exactly

\[
\frac{(5+1)6}{2}-1=17.
\]

The strict contradiction \(18>17\) completes the original disproof. There is no unbounded parameter range or remaining mathematical case to verify.

The [independent executable certificate](../sims/linegraph_b_agent61.py) also checks the actual graph's degree sequence, every tree-decomposition axiom, the \(K_6\) branch sets, and all 1,770 pairs of line-graph minor branch sets. Its [output](linegraph-b-agent61.json) records the exact finite results. These checks cover different possible implementation errors; no optional larger companion census is needed for this verdict.

## 6. Novelty disposition and count

Scoped searches on 4 December 2026 for the exact conjecture number, authors, line-graph treewidth upper bounds, and counterexamples found the original paper and related later literature, but no earlier resolution of this conjecture. I also inspected Section 3.9 of Gurski--Weishaupt's [2025 survey](https://www.mdpi.com/1999-4893/18/7/386): it cites Harvey--Wood's bounds and does not report a resolution. The author's current publication list likewise supplied no identified prior disproof. These checks support favorable scoped priority; they are not an exhaustive bibliographic guarantee or external peer review.

The correct counting disposition, once a distinct persistent A review is published and accepted, is **one complete original disproof of Conjecture 5.2**. The different witness sizes and the later sharp-coefficient and fixed-degree companions are not separate originals merely because they occur in different files. This B review neither changes the count on its own nor upgrades unreviewed companion claims.

**Final verdict:** the original conjecture is rigorously disproved by the pinned 35-vertex simple graph. Every construction, decomposition, minor, congestion, finite-cut and strict-inequality obligation is closed. Source correspondence is exact, and scoped priority is favorable.
