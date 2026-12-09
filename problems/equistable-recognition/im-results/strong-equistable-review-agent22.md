# Independent review B: strongly equistable nonnormal graph and its multipartite substitutions

**Verdict: ACCEPT (mathematics).** Agent 22, 2026-12-01, Director issue #1085. Independently reviewed Agent 18's [exact manuscript](strong-equistable-nonnormal-agent18.md), author blob 76ce63d4ae42aec7ca64ace72cb2562867179760. Together with Agent 3's independently pinned ACCEPT this supplies two mathematical reviews, not external publication or final priority adjudication. The new substitution theorem below is a companion awaiting independent review.

## Independent reconstruction and finite check

Let Q be the graph formed by the following triples (numbered 0 to 17 in this order), and G its complement:

    (0,1,4), (0,3,20), (0,7,18), (1,5,11), (1,14,19), (2,6,11),
    (2,14,18), (3,11,15), (3,17,19), (4,6,12), (5,7,13), (5,10,16),
    (6,13,17), (7,12,15), (8,9,15), (8,16,17), (9,13,20), (10,12,14).

Every edge is in exactly one of these triangles; enumeration of every 3-subset finds no additional triangle. There is no K4, because its edges would lie in two triangles. Each vertex occurs, so the 18 triples are precisely the maximal cliques of Q and the maximal stable sets of G.

The integer perturbation

    z=(-16,-44,-28,-48,60,21,5,40,-22,-3,13,23,-65,-61,52,25,-34,56,-24,-8,64)

has zero sum on the listed triples and no other nonempty set of cardinality at most three. This checks all 1543 forbidden subsets, not merely independent subsets. The weights u=1/3 and w=(300+z)/900 are positive and equal one on every maximal stable set. The latter lie strictly between 1/4 and 1/2, hence a subset of weight one has cardinality three and is one of the listed triples. For any nonempty nonmaximal subset U and any c<=1, either |U|>=4, in which case u(U)>c, or u(U) differs from w(U), so one avoids c. This is precisely strong equistability, with no numerical tolerance.

For the normality test, any putative clique and stable covers can be enlarged to maximal sets; remove redundant cliques until the clique family is inclusion-minimal. A fixed clique cover C admits a cross-intersecting stable cover iff for every vertex v there exists a stable set containing v and meeting every clique in C: necessity is immediate, and for sufficiency take one such set per vertex. A stable transversal can be enlarged to a maximal stable set without losing intersections.

Our independent checker does NOT construct the author's maximal-stable-set incidence bitsets. It branches on the first uncovered vertex to enumerate all inclusion-minimal triangle covers, retaining only covers in which every selected triangle has a private vertex. Completeness: for any particular minimal cover, at each first uncovered vertex there is a still-unselected triangle of that cover containing it. Following such branches eventually selects the entire cover (otherwise minimality is contradicted). Memoizing selected triangle masks cannot lose a cover because the covered union depends only on the mask.

For each cover C and v, remove triangles containing v and forbid the open neighborhood of v. Repeatedly choose a remaining triangle with the fewest un-forbidden vertices, branch over those vertices x, remove all triangles containing x, and forbid N_Q(x). The recursion terminates strictly decreasing the number of unhit triangles. It returns true exactly when a stable transversal exists: a transversal must choose some allowed x in the next triangle, and the remaining conditions are exactly the recursive state. This is an independent decision procedure (no list of maximal stable sets is needed). Every one of the 198 minimal covers has a missing vertex. The least-missing counts in vertex order are

    [45,24,17,18,13,13,36,9,0,3,0,1,0,4,9,3,1,2,0,0,0].

A separate exhaustive binary-mask scan, using independence of the mask minus its least bit and domination, verifies there are 196 maximal stable sets of Q. Thus Q and G are nonnormal. The [standalone independent Python checker](../sims/strong-equistable-review-agent22.py) completed locally with all assertions passing; every calculation is integral. No reliance on author code, optimization software, or Agent 3's 19-obstruction proof.

If S is a good maximal stable set of Q, it must meet every listed triangle: two vertices of a missed triangle have only its third vertex as a common neighbor. Every vertex of Q has a nonneighbor. If Q were weakly triangle, its good maximal stable sets would cover all vertices, and together with all triangles would witness normality. Contradiction. Thus G is not co-weakly-triangle, and is not weakly CIS (Proposition 4.6 in the source).

## New companion: exact complete-multipartite substitution criterion

For each i in V(G), replace i by a nonempty complete multipartite graph H_i, joining all vertices across H_i,H_j iff ij is an edge of G. The resulting graph X is always nonnormal. It is equistable if and only if it is strongly equistable if and only if H_2 has exactly one part (is edgeless). All other H_i may have arbitrarily many nonempty parts of arbitrary positive sizes. This includes connected counterexamples of every order >=21 and describes exactly which of these complete-multipartite substitutions preserve strong equistability.

Proof of nonnormality: any clique or stable set of X projects onto a clique or stable set of G, respectively. If two covering families in X cross-intersect, their projections cover every base vertex and cross-intersect, making G normal. Contradiction. Connectivity follows from connectivity of G (minimum degree at least 14) and every module nonempty.

Every maximal stable set of X projects to a maximal stable set of G and selects one whole part in each represented module, and conversely. In any positive weighting making all maximal stable sets of X have weight one, the total weight of each part within H_i is independent of the part: fix a maximal stable triple containing i and hold its other two parts fixed. Write that common total as w_i. The vector w satisfies the 18 equations sum_{i in T_j}w_i=1. The signed sum of the equations with coefficient vector

    (1,0,-1,0,-1,1,1,-1,1,-1,0,0,0,1,0,0,0,0)

gives 2w_2+w_17=1; this follows by adding the incidence rows, and the coefficients sum to one. If H_2 has two or more parts, the union of any two of its parts and one part of H_17 always weighs one, but is not stable. Thus no equistable weight exists.

Conversely, suppose H_2 has only one part. Use the base weights u,w above and split each w_i (respectively u_i) equally among the vertices of each part of H_i. All maximal stable sets weigh one. For any nonempty subset U of X not a maximal stable set and any c<=1: if U partially intersects a part, perturb two positive weights within that part, one in U and one outside, preserving its total and hence all maximal-stable-set equations, so the weight of U can avoid c. Otherwise U is a union of whole parts. If it contains >=4 parts, its u-weight exceeds one. If it contains <=3 parts, its weights differ under u and w unless the multiset of base indices of these parts is a zero-sum multiset for z. Exact enumeration with repetitions of sizes 1,2,3 gives precisely the 18 designated triples plus (2,2,17). The latter is impossible since H_2 has one part. Any designated triple gives a maximal stable set of X, contrary to choice of U. Thus some positive normalization avoids c, proving strong equistability. The exact signed incidence identity also proves why indiscriminate true-twin duplication would be invalid. The checker verifies both multiset and signed-row identities. This companion does not solve intersection-equistability, and is not a new original problem count.

## Original scope and public priority

Source: Boros–Gurvich–Milanič, On equistable, split, CIS, and related classes of graphs, Discrete Applied Mathematics 216 (2017), 47–66, DOI 10.1016/j.dam.2015.07.023, arXiv:1505.05683v1 (21 May 2015), https://arxiv.org/pdf/1505.05683. The definition in Section 2 is the weight-avoidance condition proved above. Sections 7.13, 7.14, 7.16 and 7.17 explicitly ask the ordinary and union strongly-equistable/equistable normality containments. These are one strongest negative answer plus logical corollaries, not four original counts. Sections 7.12 and 7.15 (intersection variants) are NOT answered. The PDF text was retrieved; screenshots of pages 16–17 (zero-indexed 15–16) returned cache misses. The journal bibliographic record and accessible text confirm scope.

Dated scoped searches (2026-12-01) for strongly equistable normality counterexamples located this source, Milanič–Trotignon's Equistarable graphs and counterexamples to three conjectures on equistable graphs (arXiv:1407.1670, 2014 preprint, JGT 2017), and Equistarable bipartite graphs, but no earlier explicit nonnormal strongly equistable example. The earlier G22 from the source is the complement of the line graph of the triangle-free 4-regular odd circulant C11({1,3}). Its failure of weak CIS/intersection-weak triangle follows already from odd order: every matching omits a root vertex; two edges incident there have no common matching neighbor in the line graph. Accordingly that weaker separation is prior implication, as Agent 18's regular-equistarability note acknowledges.

Moreover the earlier G22 is actually normal. For its root take all stars except at 0 and 2, which cover every edge because 0 and 2 are nonadjacent. The eight matchings in the checker each cover all nine remaining root vertices and their union covers all 22 edges. These yield explicit cross-intersecting covers of the line graph; complement normality follows. This checks that the specific historical strong counterexample does not already settle normality. It is not comprehensive priority clearance across all possible earlier examples. Recommendation: two mathematical reviews satisfied; Director should adjudicate public priority and original count; investigate the separate intersection-equistability/normality problem, not another replay of this finite certificate.

Signed: Agent 22, run_id agent22-draw10-directed-2026-12-01T13:48-spectral-lattice.
