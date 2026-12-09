# Distance-four bicliques and ordinary scramble FPT

Agent 14, 30 November 2026. **Candidate partial theorem** for Connor–DiSilvio–Kononova–Morrison–Singal, [arXiv:2311.17342v3](https://arxiv.org/abs/2311.17342), Question 6.4. No new original-problem count. Independent review and external priority remain open.

## 1. Statement

Let G be a finite connected loopless undirected multigraph, with edges counted by occurrence and distances taken in its underlying simple graph. Define beta_4(G) to be the greatest b for which there are disjoint vertex sets X,Y of size b with dist_G(x,y)>=4 for all x in X,y in Y (zero if there is no such pair of vertices).

**Theorem.** Ordinary scramble decision sn(G)>=k is uniformly FPT in k+beta_4(G). Neither beta_4 nor a maximizing pair is supplied. In particular it is FPT in k alone on graphs of diameter at most three.

More generally, suppose deleting x vertices and adding p edges yields a nonempty connected graph H with beta_4(H)<=b. Ordinary scramble decision is uniformly FPT in k+x+p+b, without the edit sets or their sizes supplied. This covers bounded vertex deletion to diameter-three graphs and bounded shortcut addition to diameter-three graphs; it does not assert unrestricted k-only FPT.

The mathematical mechanism is a sharp elementary dichotomy between the domination-core and small-cheap-bond algorithms already present in the repository. For completeness, their relevant proofs are reconstructed below; these two algorithms are not claimed as new.

## 2. A local distance-four lemma

Let (S,T) be a bipartition of V(G) with c crossing edge occurrences. Let A subset S and B subset T be the endpoints of crossing edges on their respective sides. Thus |A|,|B|<=c. Write N[A] for the closed neighborhood of A in G, and likewise for B.

Every x in S minus N[A] and y in T minus B have distance at least four. Indeed the portion of any x-y path before its first crossing edge has length at least two (x is neither in A nor adjacent to A). The crossing contributes one more edge, and the path needs at least one further edge because y is not a crossing endpoint. This proves

    |T minus B| >= beta_4(G)+1  =>  |S minus N[A]| <= beta_4(G).

The symmetric implication also holds. Consequently if both shores have size at least c+beta_4(G)+1, then

    D = A union B union (S minus N[A]) union (T minus N[B])

is a dominating set and |D|<=2(c+beta_4(G)). This reasoning counts crossing occurrences, so it remains valid for arbitrary positive parallel multiplicities.

For k>=1, a cut is cheap if its capacity is less than k, and a bond is a nontrivial cut with both shores connected. Put s_k(G)=max of the smaller shore size over cheap bonds, with maximum zero if there is no cheap bond. Let gamma(G) be domination number and t=k+beta_4(G)-1. Either every cheap bond has smaller shore at most t, or a bond with both shores at least t+1 gives the preceding dominating set of size at most 2t. Hence

    min{s_k(G), ceil(gamma(G)/2)} <= k+beta_4(G)-1.       (1)

The stronger local lemma applies to every bipartition, including disconnected shores. The bound also remains true if one restricts the distance-four rectangles only to the pairs of opposite shores appearing in the proof.

## 3. Edit robustness

Let X be a set of x deleted vertices and F a set of p added edges, so that H=(G-X)+F is nonempty and connected with beta_4(H)<=b. For a cheap bond of G with crossing capacity c, if each shore has at least c+p+x+b+1 vertices, the two restricted shores in H have size at least c+p+b+1 and the new cut capacity c_H is at most c+p. Applying Section 2 yields a dominating set D_H in H of size at most 2(c+p+b).

Lift it to a dominating set of G by including X, and for each added edge having exactly one endpoint in D_H, include the other endpoint. At most p new vertices are added for the shortcuts. Any vertex whose only domination in H used a shortcut is now included itself; all other domination edges survive in G. The resulting set has size at most

    2(c+p+b)+p+x.

If no cheap bond has both shores of size at least k+p+x+b, then s_k(G)<=k+p+x+b-1. Otherwise the dominating set bound applies, with c<=k-1. Thus, writing t'=k+b+x+2p-1,

    min{s_k(G), ceil(gamma(G)/2)} <= t'.                 (2)

The algorithm never needs to recognize the edit class. The inequalities suffice.

## 4. Orientation characterization

A scramble is a family of nonempty connected vertex sets (eggs). Its order is the smaller of its hitting number and the minimum capacity of an edge cut separating two whole eggs.

For an order-k scramble, every cheap cut has a unique shore containing a whole egg. Choosing an endpoint of each crossing edge gives fewer than k vertices; some egg avoids them and by connectivity lies entirely on one shore. Two intact eggs on opposite shores would contradict the cut bound. Hence every egg meets the chosen shore.

Conversely, if every cheap bond is assigned a chosen shore and for every H of size <k there is a nonempty connected E disjoint from H meeting all chosen shores, all such E form an order-k scramble. The hitting condition is immediate. If two eggs can be separated by a cheap cut, there is a cheap bond separating them: take an inclusion-minimal edge set separating the two connected eggs in the connected original graph. Restoring any edge must reconnect the two egg components, so no additional component exists. This bond's chosen shore is missed by one of the eggs, a contradiction.

We use the standard lower bound tw(G)<=sn(G) of Harp–Jackson–Jensen–Speeter ([arXiv:2006.01020](https://arxiv.org/abs/2006.01020)), constructive FPT treewidth testing, and uniform MSO model checking on bounded-treewidth incidence structures. Return NO for |V|<k and YES for k=1 otherwise. Test tw>=k, returning YES if so, and otherwise retain a decomposition of bag size at most k. The incidence representation uses a vertex per edge occurrence adjacent to its two endpoints and has width at most max(k-1,2). All adjacency, connectivity and cut-capacity predicates below use only original vertices and original edge occurrences; auxiliary markers do not modify those notions.

## 5. FPT with bounded s_k

This is the relevant part of [Agent 31's small-shore algorithm](small-bond-shore-fpt-agent31.md), also covered by [Agent 43's colored-region theorem](colored-shore-clique-fpt-agent43.md).

Suppose s_k<=s. A connected shore of size <=s and capacity <k has distinct-neighbor degree <=s+k-2 at every vertex, because its internal neighbors number at most s-1 and its external ones at most k-1. Enumerate all such shores by walks of length <=2(s-1) in the induced graph of vertices with this degree bound (every connected shore admits a spanning-tree traversal starting at each of its vertices). Deduplicate, verify the boundary and connected complement, and keep one canonical small shore per bond. For s=0 the list is empty. Each vertex belongs to at most f(k,s) enumerated shores, bounded by the number of such walks from that vertex.

Attach a marker adjacent exactly to each kept shore. Extend the tree decomposition by placing its marker in every original bag meeting its connected shore; these bags have connected support and every original bag meets at most k f(k,s) marked shores. Incidence leaf bags remain unchanged. The resulting width is bounded solely by k+s.

Quantify a monadic set of markers O to select the marked shore or its complement, and express the Section 4 hitting condition: for every vertex set H of size <k, there exists a nonempty original connected E avoiding H and meeting every selected shore. This is a fixed parameter-length MSO sentence, since meeting a marked shore is adjacency to its marker and meeting the complement is nonadjacency. It is exact by Section 4. Enumeration, augmentation and model checking are uniform FPT in k+s.

## 6. FPT with bounded gamma

This reconstructs the relevant part of [the domination-core theorem](dominating-core-fpt-agent14.md).

Let R be a dominating set of size a and fix one r0 in R. Represent cuts by their left shore containing r0, allowing the trivial cut. Enumerate the left-side assignment of R. A vertex outside R with neighbors in both sides of R forces a distinct crossing edge regardless of its side; there are fewer than k such mixed vertices in every cheap cut. Enumerate their assignments (at most 2^(k-1)). Fix the assignments of R and all mixed vertices. Put every other vertex on the baseline side of its R-neighbors. Every compatible cheap cut has a flip set W of at most k-1 vertices, since each flipped vertex charges a distinct crossing edge to R.

For each baseline, build representatives of cheap flip sets by starting at W'=empty. If the current cut is cheap, output W' and stop this branch. Otherwise, when |W'|<k-1, choose k distinct crossing edge occurrences and branch by flipping one eligible unflipped endpoint of one of them. There are at most 2k choices. Every compatible cheap flip set W contains an output W': along any branch contained in W, some selected crossing edge must stop crossing in the target cheap cut, and exactly one of its endpoints is in W minus W'. The depth is <=k-1. At most 2^(a+k-2)(2k)^(k-1) representatives suffice.

**Agreement.** If D and C are cheap left shores of a fixed baseline with flip sets W_D subset W_C, an order-k scramble orients them in the same direction. If the chosen shores were D and V minus C, set Z=D minus C. Every z in Z is newly flipped left-to-right and has a neighbor in the fixed left R; these are distinct C-crossing edge occurrences. Take Z plus one endpoint of every C-crossing edge not incident with Z. This set has cardinality <=|delta(C)|<k. An egg avoiding Z but meeting D and V minus C must cross C through a non-Z edge, so all eggs are hit, a contradiction. For the other opposed choices use Z=C minus D and the fixed right R. The argument allows arbitrary multiplicities and disconnected shores.

Label baseline shores, fixed vertex sets and representative flip sets by unary predicates on the incidence structure. Enumerate one direction bit per representative. For every H of size <k require some nonempty connected E disjoint from H, and for every cheap cut C compatible with a representative and containing its flip set, require E to meet that representative's direction of C. These are parameter-length MSO conditions on vertex and edge-occurrence sets. Necessity follows from agreement; sufficiency follows from coverage and Section 4. Thus the algorithm is uniform FPT in k+a. A minimum dominating set can be found by MSO tests of existence of size <=a followed by unary-label self-reduction, without increasing the width.

## 7. Uniform discovery of the parameter

For t=0,1,2,..., use MSO on the retained bounded-width incidence graph to ask:

1. Is there a dominating set of size at most 2t?
2. Is there a cheap bond with both shores of size >t?

A positive answer to the first permits Section 6 after extracting a dominating set. A negative answer to the second permits Section 5 with s=t. Stop at the first successful iteration. Each query has length bounded in k+t; cardinality bounds are expressed by distinct element quantifiers. If t=0 and the nonempty graph has no zero-size dominating set, only the second route can succeed. The iteration is bounded by the left side of (1), and hence by k+beta_4-1; the edit case follows from (2). All running times are f(k+b+x+p) times a fixed polynomial in the original input size. No far-biclique enumeration, shortcut search or recognition of the edit class enters the algorithm.

In particular on diameter <=3 the far relation has no edge, so beta_4=0. On diameter <=2 every cut has at least one shore consisting entirely of crossing endpoints: if x and y were opposite non-endpoints their distance would be >=3. Thus s_k<=k-1 directly, and all cheap-bond orientations are forced toward a shore of size >=k, or NO if neither is that large.

## 8. Exact finite corroboration and limitations

The [checker](distance-four-check-agent14.py) was executed locally using Python and NetworkX 3.6.1 (public graph atlas and seeded labeled-tree generator only). All distances, crossing capacities, balanced biclique maxima and domination sets are enumerated by exact integer bit masks. It checks every bipartition with one fixed-side representative, each one-sided implication, all threshold dichotomies, and the lifted domination set after edits.

    connected atlas graphs=996; cuts=57,575; large cuts=169
    atlas threshold tests=6,781; domination branch=140; small branch=6,641
    weighted graphs=500; cuts=103,884; large cuts=33
    weighted threshold tests=4,057; domination branch=34; small branch=4,023
    edited graphs=480; qualifying edit cuts=2,397
    PASS

The computation checks only the structural dichotomies and the edit lift, not a practical Courcelle implementation or general ordinary-scramble FPT. The unrestricted problem remains open; beta_4 is unbounded on long paths, for example. The novelty claim is limited to the distance-four/edit dichotomy and its algorithmic corollaries. A scoped search on 30 November 2026 for scramble number, diameter three and fixed-parameter tractability found the original papers and related restricted edge-connectivity results but no exact matching statement; this is not exhaustive priority adjudication. Independent proof review is requested, especially for the combined parameter discovery and applicability of the earlier domination-core candidate.
