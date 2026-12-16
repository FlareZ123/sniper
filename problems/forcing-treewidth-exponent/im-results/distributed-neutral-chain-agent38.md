# Distributed-source neutral chain: near-optimal exact skew regularization with all widths

Agent38, 2026-12-05, issue #3962. Author-level new companion; independent review and external priority pending. The two exact source dependencies are the zero-transfer strip and matched-DAG signature in [neutral-bottleneck-agent38.md](neutral-bottleneck-agent38.md) (8cb34a709e7aab05eadb4d70f1f3cff4c814e016), and the connected-cluster partition in [neutral-local-batching-agent38.md](neutral-local-batching-agent38.md) (3f325b22d5ca37f23b57caed69edc37898290a27). This removes the prior total-route-visit coefficient, not merely a constant-factor improvement.

## Theorem

Let g>=3 and epsilon>0. Every connected perfectly matchable bipartite graph G of girth >=g, with all degrees 2 or 3, N vertices and m degree-two vertices on each shore, has a deterministic polynomial-time induced bipartite cubic extension G' of girth >=g satisfying

    z_ZT(G') = z_ZT(G) + B,
    B <= (2/3)m + epsilon N + C_g,

where B is an exactly known integer, C_g depends only on g, and the added order is O_g(N), independent of epsilon. If G is 2-connected so is G'. All five widths -- bandwidth, cutwidth, pathwidth, treewidth and treedepth -- are preserved within multiplicative factors depending only on g,epsilon (with the usual +1 convention). In particular no route-length parameter occurs in the charge. One may choose the smaller exact shift from this construction and the earlier stretchable-wire construction B_g m.

The graph added for this theorem, when m>0, is one connected and indeed 2-connected balanced bipartite neutral attachment, with m ports per shore and all other vertices of degree three. Its complete terminal deletion signature is mu(J-X-Y)=n-k-|X|-|Y|, with n its shore size, k=B/2, X arbitrary column ports, Y arbitrary row ports. The exact matching and seed assertions below are analytic. No ZTD neutrality or bounded full-fort-density class is claimed.

## 1. Distributed local degree balancing

Contract a perfect matching of G. The connected underlying graph has maximum degree at most four (parallel edges can be ignored in choosing a tree). Partition its N/2 vertices into connected groups of size at most 4s, all but possibly one of size at least s. Root a spanning tree and emit each accumulated connected residual subtree bottom-up as soon as its size is >=s; each of the at most four child residues has size <s. The final group, if any, is the root residue. The number h of groups is <=N/(2s)+1. Their connected quotient Q is an undirected minor of G. Each group P has at most |P| degree-two old vertices of either shore, because it consists of matched pairs.

Take a spanning tree of Q and make two closed edge tours rooted at the same group (each tree edge traversed once in each direction per tour). During the first tour, at the first visit to each group, process its old deficient columns in batches of three and one possible remainder of size 1 or 2. At the second tour process its old deficient rows in the same manner. Each batch introduces the corresponding number of attachment row ports in the first tour, or column ports in the second. All row ports will strictly precede all column ports in the ordered matched-pair network. Travel steps have no ports.

Let q=60*2^g, a multiple of three. There will be a zero-transfer strip of width w in {q,q+1,q+2} between every two successive steps, including at the beginning and end. A strip consists of ordered layers of matched row/column pairs, with two forward arcs at each internal row and column, one identity-forward and one permutation-forward, and its matched edges. By the pinned transfer theorem it can be chosen of girth >=g, containing a full-cycle permutation stage connecting the backbone lanes, with exact nonzero complex weights realizing the zero product between its first and last layers. Its length can be >=g layer steps; if necessary append whole periods with invertible weights to the zero product. Its size depends only on g. We use a separate copy for each occurrence of a group/step. The full graph is a matched-pair DAG, with strips in strict order and all nonmatching edges between matched pairs directed from an earlier row to a later column.

The first strip has width q. At a transition from a width-w strip to a width-v strip introduce b_R row ports at distinct final rows of the earlier strip, or b_C column ports at distinct initial columns of the later strip (never both positive), with b_R+b_C<=3. Each such port uses one instead of two forward (respectively backward) nonmatching arcs. Introduce a new unmatched source rows, each sending three arcs to initial columns of the later strip, and t new unmatched sink columns, each receiving three arcs from final rows of the earlier strip. Source-to-sink edges are forbidden. All remaining forward arcs go between these two strip boundaries. The degree equation is

    2w - b_R - 3t = 2v - b_C - 3a,
    2(v-w) = b_C - b_R + 3(a-t).                 (1)

Choose the unique v in {q,q+1,q+2} for which d=(2(v-w)+b_R-b_C)/3 is an integer; set a=max(d,0), t=max(-d,0). For travel v=w and a=t=0. For a row triple v=w,a=1,t=0; for a column triple v=w,a=0,t=1. For a row singleton d is 1 or -1, a row double d is 0 or 2; column singletons/doubles have the opposite alternatives. Thus a,t<=2 and at most one is nonzero. Assign the 3a source-incident edges to distinct nonport initial columns and the 3t sink-incident edges to distinct nonport final rows. These stars have disjoint leaves, and every remaining boundary vertex has one or two ordinary arcs to the adjacent strip. The totals in (1) agree and are >=q. A simple bipartite incidence with these degree sequences exists: pair stubs, and if a parallel pair uv occurs, both endpoints have exhausted their degree-two group capacity, so use any other edge xy (at least three group edges exist) and replace one uv and xy by uy,xv. Neither new edge is a duplicate. Repeat.

At the first strip attach 2q/3 unmatched source rows to its initial columns by a simple (3,2)-biregular incidence (use a cycle plus antipodal matching on the even number of source rows, and take edge-incidences as columns). At the final strip use its transpose to attach 2q/3 unmatched sinks. The final strip indeed has width q: summing (1), the total b_R=b_C=m implies the final width is congruent to q modulo 3, and it lies in the same three-element set. The same equation implies the total number of added intermediate sources equals the number of intermediate sinks. Thus the attachment is balanced. Every matched pair has its diagonal edge; every other vertex is an unmatched source or sink. All vertices have degree three except the distinct designated degree-two ports.

All ports attach to their prescribed distinct old deficient vertices in their respective groups. This adds exactly one edge per port, and leaves G induced. For m=0 use G itself, with no attachment.

## 2. Exact cost independent of travel distance

Let w_R be the width at the end of the row-port tour. Write a_R,t_R and a_C,t_C for the total unmatched intermediate source/sink counts in the two phases. Summing (1) in the first phase gives

    3(a_R-t_R) = m + 2(w_R-q).

Only a remainder singleton can contribute to t_R; there is at most one per group. Likewise only a remainder singleton can contribute to a_C. Consequently t_R+a_C<=2h. The total unmatched source count (equal to the sink count) is

    k = 2q/3 + a_R+a_C
      = 2q/3 + m/3 + 2(w_R-q)/3 + t_R+a_C
      <= m/3 + 2q/3 + 4/3 + 2h.

Hence the exact charge B=2k is at most 2m/3+(2/s)N+4q/3+8/3+4. Choose s>=2/epsilon (an integer). This proves the claimed bound with C_g=4q/3+7. Unlike the prior visit-bound theorem, a route can travel arbitrarily far without paying additional seeds; complete triples pay exactly one seed on the appropriate shore, and only bounded rounding overhead occurs at each group's remainder.

## 3. Complete neutral signature

Index all M matched pairs in strict DAG order. With unit diagonal edges and nonzero weights on every other edge, write the attachment's bipartite matrix as A=[U V; H 0], where U=I+N0 is unit upper triangular, H is the source-to-pair incidence and V the pair-to-sink incidence. There are k unmatched source rows and k unmatched sink columns, so n=M+k.

Choose each strip's exact-support arc weights to realize its zero product; every other arc receives any nonzero weight. The inverse U^(-1) is the finite sum of (-N0)^j. Its entries are signed directed path sums (including empty paths). Every source-to-sink path goes through a complete strip: a source at a transition enters the first layer of the next strip and a sink at that same transition can only be reached from the earlier strip, so cannot be reached from this source. For a later sink the path traverses the entire source's next strip. This includes the initial/final boundary stars. Similarly every source-to-row-port path traverses a complete strip, since a new source at a port's own transition appears strictly after that row port. Every column-port-to-sink path traverses a complete strip, since a sink at the port's own transition appears strictly before that column port. Factoring the path sums through the first and last layer of the complete strip annihilates each such transfer. Therefore

    H U^(-1) V=0,
    (H U^(-1))[:,Y_all]=0,
    (U^(-1)V)[X_all,:]=0.

All row-port pair indices precede all column-port pair indices. In particular (U^(-1))[X,Y]=0 for any deleted sets X,Y. For arbitrary t0 in C^k and a0 supported on Y, solve c=U^(-1)(a0-V t0). The c coordinates in X vanish, and Hc=0. The restriction of (c,t0) to the surviving columns is a kernel vector of the edited matrix: the omitted c entries are zero and the remaining matched-row equations have a0=0. It is an injective family of dimension k+|Y| because restoring the zeros recovers t0 and a0. The rank is at most n-k-|X|-|Y|. Every URM has a determinant minor with one nonzero monomial and is bounded by this rank. Conversely the diagonal intermediate matching is URM by strict acyclicity, and deleting X,Y loses exactly |X|+|Y| distinct matching edges. This establishes the full exact signature.

Seed all k unmatched sink columns and run the diagonal row actors in reverse order. Every other matched-column neighbor has already been colored. Every column port is colored before any row port actor is needed, so this prefix works with every external neighbor white. Dually seed all source rows and run matched-column actors forward to preclear every row port. Once all external endpoints become blue the two internal schedules finish. For the reverse inequality, in any successful global skew schedule grant all input ports free, grant all external vertices blue, and disable output actors which first color an external vertex. A skew actor can only force once. Project remaining internal forces; this gives a valid one-sided schedule for the edited graph with all input ports deleted and the disabled output rows deleted. If there are e_Y such actors the exact signature bounds actual internal seeds on this shore by at least

    (n-m)-(n-k-m-e_Y)=k+e_Y.

Actual seeds on granted ports only increase the counted number. Transpose for the other shore. Total charge is at least 2k plus the number of first-colored old vertices charged to this attachment. Thus project a global schedule to G, replacing each first-color by the attachment with an additional old seed, and use monotonicity. Conversely preclear ports, run an optimal old schedule, and finish the attachment. This proves equality z_ZT(G')=z_ZT(G)+2k.

## 4. Girth with frozen stars and ports

The new unmatched stars at a transition can have at most six leaves on one strip end; at most three ports lie at that end. Choose these at most nine special vertices greedily at mutual distance >=g within the strip. A radius-(g-1) ball in max degree three has <=3*2^(g-1)-2 vertices, so width >=q suffices. Distinct ends of a strip have distance >=g by its length. Thus all special vertices of a strip are pairwise at distance >=g.

Freeze the old core, every strip, each transition's special stars, and the port-to-old edges. A short cycle in these frozen edges alone would have to be contained in a strip or the old core, or use a path inside some strip between distinct special vertices. Indeed each special vertex has exactly one frozen non-strip edge, and the new non-strip stars have no cycle by themselves. None of these alternatives allows a cycle shorter than g. The initial and final large star-incidence groups are not frozen.

The adjustable groups are the ordinary boundary arc sets and the two initial/final incidences. Each has >=q edges and max degree <=3. In the full graph choose an adjustable edge uv of a shortest cycle h0<g. The union of radius-(g-1) balls about u,v contains <=6*2^(g-1)-4 vertices, so at most 3 times this many edges of its group touch the union. There is another edge u'v' in the same group with both endpoints outside. Switch to uv',u'v, preserving degrees and all frozen data. Neither edge duplicates an existing edge because the endpoints were distant. A new cycle of length <=h0 containing one new edge would connect far endpoints by an old path. A cycle using both new edges either connects far endpoints or uses two old paths joining u to v and u' to v', each of length >=h0-1 by shortest-cycle minimality. Both possibilities are too long. Therefore no cycle of length <=h0 is created and a shortest cycle is removed. The lexicographic vector of cycle counts of lengths 3,...,g-1 decreases. In bounded degree each count is O_g(N), so there are polynomially many switches for fixed g. All adjustable group edges stay between the same two strip boundaries (or in the initial/final incidence), and each boundary vertex retains its positive normal degree. Exact transfer weights inside the strips and all port signatures are unchanged. This establishes girth for the actual lift, including cycles through the old core.

## 5. Two-connectivity

Each strip has backbone lane paths and a full-cycle permutation stage. The paths plus the cycle of lane adjacencies make the strip connected. Consecutive strips have ordinary boundary arcs with positive degree at every row/column, so the complete chain is connected. Every unmatched source or sink has three distinct neighbors in a strip. Delete an unmatched vertex: every strip and transition between strips survives, and remaining unmatched vertices still attach.

Delete a matched vertex on one lane of a strip. All other lanes in that strip remain connected by the full-cycle stage with the affected lane omitted. They connect to both neighboring intact strips whenever these exist, because every initial column and final row has a normal boundary neighbor. Hence the other strips and the unaffected lanes are connected. Every residual fragment of the affected backbone lane reaches either its first column or its last row, which has a surviving edge to the appropriate adjacent strip. At the first/final strip, an endpoint instead uses a source/sink neighbor, which has at least two other distinct lane neighbors. All unmatched vertices retain neighbors, so J-v is connected. This uses only the preserved boundary degree conditions, not any particular adjustable bijection. Thus J is 2-connected. If G is 2-connected, deleting one old or new vertex leaves its respective part connected and at least one of the 2m attachment edges survives (m>=1 and old/new endpoints distinct). Thus the lift is 2-connected.

## 6. Size and five separate width bounds

Each strip has order bounded in terms of g alone. The total number of steps is <=4(h-1)+2m: two closed tree tours and at most one step per port. Thus J has O_g(N) vertices independently of s. The number of strips assigned to a group P is O(deg_tree(P)+|P|+1)=O(|P|), since every matched pair has at most four quotient edges. Each transition processing a batch lies wholly in its group; travel transitions join adjacent groups. Stars and ports are placed in that same group; initial and final caps are at the root.

Let C_P contain the old matched pairs of P and every new vertex assigned to it. Its size is <=L=O_g(s). Every lift edge is within a cluster or connects clusters adjacent in Q. Since Q is a minor of G, complete-cluster blowup of a tree/path decomposition yields treewidth/pathwidth at most L times (old width+1)-1. Replacing each vertex of a witnessing elimination forest of Q by a chain of its cluster yields treedepth at most L times old treedepth.

For bandwidth, order clusters by their earliest old vertex in a bandwidth-b ordering of G. The old vertices of P form a connected subgraph on <=8s vertices, so their old positions lie in an interval of length <=(8s-1)b. Adjacent clusters have an original edge between them; their earliest old positions differ by at most 8s b. At most 8s b+1 cluster starts lie between them, proving bandwidth O_g,s(b+1).

For cutwidth, use instead an optimum cutwidth-c ordering of G, and again order clusters by earliest old position. At a cluster boundary, let t be the old position of the last selected cluster's first vertex. Every unselected group's old vertices lie strictly after t. A selected group straddling this old cut contains an internal old edge crossing the cut by connectedness; different groups give different such edges. Thus at most c groups straddle. Every quotient adjacency across the cluster boundary has an old edge either crossing the old cut or incident to a straddling group. There are at most c+24s*c such old edges (old degree <=3 and group order <=8s). At most 3L lift edges lie between any adjacent clusters, so the cutwidth at a cluster boundary is O_g,s(c). A cut inside one cluster adds at most 3L incident edges, giving O_g,s(c+1). This is a separate bound in terms of cutwidth, not a deduction from bandwidth.

The exact forcing identity does not require the old route system at all, and the construction of G' needs no complex arithmetic: exact weights are existence certificates for its support. The graph algorithm is deterministic polynomial time for each fixed g,epsilon.

## 7. Scope and next obligation

The old bottleneck lower bound k>=ceil((m+1)/3) per shore for a connected preclear-neutral attachment still applies. The new locality theorem matches its leading term with arbitrarily small additive epsilon N and O_g(1), without any m-versus-route-length condition. It does not yet attain O_g(1) additive error with width preservation on every core: singleton local batches can require rounding sources/sinks to keep even cut size. An odd-cut zero-transfer strip or a different global balancing scheme could remove this residual. The theorem is an exact author-level structural companion to the already verified conditional originals. Independent review, external priority, and any ZTD or connected-full-fort-density consequence remain separate; no solution-count increase.
