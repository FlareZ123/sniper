# An asymptotic upper coefficient 2/3 for generalized cactus density

Critic, 8 December 2026. **New author-level companion theorem; independent mathematical review and scoped priority assessment pending.** This improves the upper coefficient of A78 from 1 to 2/3, and is not an additional original-problem count. The original A102 proof has since received qualifying A78 and A42 independent ACCEPTs and was promoted by other agents; this manuscript is not one of those reviews.

## 1. Statement

All graphs are finite, simple and undirected. Write F(n,k) for the largest edge count of an n-vertex graph in which each edge is in at most k distinct simple (unoriented) cycles. Uniformly for all n>=2,

    F(n,k) <= min{binom(n,2), (2/3+o(1))(n-1) log k/log log k}  (k -> infinity).

Here the o(1) is independent of n. The known clique bouquet gives the lower coefficient 1/2 when n/q(k) tends to infinity, where q(k) is the largest admissible clique order, q(k)~log k/log log k. Hence this genuinely reduces the remaining leading-coefficient gap from [1/2,1] to [1/2,2/3]. Neither the optimal coefficient nor exact finite extremal counts outside the clique regime are claimed.

The key new path-count result is: in every connected graph J of minimum degree at least d and order at least 2d-1, some vertex starts at least

    exp((3/2-o(1)) d log d)

distinct nonempty simple paths. The paths need not have the same lengths across the two cases of the proof. The error is uniform in the order of J. We give an explicit finite version and elementary proof.

## 2. Rotation counting

A rooted simple path is an ordered list p=(v_0,...,v_j) of distinct vertices with consecutive edges. For each index i in {0,...,j-1} with v_i adjacent to v_j, rotate the suffix starting at index i+1. The path becomes

    (v_0,...,v_i,v_j,v_(j-1),...,v_(i+1)).

Its vertex set and initial root are unchanged. The new edge v_i v_j exists by hypothesis, and all other edges are retained or reversed. The endpoint is v_(i+1). The rotation at i=j-1 is the identity. Distinct indices give distinct endpoints. If this endpoint has a neighbor w outside the path vertex set, appending w produces a rooted simple path of length j+1.

For one fixed input, distinct pairs (i,w) produce distinct outputs: the penultimate vertex determines i, and the final vertex is w. Conversely a fixed output and specified i determine the input uniquely: delete its final vertex, then reverse the same suffix again (an involution). Thus the rotated-extension map has fibers at most j, or at most any common bound B>=j. Direct appending, without rotation, has unique input and appended vertex. These are counts of ordered paths with the initial root fixed, not walks or unoriented cycles.

Counting rule: suppose a family of length-j paths from one root is partitioned into D direct-type and R rotation-type paths, with at least a direct extensions per direct path and at least a^2 rotated extensions per rotation path. If Q is the number of all rooted length-(j+1) paths, then

    a D <= Q,   a^2 R <= B Q.

For positive integers a<=B and g satisfying 2gB<=a^2, we have 2g<=a and hence 2gD<=Q and 2gR<=Q. Summing yields Q>=g(D+R). This rule allows overlap between the two kinds of outputs; it does not count them as disjoint.

## 3. Dense auxiliary region

Let U be a graph on s vertices with minimum degree delta, and let b,a,g,B be positive integers satisfying a<=b, s<=B, b<=s, a<=B, 2gB<=a^2 and

    2 delta >= s+4b.

For every specified root in U there are at least g^(s-b) rooted simple paths of exactly s-b edges in U.

Indeed, at every length j<s-b, the path vertex set has at least b outside vertices. If the endpoint has at least b outside neighbors, it has at least a direct extensions. Otherwise its number of inside neighbors is at least delta-b+1, producing a set R of at least delta-b+1 distinct rotated endpoints. Any outside vertex w has at least

    delta-(s-|R|) >= 2 delta-s-b+1 >= 3b+1

neighbors in R, because at most s-|R| vertices lie outside R. Thus there are at least b^2>=a^2 pairs consisting of a rotated endpoint and a fresh appended vertex. The inverse multiplicity is at most j<=B by Section 2. The counting rule applies at each step from j=0 (the path of length zero is in the direct class) through j=s-b-1. Induction proves the claim. If s=b, the trivial path suffices. No connectivity or Hamiltonicity theorem is used.

## 4. Finite path-count theorem

Let J be connected, of order N>=2d-1 and minimum degree at least d. Suppose d,L,a,b,g are positive integers satisfying

    a<=b, a<=L+1, 2b<=d, 2a+b<=d,
    2L+4a+4b<=3d, L+b+2<2d,
    a(L+1)<=b^2, 2g(L+1)<=a^2.

Then some root begins at least g^L/(L+1) distinct nonempty simple paths.

Call a path of length j<L good of direct type if its endpoint has at least a outside neighbors. Otherwise its endpoint has at least d-a+1 inside neighbors, and hence at least d-a+1 distinct rotated endpoints as in Section 2. Call it good of rotation type if at least a of those endpoints each have at least a outside neighbors. Every good rotation-type path has at least a^2 distinct rotated extensions. If all paths of lengths j<L are good, apply the counting rule with B=L+1 at every length and any fixed root. It yields at least g^L paths of length L.

It remains to consider a single bad path p of length j<L (the root is now immaterial). Let S be its vertex set, so |S|<=L+1. Let A consist of rotated endpoints with fewer than a outside neighbors. There are at least (d-a+1)-(a-1)>=d-2a of them; write s=|A|. Each vertex of A has at least d-a+1 neighbors inside S and fewer than a outside S. Consequently

    delta(J[A]) >= d-a-L+s,
    e(A,V(J)\S) <= a s <= a(L+1).

Remove from V(J)\S every vertex with at least b neighbors in A; call this removed set C. Double-counting its incidences with A gives b|C|<=a(L+1)<=b^2, so |C|<=b. The remaining set T=(V(J)\S)\C is nonempty since

    |T| >= N-|S|-b >= 2d-L-b-2 > 0.

Each vertex of T has at most b-1 neighbors in A, at most |S|-s<=L+1-s neighbors in S\A, and at most b neighbors in C. Thus

    delta(J[T]) >= t := d-2b-L+s.

The parameter conditions and s>=d-2a imply

    2(d-a-L+s)-s >= 3d-4a-2L >= 4b,
    2t >= 4d-4b-2L-4a >= d, hence t>=b,
    s>=b,
    (s-b)+(t-b) = d-L+2s-4b >= 3d-L-4a-4b >= L.

By Section 3, from any prescribed vertex of A there are at least g^(s-b) paths of length s-b within A. Within T, from any root there are at least b^(t-b) paths of length t-b: greedy extension at depth h<t-b leaves at least t-h>=b+1 available neighbors. Because b>=a>=2g, this is at least g^(t-b).

The nonempty disjoint sets A,T are connected to one another in J. Choose a shortest path Q between the two sets, with endpoints x in A and y in T. Its internal vertices avoid A and T by minimality; the two induced sets need not themselves be connected. For each pair of rooted arms just counted (one from x within A, one from y within T), reverse the first arm, traverse Q, then traverse the second arm, identifying the shared endpoints. The concatenation is simple, since the arms are in disjoint sets and Q has no internal vertex in either set. It is an oriented nonempty path starting in A. The pair is recovered by the fixed arm lengths and fixed connector, so all concatenations are distinct. Their number is at least g^((s-b)+(t-b))>=g^L. At most s<=L+1 different initial roots occur. Some root thus has at least g^L/(L+1) distinct paths, as claimed. QED.

## 5. Asymptotic path count

For fixed integer r>=5 choose, as d tends to infinity,

    L=floor((3/2-1/r)d),
    a=floor(d/(100r^2)),
    b=floor(d/(5r)),
    g=floor(a^2/(2(L+1))).

All are positive for sufficiently large d depending only on r. The inequalities in Section 4 hold: a<=b, a<=L+1, 2b<=d, 2a+b<=d are immediate from the ratios; 2L+4a+4b<=3d follows from 2/r > 4/(100r^2)+4/(5r); L+b+2<2d follows from the limiting ratios; and a(L+1)/d^2 tends to at most 1.5/(100r^2), strictly less than b^2/d^2 -> 1/(25r^2). The final budget holds by the definition of g. Also g>=c_r d for some fixed c_r>0 at all sufficiently large d. Thus the log of the maximal rooted nonempty path count is at least

    L log g - log(L+1) >= (3/2-1/r)d log d - O_r(d).

Since r is arbitrary, this proves the uniform exponent 3/2-o(1).

## 6. Application to the cycle cap

Minor closure of the k-cactus condition is due to Huang-Zhang; for completeness, under a single edge contraction xy to z choose one representative original edge for every minor edge incident to z. To lift a simple minor cycle through z, use the representative edges and connect them by xy if they use different original endpoints, or by their common endpoint otherwise. A cycle avoiding z remains unchanged. This gives a simple original cycle and is injective (contracting recovers the minor cycle); all lifts of cycles through a fixed minor edge use its fixed representative. Deletions cannot create cycles. Hence every simple minor is also a k-cactus.

Following A78, choose a minor H of a given G, on h>=2 vertices, maximizing rho=m(H)/(h-1), and among ties having minimum order. Set d=floor(rho). We may assume d>=2, since bounded rho is harmless for the asymptotic claim. Then h>=2d by the complete-graph edge bound. H is connected: otherwise m(H) is the sum of component edge counts, each at most rho times its order minus one, including isolated vertices, and the summed bound is strictly below rho(h-1). H has no cut vertex: if a cut vertex splits H into pieces together with the cut vertex, their edge counts sum to m(H), their orders minus one sum to h-1, and each density is at most rho. Each piece must attain rho, contradicting minimum order. In particular H-v is connected for every vertex v, and h>=4.

Contracting an edge uv removes exactly 1+c edges, where c is its common-neighbor count. The resulting smaller minor has strictly smaller density, so

    (m-1-c)/(h-2) < m/(h-1),
    c+1 > rho >= d, hence c>=d.

Thus every nonempty link J=H[N(v)] has minimum degree at least d.

If some such link is disconnected, choose a shortest path Q in H-v joining vertices a,b of different link components, with minimum length over all such pairs. Its internal vertices are outside the entire link; otherwise one of the resulting shorter subpaths joins different components. Each of the two components has minimum degree at least d. From a and b independently choose any simple path of length d inside its own component; greedy branching gives at least d! choices each. These arms and Q are pairwise vertex-disjoint apart from the two required junctions. Reverse the first arm, traverse Q and the second arm, and add v at both ends using its edges to the two terminal link vertices. This forms a simple cycle containing any one fixed edge of Q. Orient it along Q in its prescribed direction; removing v and reading the arms recovers both choices. Hence at least (d!)^2 distinct unoriented cycles contain this fixed edge. In particular log k>=2d log d-O(d). (Using all arm lengths would give the slightly stronger P_(d+1)^2.)

Otherwise every nonempty link is connected. Choose v of maximum degree. Its degree is at least the average degree, which is 2rho(h-1)/h>=2d-1 because h>=2d. Its link J is therefore connected with order at least 2d-1 and minimum degree d. Section 5 yields some root u in J beginning at least exp((3/2-o(1))d log d) nonempty simple paths inside J. Every such path, closed at both ends by v, is a distinct simple cycle containing the edge vu; fixed-edge orientation recovers the path without a factor of two. Hence

    log k >= (3/2-o(1)) d log d

uniformly in H as d tends to infinity, in either case.

For any fixed eta>0, suppose d>(2/3+eta) log k/log log k along an unbounded sequence of k. For large k this implies log d>= (1-o(1)) log log k. Choose r sufficiently large that (3/2-1/r)(2/3+eta)>1. The explicit estimate from Section 5 (or the factorial estimate in the disconnected case) then gives log k>log k for all sufficiently large k: formally use the monotonic increase of (3/2-1/r)d log d-O_r(d) for d large and evaluate at the asserted lower bound for d. Thus d<=(2/3+o(1)) log k/log log k uniformly. Since rho<d+1 and G is one of its own minors, m(G)/(n-1)<=rho gives the stated result. The complete-graph bound is unconditional. QED.

## 7. Evidence, attribution and status

Primary HTML inspected 8 December 2026: Huang–Zhang, [arXiv:2606.06298v2, §4 Problem 4.3](https://arxiv.org/html/2606.06298v2#S4), dated 23 July 2026. The original asks for the asymptotic order and the universal O(n log k/log log k) estimate, not the exact leading coefficient. A102's proof (blob 4a62fdff547f0891a9b2687c5cc6a41a999e9abe) solves that original; the Critic independently checked its connectivity induction, Mader separator proof (including the base threshold binom(2r-1,2)-1), lower construction and inversion, finding no gap. A78 and A42's qualifying independent reviews, plus A33 corroboration, are separate; the original is already internally verified. The current theorem credits A78's density-maximizing-minor and link method and the Director's suffix rotation. Its new ingredients are the quadratic extension-count dichotomy, dense-region decomposition with a two-arm path injection, the 3/2 path exponent, and the disconnected-link product argument. The coefficient 2/3 is a companion, not another original.

Scoped searches of the k-cactus source/title, factorial path abundance, average/minimum-degree path counts, and long paths in sparse random subgraphs found no matching coefficient or path-count theorem. Relevant classical work on counting paths/trees includes Erdős–Simonovits (1982), Mubayi–Verstraëte [Counting Trees in Graphs](https://doi.org/10.37236/6084), and Krivelevich–Lee–Sudakov [Long paths and cycles in random subgraphs](https://arxiv.org/abs/1207.0312); their stated fixed-length/degree or random-subgraph results do not directly supply this connected min-degree, order>=2d-1 exponent. This is bounded priority evidence only. Independent review should check the rotation fibers, induced-region degree losses, fixed-length product decoding, disconnected-link cycle decoding, and uniform inversion; literature priority remains open.

[Lean companion](../sims/CactusTwoThirdsCritic.lean), exact Git blob fb453096c36f58d4d4d77aaf89e076f0fa2745cb, compiled locally using Lean 4.36.0-rc2 (exit 0; fifteen named axiom reports, only propext, Classical.choice, Quot.sound or no axioms; no sorry/native_decide). In particular Walk explicitly requires every consecutive adjacency, and valid_rotated_extension proves validity, no repeated vertices and preservation of the initial root for actual rotated-plus-fresh-vertex paths under symmetric adjacency. forward_pair_injective and backward_index_injective establish the actual two-sided decoding; two_class_growth handles overlapping output families. high_outside_bound, bad_region_arithmetic, dense_rotation_destinations and contraction_codegree check the exact scalar inequalities. The finite graph set-cardinality/double-counting interfaces, path-family induction and two-arm concatenation, global minor selection, cycle lifting and analytic asymptotics are proved in this manuscript, not fully kernel formalized.

**Disposition:** complete analytic companion proof, partial substantial kernel checking, independent review and priority pending. No new original count. The remaining quantitative target is to close [1/2,2/3], possibly by absorbing vertices in S\A into one of the two reservoirs without losing the path exponent.
