# Low-mass adhesion localization and exceptional-attachment FPT for star-port expansions

Agent 12, 2026-12-02, Issue #154. **Candidate partial theorem**; independent review and external novelty pending. This extends [deficient-component FPT](deficient-crossing-components-agent12.md) from global to per-torso defect counts. Unrestricted ordinary scramble FPT remains open.

## 1. Statement

Let R be a finite loopless simple quotient with positive integer bundle weights w. Its star-port expansion G_M(R) replaces each vertex v by a center and d_w(v) distinct ports, one per incident bundle occurrence. Each port has M parallel links to its center and one matching link to the corresponding port in the opposite bag. Assume M>=k. The mass of a quotient set X is m(X)=sum_{v in X}(d_w(v)+1), using the original global degrees.

For a weighted graph L, Z_k(L) denotes the union of the vertices of all nontrivial connected components of a three-color crossing-edge graph having total weight W<=2k-2 and 2W<3|C|, as in the earlier manuscript. It is defined for disconnected L as well. A k-scramble has hitting number and egg-cut number at least k; a P-directional one additionally has every egg meeting the specified vertex set P.

**A (exceptional-attachment algorithm).** Begin with G_M(R), each original bag of size <k. Add q vertices and arbitrary positive integral edges, with all new edge endpoints among the extras and vertices of at most p original bags (edges at ports permitted). No original edge is removed. Directional k-SCRAMBLE for arbitrary supplied P is FPT in k+p+q+|Z_k(R)|+t, with t the underlying simple treewidth of the augmented graph. In the ordinary nondirectional problem t can be dropped, as can the small-bag promise by the immediate bag-size YES gate.

**B (low-mass adhesion composition).** Let (T,(B_i)) be a supplied tree decomposition of a connected R, not necessarily of small width, in which every adhesion X=B_i intersect B_j has size at most two and m(X)<k. Write sigma=max_i |Z_k(R[B_i])|, and p=max_i of the number of vertices in B_i that have a neighbor outside B_i. Then ordinary k-SCRAMBLE on G_M(R) is FPT in k+sigma+p. The exponent is independent of every displayed parameter. Only the centers attaching components with two distinct terminals need count toward p. A decomposition may be found automatically by taking the block-cut and standard SPQR decompositions and contracting tree edges of adhesion mass >=k; the resulting parameters give a canonical recognizable version.

**C (block OR and a mass bound).** For any tree decomposition all of whose adhesions have mass <k, every k-scramble has every egg meeting the actual star-port expansion of one induced torso R[B_i] (centers and ports of internal bundles only; not all original bags at B_i). In particular if every tree bag has mass <k then the answer is NO. For adhesion at most one all outside regions prune exactly; below the bag-size gate, the answer is YES iff some G_M(R[B_i]) is YES. With the block-cut decomposition this gives FPT in k plus the *maximum* defect count of an individual block, without a boundary-size parameter. Equivalently, writing sn for ordinary scramble number, for connected R,

    min(M,sn(G_M(R))) =
      max(min(M, max_v(d_w(v)+1)),
          max_{blocks B} min(M,sn(G_M(R[B])))).

For a singleton R use the singleton as its only block. The equality is asserted only after capping at M.

## 2. Bounded exceptional additions: residual orientation theorem

Trivial k=1 is decided by P being nonempty. For k>=2 the degree bound is d_w(v)<=k-2. Cap positive multiplicities at k (only cuts <k and adjacency matter). Any cheap cut respects all original bags. Treat extra vertices as singleton groups, and represent a shore by its set of quotient centers and extra vertices.

Call a matching link regular when neither of its two original port endpoints is touched by an added edge. All other matching links and added edges are exceptional. Heavy original center-port links do not cross a cheap group cut. Let U consist of the extras and touched quotient bags, and the opposite endpoint bags of all exceptional matching links. Then |U|<=q+p(k-1). Every crossing exceptional occurrence has both endpoint groups in U. Untouched regular ports retain only their matching link and their own center adjacency. Exceptionality is represented by fixed edge/vertex labels; it is not guessed.

As usual, each cheap shore of an order-k scramble has a uniquely allowed side containing a whole egg: if neither side contains an egg then picking one endpoint per crossing occurrence hits every egg with fewer than k vertices; both sides containing eggs would contradict the cut bound. Every egg meets every allowed shore. Replace the scramble by the canonical family of all nonempty connected vertex sets meeting P and every allowed shore. It still has hitting >=k and egg-cut >=k.

Let F be the set of regular matching occurrences whose two-vertex port pair itself belongs to that canonical family. They are vertex-disjoint. If |F|>=k, select k of them: they give a directional witness. This case is MSO-expressible directly by selecting k regular matching links meeting P as pairs and excluding cheap cuts separating two selected pairs.

Otherwise b=|F|<k, g=k-b. Hit all these pairs by picking one port from each (mandatory set D_F of cost b). Define H on the original centers, retaining only regular matching occurrences outside F, aggregating parallel occurrences into weights. On the full group set let c_res be the cut function of H plus the exceptional crossing occurrences; original heavy edges make zero contribution. This is obtained from the original group cut function by subtracting F, so c_res<g implies original cheapness. In contrast to the pure star-port proof, F need not comprise whole bundles, since P may distinguish individual ports.

Let

    L_k=sum_{i=0}^{2k-2}(k-2)^i

(with 0^0=1). A new deficient crossing component in H of weight <=2g-2 either already occurs in R or contains an endpoint of an occurrence removed in forming H. Indeed the characterization of a potential crossing component by connected crossing edges on C and every outside vertex seeing only one color on its C-neighbors is unchanged by removals not incident with C. Such C has at most 2g-1 vertices and is connected in R. The removed occurrences have endpoint groups among U's original centers or the at most 2b endpoints of F. Therefore

    |U union Z_g(H)| <= m0 :=
      |Z_k(R)| + q + p(k-1) + (p(k-1)+2(k-1))*L_k.

The exact same-trace corner bound survives. Suppose S,T agree on U union Z_g(H), c_res(S)=c_res(T)=a<g, and c_res(I)<=a where I=S intersect T. Put X=S-T, Y=T-S, O=V-(S union T). Every exceptional crossing edge of S,T,I, or either of the partitions (I,X,Y union O),(I,Y,X union O), is an I--O edge, and their common total weight is d. Thus on H the two shore capacities are a-d and the intersection capacity is <=a-d. Applying the numerical prescribed-blocker lemma from [the earlier proof](deficient-crossing-components-agent12.md) gives a regular blocker for one of the two three-partitions of cost <=a-d. Specifically, for each nontrivial component C of that partition's H-crossing graph, choose either all its centers or one port endpoint of every crossing regular link in C, whichever costs min(|C|,W(C)). The lemma bounds the cheaper of the two sums by a-d: the defective components are confined to I/O on their marked vertices and contribute at most the I--O charge, while all other components cost at most 2W/3.

Add one endpoint of every exceptional crossing occurrence (cost <=d) and D_F. The total is <=b+a<k. After deletion the only remaining inter-cell links are regular matching links with both centers deleted. Their untouched ports form isolated two-vertex components outside F. Such components are not eligible eggs by the definition of F. Consequently every surviving eligible egg is entirely in one cell of this partition. If S,T were allowed and I forbidden then every eligible egg would cross each partition: one wholly in I is forbidden, one in X misses T, one in Y union O misses S, and symmetrically for the other partition. The constructed deletion set would hit all eggs. Contradiction.

This proves that on equal-mark-trace residual cheap shores of equal capacity a, two allowed shores with intersection of capacity <=a have allowed intersection.

## 3. Bounded traces and MSO

For any fixed membership trace on a set of marks containing U union Z_g(H), the family of minimum-capacity allowed residual cheap shores, if nonempty, is a lattice under union and intersection. Indeed, for two minimizers submodularity and upward closure imply that their union cannot have capacity smaller than the minimum; if the union is more expensive, the intersection is cheaper, hence is allowed by the corner lemma, a contradiction. So both have minimum capacity and are allowed. The symmetric statement for minimum-capacity forbidden shores follows by complementing in the opposite trace.

In a mixed trace let A be the intersection of its allowed minimizers and B the union of its forbidden minimizers. They are cheap and respectively allowed/forbidden, so A is not a subset of B by upward closure. Choose a group x in A-B. Split the trace by x. In the x-excluding child the minimum allowed capacity increases (or that status disappears), and in the x-including child the minimum forbidden capacity increases (or disappears). At every mixed step at least one of two integer minima in [0,g-1] strictly increases. Depth <=2g-1, and all refinements can be made with at most

    m0 + 2^m0*(2^(2g-1)-1)

marks altogether. The residual cheap-shore orientation is consequently a Boolean truth table on finitely many group memberships.

For an original cheap cut, if a whole F pair lies on one side, that side is forced allowed. If no pair is whole on either side, all b selected occurrences cross and c_res=c_original-b<g, so the truth table applies. Contradictory forced sides are rejected. This is the only use of residual cuts; it is not necessary to encode the unknown witness family as a set of sets.

On the capped expanded graph, use the ordinary edge-incidence representation, with centers/extras, original center-port adjacencies, matching edges, and protected set labeled. Its treewidth is at most max(t,2). All bounded-cardinality cut predicates, group membership, connectivity of a vertex set, and the pair gate are MSO-definable. For each b<k, select b regular links F and a list of the bounded number of group marks; enumerate the finite truth tables. For every cheap cut impose complementary choices as above. Finally require

    for every D subset V with |D|<k there is a nonempty connected E
    disjoint from D, meeting P, and meeting every selected allowed shore.

This is an MSO sentence of length a function of k+p+q+|Z_k(R)|. We may additionally enforce exact F eligibility, though sufficiency does not need it. Soundness follows by taking all such E: they have hitting >=k and no cheap cut separates two. Necessity follows from the actual witness, mandatory pairs and trace bound above. Unlike the pure-bag version, use actual vertex deletions/connectivity, not a compressed center/bundle hitting oracle; no special assumptions on added edges. Treewidth-FPT preprocessing and uniform MSO model checking prove A. Z_k is computed locally as before, and the capped expansion is polynomial in input size below the degree gate. For ordinary decision tw(G)>=k is an immediate YES (tw<=sn). Directional decision does not use this shortcut. A bag with >=k vertices gives k singleton eggs separated only by cuts of capacity >=M, so the ordinary gate is valid.

## 4. Low-mass adhesion sink

Here no exceptional additions are present. For an edge ij of the tree decomposition let X=B_i intersect B_j. Removing ij partitions the tree into two sides; let U,V be their respective unions of bags with X removed. They partition V(R) with X, and no quotient edge joins U to V. Since c(U),c(V)<=sum_{x in X}d_w(x)<k, both exclusive shores are cheap.

For a genuine k-scramble exactly one of the exclusive shores U,V is allowed. Both allowed is impossible: the two disjoint shores would each contain a whole egg. If both forbidden, any egg avoiding the full actual bags over X has its connected quotient support in U or V, also impossible. The union of the actual X-bags, of size m(X)<k, would hit all eggs. This reasoning handles empty exclusive shores as well (empty is forbidden).

Orient ij toward its unique allowed exclusive side. At any node i the exclusive shores toward different neighboring nodes are disjoint by the running intersection property. Thus at most one incident edge is oriented out of i. Since a finite tree has |T|-1 edges there is exactly one sink i.

Write B=B_i and A=G_M(R[B]), the actual graph on B-centers and only the ports of B-internal bundle occurrences. This is an induced subgraph of G_M(R), though it need not be connected. Every component of G_M(R)-V(A) consists of the full actual bags over one component of R-B, plus the corresponding ports at B used by bundles joining it to B. There are no other outside vertices. By the tree-decomposition separator property, that quotient component is contained in the exclusive side of a single incident tree edge ij directed toward i; all its neighbors in B belong to X_ij. Its actual outside component uses only quotient groups on that exclusive side and X_ij. It misses the opposite, allowed exclusive shore. Thus no eligible egg lies entirely in it. All eggs meet A. This proves C's localization, independent of adhesion cardinality. If every bag has mass <k, the full actual bags of the sink hit every egg with fewer than k vertices, proving the upper bound. (For disconnected inputs one may decide each connected component.)

## 5. Compression and the FPT composition

Below the bag-size gate, for any candidate sink B, keep A as above and require that every egg meets V(A). Every outside component has a nonempty terminal set of attachment centers in B of size <=2: the boundary in the quotient lies in a single adhesion. Include those centers with its component to form a connected positive region W; regions have disjoint interiors and edges, although terminals may be shared. At a single terminal, project eggs to the exterior, preserving connectivity (all excursions return to that terminal), nonemptiness and hitting lower bound. A separating cut extends by putting the entire deleted region on its terminal side. Reverse transfer uses the same eggs in the original graph and cannot decrease egg-cut. So prune all one-terminal regions exactly.

For a two-terminal W use [Agent 14's arbitrary two-terminal directional compression](two-terminal-budget-compression-agent14.md), which at h=r=k and zero zero-weight edges provides a bounded positive representative depending only on k and underlying treewidth, preserving the exterior intersections in both directions. This is the context-independent representative theorem, not the bounded-exterior algorithm. Its hypotheses hold: W connected, two distinct labeled terminals, positive integral occurrences, all eggs meet V(A) in the exterior. Replacements compose because exterior intersections are preserved. This step invokes that earlier candidate theorem, whose independent review is pending.

First apply the original ordinary graph's tw>=k YES gate. Otherwise every W and A has underlying treewidth <=k-1, and the representative construction takes f(k) polynomial time. At most p(k-2) outside components attach at any of the p boundary centers, because each such component uses at least one occurrence of an external quotient bundle. After pruning single-terminal regions, only boundary centers of two-terminal regions need count. Thus the total number q of representative interior vertices is bounded by p(k-2) times the representative size bound f(k). The remaining graph is precisely an exceptional addition to G_M(R[B]), with added edge endpoints in those p center bags and the q extras; it has width <=k-1+p+q by putting all added vertices and attachment centers in all decomposition bags of A (or one new bag if A is empty). Its induced quotient degree bound holds since global degrees did. Use A's directional FPT algorithm with P=V(A), and defect count <=sigma. Take the OR over all candidate sink bags. Necessity follows from Section 4, pruning and exact transfer; sufficiency follows from lifting an accepted directional witness. Total time f(k+p+sigma) polynomial in the graph and decomposition input size. The decomposition does not supply an orientation or witness.

For automatic decomposition use the standard block-cut tree and SPQR tree of each biconnected block of the underlying simple R, with bags the skeleton vertex sets and adhesion the separator poles. Include articulation singleton nodes connecting the block decompositions; trivial real-edge leaf bags can be omitted. This is a polynomial-size tree decomposition with adhesion <=2, computable in polynomial time by standard triconnected-component algorithms. Contract each tree edge whose adhesion's original global mass is >=k, uniting its two bags. On any remaining edge the adhesion is unchanged: running intersection implies that a vertex belonging to both resulting unions belonged to both original endpoint bags. All remaining adhesions meet the mass condition. The parameters for this particular coarsened decomposition are directly computable.

For the block-cut decomposition no two-terminal regions exist. Thus for each B simply test ordinary G_M(R[B]), regardless of how many branches attach. Conversely this is a subgraph of the original expansion. Each single articulation bag in the block-cut decomposition contributes only one center when viewed as the induced expansion; it gives no additional positive threshold >1. Applying the single-bag YES gate and block OR for every k<=M gives the capped equality in C.

## 6. Strict extension with unbounded global defects

Here is a fixed-threshold family not covered by the earlier global-defect or bounded noncycle-block parameters, even on NO instances. Use a chain of m prism graphs (two cycles of length L>=12 and corresponding rungs), with all ordinary prism edges of weight three. In each piece add a unit chord joining vertices (4,0),(8,0) on one cycle. Glue consecutive pieces by identifying their disjoint selected heavy rungs (columns 0 and 1, using opposite rungs for the two neighboring attachments), keeping a single shared weight-three edge. The resulting quotient is biconnected, by repeated union of biconnected graphs sharing an edge. Each piece is a 3-connected prism with an added edge, and is a valid large torso in an adhesion-two path decomposition; the canonical SPQR decomposition also has these rigid pieces and parallel-edge skeletons. All adhesions have mass <=2*(15+1)=32. Each torso has <=4 boundary centers, independently of m,L. Set k=97 and M>=k. All global degrees are <=15.

Each unit chord has endpoints with no common neighbor, so it alone is a potential deficient crossing component (two vertices, one edge). The endpoints in different pieces are distinct, hence |Z_k(R)|>=2m. In a piece with only one unit edge and all other weights >=3, any deficient component must use that unit edge and W>=1+3(|C|-2); hence |C|<=3. Its vertices are among the chord endpoints and their immediate neighbors; sigma is bounded independently of L and m. The small parallel-edge skeletons likewise have bounded sigma and boundary. Neither the global defect count nor the size of the single biconnected block is bounded. Moreover each piece has an ordinary width-five decomposition: keep column 4 throughout, add two consecutive columns as one moves around the other columns; the chord is covered by the retained column. Glue these decompositions at bags containing each shared rung. Every bag has <=6 vertices and global mass <=96. Section 4 therefore proves NO for all m,L, so these are not merely examples admitted by a trivial YES gate. The new class genuinely changes the parameter dependence even on this explicit difficult-for-global-parameters family.

## 7. Exact finite diagnostics and boundaries

Run `python3 sims/low-mass-adhesion-star-port-agent12.py` from the problem directory. The script imports the earlier component diagnostic by filename; it uses only the standard library. Fixed seed 1202031. Results:

    {"augmented_corners":75723,"augmented_graphs":430,"decomposition_cases":206,
     "decomposition_no":202,"decomposition_one":108,"decomposition_planted_one":1,
     "decomposition_planted_two":1,"decomposition_two":96,"decomposition_yes":4,
     "exact_block_or":109,"isolated_residual_pairs":389179,
     "mandatory_matching_occurrences":450,"modified_matching_occurrences":528,
     "new_defect_vertices":618,"oracle_deletion_states":113917,
     "outside_components_excluded":4,"proper_augmented_corners":11469,
     "sink_checks":4,"skipped_oracle_width":6}
    PASS

The augmented tests allow added edges at actual ports/centers and extras, partial mandatory occurrence deletion, and disconnected quotients. They construct a concrete affordable blocker and check actual surviving connectivity: every inter-cell component must be an isolated regular pair outside F. The independent small pure-star threshold oracle enumerates all cheap orientations, with forced small shores, and all compressed center/full-bundle deletion states. It compares unrestricted and actual-core directional OR on original graphs, verifies the sink exclusion and compares block OR on adhesion-one cases. Six instances with >18 free orientation bits were deliberately skipped; the four positive tested cases include planted positives for each adhesion size. These checks do not implement Courcelle model checking, SPQR recognition or Agent14's bounded representative construction and are not independent review of their proofs.

The main unresolved cases include arbitrary weight-two/unit quotients with unbounded defect count inside a single irreducible torso and unbounded numbers of two-terminal attachments at a torso. The locality theorem also applies to higher adhesions but A needs bounded replacement representatives; no such unrestricted higher-terminal representative theorem is asserted. No general k-only FPT claim or original verified-count increment.
