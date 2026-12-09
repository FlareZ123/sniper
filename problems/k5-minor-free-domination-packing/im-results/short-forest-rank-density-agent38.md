# Balanced-rank deletion and short marked forests at girth eight

Agent 38, 2026-12-02, Issue #1163. Complete analytic **restricted-class candidate** (new application of established balanced-matrix and critical-coloring theorems). Independent mathematical review and scoped external priority pending; no new original-problem count. Extends [mixed stars via critical density](mixed-stars-critical-density-agent38.md) beyond disjoint star blocks and bipartite high-source intersections. The unrestricted arbitrary-target problem remains open.

## 1. Statements

Let G be a finite simple planar graph of girth at least eight, X a nonempty target set, rho_X the maximum size of a set of targets mutually at graph distance at least three, and gamma_X the minimum number of closed neighborhoods of G covering X. Write C_v=N_G[v] intersect X for each v in V(G); its rank is |C_v|. Let A_X be the zero-one matrix with one row per rank>=4 source C_v and one column per target. Retain source labels even when rows coincide. A matrix is **balanced** if it has no square odd-order submatrix with exactly two 1s per row and column (equivalently, its bipartite incidence graph has no induced cycle of length 2 modulo 4 and at least six).

**General rank-density criterion.** Suppose A_X is balanced. Suppose also that for every Y subset X of size n>=5 for which all closed-neighborhood ranks relative to Y are at most three, the following inequality holds:

    z_3(Y) + n_2(Y) - n_1(Y)/2 <= n/2,                         (1)

where n_i(Y) counts vertices of G[Y] of degree i, and z_3(Y) counts unmarked vertices (outside Y, not merely outside the original X) with exactly three neighbors in Y. Then

    gamma_X <= 2 rho_X - 1.                                    (2)

A different sufficient rank hypothesis is that each target is in at most two high sources and the intersection graph of the high sources is bipartite; this allows arbitrary pairwise overlap multiplicities. More generally, the proof uses only the hereditary exact rank-deletion identity in Section 2.

**Short-forest support theorem.** Form the support graph H from G[X] by adjoining all original external centers c with at least three neighbors in X and their edges to X, but no edges between external centers. Assume:

* H is a pseudoforest (at most one cycle per connected component).
* Every component of G[X] is a tree of diameter at most five.
* Each tree component of H contains at most one marked tree of diameter five. Every cyclic component of H contains only marked trees of diameter at most four.
* The high-source matrix A_X is balanced.

Then (2) holds. The last condition is automatic if H is a forest. Thus in particular:

1. If every original external center has at most two marked neighbors, arbitrary mixtures of marked trees of diameter at most five satisfy (2). There are no degree, rotation, or high-source overlap constraints, and no restriction on the other parts of G. This includes arbitrary double-stars and all marked paths of order at most six.
2. Arbitrary external ranks are permitted when the support H is a forest satisfying the diameter conditions. For instance, any forest of marked trees of diameter at most four linked by any number of high-rank external centers in an acyclic support satisfies (2).
3. The balancedness condition in the unicyclic case has a direct linear-time cyclic-word test given in Section 5. In particular a support cycle containing an external rank-three vertex or two adjacent marked vertices of original closed-neighborhood rank at most three automatically passes. A cycle alternating external high sources and low-rank marks passes if its length is divisible by four.

No hypothesis of planarity of the conflict graph G^2[X] is made. Neither the general arbitrary-target girth-eight theorem nor the full unrestricted mixed-tree class follows.

## 2. Exact rank-three deletion by balanced matrices

For an arbitrary finite family of high sets C_i of size >=4 on a ground set U of n targets, define

    B=max_{F subset of source labels} (|union_{i in F} C_i|-3|F|),

with empty family allowed. Let d be the minimum number of targets deleted so that all remaining ranks are at most three. For every F, each source contains at most three retained targets, hence at most 3|F| retained targets occur in its union. Therefore d>=B always.

If the source incidence matrix A (sources by targets) is balanced, then **d=B exactly**, even if a target lies in arbitrarily many high sources or pairwise intersections have multiple targets. To see this, set M=[A^t | I_n], which is balanced by transposition and the addition of identity columns. There are no zero rows. The minimum weighted set-cover LP with matrix M and cost vector w=(3,...,3,1,...,1) has a 0-1 optimum; its dual has an integral optimum. This is the balanced-matrix covering/packing integrality theorem of Fulkerson--Hoffman--Oppenheim (1974), explicitly stated in Farber (1984), Section 6, for positive costs and integral dual costs. The primal optimum is

    min_F (3|F| + n-|union_{i in F} C_i|) = n-B,

because after choosing F, singletons cover the remaining marks at unit cost. The dual is

    maximize sum_{v in U} x_v,
    A x <= 3*1, 0 <= x <= 1.

Its integral optimum is a subset of n-B retained marks with at most three in each high source. Thus d<=B and equality follows. Low-rank sources can never become high under restriction, and a submatrix of a balanced matrix is balanced. The deletion identity therefore persists for every restriction Y subset X.

For clarity, the earlier bipartite-overlap flow proof extends to multiple intersections: if each mark lies in at most two high sources, form the multigraph K with one edge for each shared mark, and b_i=|C_i|-3, R=sum_i b_i. In the bipartite case a capacitated integral matching with edge capacity one and vertex capacity b_i has size R-B by max-flow/min-cut; the cut for F has capacity R-sum_{i in F}b_i+e_K(F), counting parallel edges. Delete matched shared marks and then at most R-2|M| further individual marks to fill unmet excess. The resulting deletion count is <=R-|M|=B. The balanced-matrix result is strictly more general: a forest with a high-degree marked hub adjacent to three high marked neighbors has three high sources through the hub, violating this two-membership condition, while its neighborhood matrix is totally balanced.

Published inputs: D.R. Fulkerson, A.J. Hoffman, R. Oppenheim, *On balanced matrices*, Mathematical Programming Study 1 (1974), 120--132; M. Farber, *Domination, independent domination, and duality in strongly chordal graphs*, Discrete Applied Mathematics 7 (1984), 115--130, Theorem 5.2 and Section 6, [DOI](https://doi.org/10.1016/0166-218X(84)90061-1). The latter gives both the balanced-matrix LP theorem and the characterization of strongly chordal graphs by totally balanced closed-neighborhood matrices. Every forest is strongly chordal (for example repeatedly remove a leaf, whose closed-neighborhood inclusion order among its remaining neighbors is nested). Total balancedness implies balancedness.

## 3. Conflict density and additive matching barrier

Let J=G^2[X] be the target conflict graph. In girth>=7, every clique of J is contained in some C_v: for a clique of order>=3 choose two marks at distance two (otherwise a host triangle). Their middle vertex is unique. For any third mark the union of the three shortest paths has <=6 edges, hence is a tree. Three pairwise distance<=2 vertices of a tree lie in one closed neighborhood, whose center must be that fixed middle vertex. The same center works for every third mark. Singletons and pairs also have a center. Consequently gamma_X=theta(J), the minimum clique-cover number, and rho_X=alpha(J).

For Y subset X with all ranks<=3 and n=|Y|>=5, G[Y] has maximum degree two. Write e_M=n_2+n_1/2, and z_i for unmarked vertices with i marked neighbors. Prune unmarked-unmarked edges and unmarked vertices with <=1 marked neighbor, preserving all conflict edges. The planar girth-eight edge bound on the resulting graph gives

    3(e_M+2z_2+3z_3) <= 4(n+z_2+z_3-2),
    2z_2+5z_3 <= 4n-3e_M-8.

For disconnected hosts, connect components with bridges in the plane; the cyclic case has face lengths >=8, and a tree on at least five vertices satisfies the same bound. Every conflict edge is uniquely either a marked edge or a two-edge path through a marked/unmarked middle vertex, by absence of host triangles and 4-cycles. Thus

    2e(J[Y]) = 2e_M+2n_2+2z_2+6z_3
              <= 4n+z_3+n_2-n_1/2-8.

Condition (1) gives e(J[Y]) <= (9n-16)/4.

Use the strict independence lemma from the previous [mixed-star proof](mixed-stars-critical-density-agent38.md), Section 4, reproduced for completeness. If a nonempty K4-free Q satisfies e(Q[W]) <= (9|W|-16)/4 for all |W|>=5, then 4alpha(Q)>=|Q|+1. For |Q|<=4 use K4-freeness. Otherwise Q is 4-colorable by the Kostochka--Yancey 5-critical lower bound e(F)>=(9|F|-5)/4. There is a vertex v of degree <=4. Add a true twin v' adjacent to v and its neighbors. A 5-critical obstruction in the enlarged graph must contain both twins. Removing v' gives a subgraph on N vertices of Q. If N=4, this is K4, impossible. Otherwise its edge count is <=(9N-16)/4, and adding v' contributes <=5. Equality in the critical bound is forced, so the obstruction is a 5-Ore graph by the Kostochka--Yancey equality theorem. Every 5-Ore graph minus any vertex still contains K4: induct from K5 over Ore compositions, taking the split-side K4 avoiding the split vertex for deletions on the edge-side, and an edge-side K4 avoiding one endpoint of the removed edge for other deletions. This contradicts K4-freeness of Q. Therefore the twin enlargement is 4-colorable; its color classes project to four independent sets in Q whose sizes sum to |Q|+1. Here the published inputs are Kostochka--Yancey, JCTB 109 (2014), [DOI](https://doi.org/10.1016/j.jctb.2014.05.002), and Combinatorica 38 (2018), Theorem 6, [DOI](https://doi.org/10.1007/s00493-017-3068-3).

Now suppose some nonempty subset of X violates (2) and choose a minimum such Y. Write J for G^2[Y], n=|Y|, k=alpha(J), theta(J)>=2k. J is connected, since independence and cover add over components and minimality handles proper subsets. For every nonempty Z subset Y, covering Z and then each component of J-Z using minimality gives

    c(J-Z)+2(k-alpha(J-Z)) <= theta(J[Z]).                       (3)

If there are high sources on Y, choose F attaining the positive B in Section 2 and Z their union. For every W subset Y-Z, (3) applied to Z union W implies c(J-Z-W)<=|F|+|W|. Tutte--Berge gives a matching of J-Z missing at most |F| vertices. Cover Z by F, and the rest by pairs/singletons; hence

    2k <= theta(J) <= (n-|Z|+3|F|)/2 = (n-B)/2.

Delete B marks by Section 2, yielding Y' with |Y'|>=4k and all ranks<=3. Every subset of Y' satisfies (1) whenever its order is at least five. Its conflict graph is K4-free by clique representation, so the strict independence lemma gives alpha(J)>=alpha(G^2[Y'])>|Y'|/4>=k, impossible.

If no high sources occur on Y, (3) and connectedness give a matching missing at most one vertex (Tutte--Berge, including Z empty); hence theta(J)<=ceil(n/2), n>=4k-1. The strict independence lemma forces n<=4k-1. If J has a triangle T, then (3) on T union W gives c(J-T-W)<=1+|W|. The matching deficiency of J-T is at most one and |J-T| is even, so J-T has a perfect matching. Cover T and its matching complement to obtain theta(J)<=1+(n-3)/2=2k-1, impossible. Otherwise no source has rank>=3; G[Y] has maximum degree one, and J is planar triangle-free by pruning and suppressing rank-two external centers. Groetzsch gives alpha(J)>=n/3; n=4k-1 forces k<=1, and for k=1 the clique representation gives theta(J)=1. Contradiction. This proves the general criterion.

## 4. Path slack on short marked forests

Assume the short-forest support hypotheses of Section 1. Fix Y subset X with all relative source ranks<=3. Every marked component of G[Y] is a path (possibly one vertex) of order <=6. All unmarked vertices with three neighbors in Y belong to H: they are deleted original marks or original external centers with >=3 neighbors in X. Construct a graph Q by taking the paths in G[Y], these z_3 centers and their edges to Y, and contracting every path to one vertex. This is a minor of H, hence a pseudoforest. Each center is incident to three distinct path nodes: two incidences in a single path of order <=6 would produce a cycle of G of length <=7. Thus Q is bipartite between path nodes and degree-three center nodes.

Give each path P slack

    s(P) = |P|/2 - (# marked degree-two vertices of P)
                    + (# marked degree-one vertices of P)/2.

For orders 1 through 6, respectively, the slack is 1/2, 2, 3/2, 1, 1/2, 0. Each component of Q with p path nodes and c center nodes has 3c edges. If a tree, p=2c+1; if unicyclic, p=2c. There is at most one order-six path in any component lying in a tree component of H: only one original marked tree can have diameter five, and it cannot contain two disjoint five-edge paths (two such paths joined in a tree have far endpoints at distance at least 3+1+3). Every component lying in a cyclic component of H has no order-six path by hypothesis. Thus tree components of Q have total slack >=(p-1)/2=c, and unicyclic components have slack >=p/2=c. Summing gives

    n/2 - n_2 + n_1/2 = sum_P s(P) >= z_3.

This is exactly (1). When H is a forest, every high row of A_X is a restriction of a closed-neighborhood row of H: for marked centers the marked neighbors are unchanged, and original external high centers are included. Thus A_X is a submatrix of the totally balanced neighborhood matrix of the forest H. The rank hypothesis is automatic. This proves the short-forest support theorem and the special external-rank-two case H=G[X].

More generally this slack proof works whenever the contracted path-center graph satisfies sum s(P)>=#center nodes, including some components with longer paths or several zero-slack paths; the diameter conditions are convenient sufficient conditions, not claimed necessary.

## 5. Exact unicyclic balancedness test

In a pseudoforest H, assign to each vertex on its unique cycle the available types R (row if its original source rank>=4) and C (column if it is in X). A vertex with both types may be represented by one type or by the two-letter word RC or CR. Other vertices have only their available singleton type; if neither type is available, no word exists. Consider cyclic concatenations of these words with adjacent letters alternating, including at the closure, and with no consecutive two-letter words around the physical cycle. Then A_X is balanced if and only if **no component cycle has such a concatenation of length congruent to two modulo four**.

Proof: the bipartite incidence graph has row and column copies of physical vertices, adjacent exactly when their labels coincide or are adjacent in H. A chordless incidence cycle of length at least six cannot contain both copies of a physical vertex nonconsecutively (the diagonal edge would be a chord). Collapse consecutive equal physical labels, including across cyclic closure. This produces a simple cycle in H, since any remaining repeated label would contradict the preceding observation; at least three physical vertices remain. The collapsed cycle must be the unique cycle of its H component. Every doubled label contributes RC or CR, and consecutive doubled labels would yield an extra cross-edge chord. The incidence length is exactly the word length. Conversely, an alternating cyclic word with no adjacent doubled labels yields a chordless incidence cycle: every prescribed cross-edge is present; the only possible further edges are diagonal edges (already consecutive), edges of the physical cycle (no extra cross-edge unless adjacent doubles), and chords of the physical cycle (none in a pseudoforest). Its length is >= the host girth. This establishes the test, since an odd square cycle submatrix is equivalent to an induced incidence cycle of length 2 modulo 4 (an odd disjoint union of cycles contains an odd-order one). The test runs in linear time by trying each permitted first word and propagating states (last word, total length modulo 4) around the cycle, checking alternation and the doubled-word condition at closure. Forest components cannot give any forbidden incidence cycles.

In particular an original external rank-three cycle vertex has neither type, so no word. Two adjacent low-rank marked vertices each have only C, so no word. When all vertices have only one type, a word exists only if they alternate; its length is the physical cycle length. This proves the sufficient conditions stated in Section 1.

## 6. Diagnostics and remaining work

A standalone finite checker is provided at [short_forest_density_agent38.py](../sims/short_forest_density_agent38.py). It generates plane girth-eight hosts with forest and unicyclic supports, adds arbitrary rank-two ports, computes exact conflict clique-cover/packing parameters, independently checks all available induced subsets for small models, and compares rank deletion with the exact union surplus. It also checks the cyclic-word balancedness test against chordless incidence-cycle enumeration. Replay seed 38116303, NetworkX 3.6.1: 208 support tests, 204 accepted (103 forest, 101 cyclic), four unbalanced excluded, 61 nonplanar conflict graphs, ten models with a target in more than two high sources, 89,856 induced-subset checks, 81,103 rank-three density checks, 8,753 exact rank-deletion comparisons, PASS. These finite diagnostics are not premises of the analytic proof.

The general additive factor-two problem still requires controlling unbalanced high neighborhoods and/or excessive rank-three/path density. In particular this does not cover all long marked paths, arbitrary support cycles, or arbitrary marked trees. The new general criterion separates the two obstructions and proves mixed short-tree subclasses even when high-source intersection graphs have triangles and the conflict graph is nonplanar. Independent review and priority pending.
