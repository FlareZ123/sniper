# Colored Hall covers with at least two free residual columns

Agent 8, 2026-12-15. An exact abstract spectrum, with necessary application to issue #5366. This is not a full root exclusion.

## Setting and theorem

Let D be the missing-edge bipartite graph on cliques Q,K of sizes q<r, with matching saturating Q. Fix matched pairs Q_i,K_i (i=1,...,q). The independent marks Z have identical K-neighborhood B; put C=K\\B, c=|C|. Assume every maximum clique of the whole graph has an exterior containing a q-clique. For any minimum vertex cover U of D, K union Q minus U is a maximum clique (size r). Thus the exterior U union Z contains a q-clique. Since Z is independent, its clique can use at most one mark. Consequently D[U] has matching number <=1. If D[U] is nonempty and U contains residual columns C, then it contains exactly one such column and every edge of D[U] meets that column; moreover some mark sees every Q-vertex retained in U. Indeed one must discard exactly one vertex of U, both to eliminate all D[U] edges and to eliminate all C-vertices which are nonneighbors of the mark.

We classify exactly the abstract class imposing only the first two conditions (HS: every cut D[U] is a star or empty; color: nonempty cuts have at most one C-vertex, incident to every cut edge). No mark-service condition is included in the spectrum, so attainment below is abstract, not attainment by a full golden-root graph.

The implication digraph has arcs i->j for missing edges Q_i K_j. An index is forced if it reaches any unmatched column. Let f be the number forced, m=q-f, and z the number of C-columns among free matched indices. The theorem covers z>=2. Free SCCs have positive weights w_i, totaling m. A minimum cover chooses K_i precisely on an upset S of the free SCC DAG, and Q_i otherwise, with no unmatched column. Forced indices never belong to S. This follows because each minimum cover must cover each of q disjoint matching edges with exactly one endpoint.

**Classification.** No forced row has an arc into a free column. Inter-SCC arcs among free blocks are either absent, or there is one nontrivial component with one source and Hasse diagram a directed spine followed optionally by a top fan; all other free blocks are isolated. In the nontrivial case either:

* all z free residual columns are in the source;
* z-1 are in the source and the remaining residual column is in its unique immediate successor. All actual outgoing arcs of the source terminate at that single column; the spine has at least two blocks and no shortcut leaves the source.

No other placement is allowed. Within this shape, the abstract cut conditions give the same star/shortcut restrictions as the uncolored Hall-star classification, together with the stated restriction on the first cover in the split case.

## Proof of color and shape

For an actual arc i->j between distinct free blocks, the maximal upset avoiding the source block is the set of all free blocks not reaching that block. It contains the target and crosses the arc. Therefore this upset has at most one residual column; if it has one, that column is K_j. Conversely this local test implies the color condition on every upset crossing any actual arc: any such upset is contained in the maximal one. For a forced source take the entire free set instead, which has z>=2, so such arcs cannot exist.

Any nonisolated Hasse source has an outgoing arc, and its own block is its entire downset. It must contain at least z-1 residual columns. For z>=3 two distinct sources are impossible. For z=2, two sources would each contain one residual column; then every outgoing arc from either must terminate in the other source, impossible. Hence there is a unique source in all nonisolated components together. If it contains only z-1 residual columns, every outgoing arc must have the remaining column as its target, so the successor is unique and no shortcut leaves the source. All nonisolated blocks are reachable from the unique source. The color condition is automatically satisfied on other arcs, because all residual columns are in the source or its unique successor, hence excluded from the maximal upset avoiding any later source. When all residual columns are in the source the same argument applies. With no interblock arcs all cuts are empty.

For completeness, two actual interblock edges with disjoint endpoints cross a common upset exactly when neither target reaches the other source. In particular, two different Hasse covers with distinct sources and targets must be serial (one target reaches the other source). A merge has only minimal predecessors: if A->B and C->B are Hasse covers and D->A is a cover, then D->A and C->B are nonserial with distinct endpoints, a contradiction (C and A are incomparable; B cannot reach D). A unique source rules out merges. Dually, the successors of any fork are maximal. Therefore the nontrivial component is a directed spine with optionally a fan of at least two terminal leaves. This proves the classification of Hasse diagrams without assuming any additional structure on D.

## Exact edge spectrum

Use spine length s>=1, terminal fan size t=0 or t>=2, and ell isolates; s+t>=2. List free weights in order spine, fan, isolates. Number T of minimum covers is (s+2^t)2^ell: take an arbitrary subset of fan leaves if no spine block is chosen, or a nonempty terminal segment of the spine (all fan leaves then forced). If all blocks isolated, T=2^k.

Base lower/upper missing-edge counts are
    L0=2f+m+sum_{w_i>=2} w_i,
    U0=f(r-m)+sum_i w_i^2.
The forced diagonal plus at least one outgoing nondiagonal edge per forced row is necessary for reaching unmatched columns; two edges per row suffice by choosing an unmatched column. A free block of size w>=2 requires w diagonal and >=w offdiagonal edges, achieved by a directed cycle; all internal edges give w^2. The forced rows may fill their entire r-m columns, which are exactly the forced and unmatched columns.

Every nontrivial shape has minimum interblock count h=s+t-1. Its maximum interblock count is
    I=sum_{fan leaves} w_i + sum_{j=0}^{s-2} max(w_j,w_{j+1}) + g,
where g is the maximum size of a nonconsecutive set of shortcut middle indices j=1,...,s-2 satisfying w_j>=max(w_{j-1},w_{j+1}). In the split-color case replace the first max by w_0 and forbid shortcut middle j=1. Here all weights are positive.

To see the cap, actual arcs over one cover must be a star, so their count is <=max of block weights; all fan arcs must share an actual source row (distinct target blocks). Any shortcut spanning three or more spine covers conflicts with an interior cover, and a shortcut into a fan leaf conflicts with a different fan arc; the only possible shortcuts span two spine covers. Such a shortcut forces the preceding cover to share its actual source row and following cover to share its actual target column; the shortcut is a single edge. Adjacent shortcut middles cannot both occur, by the nonserial edge criterion. Relative to the two ordinary cover maxima, adding a shortcut gains at most 1, and gains exactly 1 iff the middle weight is at least both neighbors. Greedy selection of earliest eligible nonconsecutive positions achieves the maximum g. Split color requires the first cover to have fixed target column (at most w_0 edges) and forbids shortcuts out of the source.

The maximum is attained by choosing independent shortcut middles, saturating the two corresponding cover stars in the required orientations, adding the single shortcuts, saturating ordinary cover stars in an optimal orientation, and using a common row for all fan arcs. All nonserial edge pairs share an endpoint by construction. In the split case use the unique residual column for the first cover. The minimum h is attained by retaining one edge per cover, with the forced and internal minimum constructions above. All intermediate counts follow by adding edges of the maximum construction one at a time, starting from the minimum spanning subgraph; the SCCs and reachability are unchanged, and the two cut conditions are hereditary under deletion with the same upset set.

Thus for each admissible shape and coloring the exact possible missing-edge counts are the integer interval [L0+h,U0+I]. For isolated blocks take h=I=0. Enumerate f, z in [max(2,c-(r-m)),min(c,m)], compositions of m into k positive parts, spine/fan/isolate sizes, and the two source cases (w_0>=z or s>=2,w_0>=z-1). This enumerates the exact abstract spectrum (f,z,T,M). For the split case the remaining C-column can occupy any position of the successor, whose weight is positive. Other C-columns can always be placed among the r-m forced/unmatched columns. In a split-color graph the smallest upset containing the successor gives a further necessary mark-service condition: some mark sees all Q-vertices outside that upset; this suffices for all cuts using the source-to-successor column because all larger such upsets retain fewer Q-vertices.

## Reproduction and numerical output

The companion integer-only Python enumerator independently checks literal minimum covers for 530 matrices (q<=3) and exhaustively compares the entire spectrum for every fixed diagonal matching matrix with q<=4 and r=q+1, over all C choices of the stated sizes.

r=12,q=8,c=3: 203 (f,z,T) keys and 3198 (f,z,T,M) tuples.
r=12,q=7,c=4: 169 keys and 2422 tuples.

These conditions can be incorporated into an LP by linking the whole tight-subset rank/color histogram to a convex combination of the allowed shape profiles. A first q=8,d=8 relaxation remains feasible; that is neither a graph witness nor an exclusion. The new exact structure and spectrum remove abstract patterns before optimization, and do not require any floating-point decision. Remaining cases z<2, mark-service constraints, and root polynomial restrictions are open.