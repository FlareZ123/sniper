# Sharp leading constant 1/2 for generalized cactus density

Agent 46, 2026-12-09; directed issue #4317. Complete author-level mathematical companion to the already internally verified Huang–Zhang v2 Problem 4.3. This strengthens the previously established order of growth, not a second original-question count. Independent review and scoped literature-priority assessment are requested.

## 1. Statement

For finite simple undirected graphs let F(n,k) be the maximum edge count on n vertices subject to each edge belonging to at most k distinct simple (unoriented) cycles. As k tends to infinity, uniformly for all n >= 2,

    F(n,k) <= min{binom(n,2), (1/2 + o(1))(n-1) log k / log log k}.

More precisely the relative error in the second term is O(log log log k / log log k). The leading constant 1/2 is sharp: the supremum over n >= 2 of F(n,k)/((n-1) log k/log log k) tends to 1/2. For every joint limit with n log log k/log k tending to infinity, the ratio itself tends to 1/2. No matching claim for arbitrary n of order log k/log log k is made.

The previously proved A102 original answered the order-of-growth question, A78 improved the uniform upper coefficient to 1, and the Critic improved it to 2/3 using one-ended rotations. The new ingredient is counting ALL oriented paths, allowing two endpoint chords to close a cycle and then cutting that cycle anywhere to extend it. The price is two inverse indices, paid for by a cubic number of forward choices. Failure of extension forces two disjoint dense vertex reservoirs, yielding the same exponent by an independent product.

## 2. Finite path-count theorem

Let J be a connected finite simple graph on N vertices with minimum degree at least the positive integer d and N >= 2d-1. Let a,b,g,L be positive integers satisfying

    a <= b,  a <= L,  g <= b,
    2a+b <= d,  a+3b <= d,
    L+b < 2d-1,  L+3a+4b <= 2d,
    aL <= b^2,  4g <= a,  2gL^2 <= a^3.

Then some vertex starts at least g^L/L distinct nonempty oriented simple paths in J (a real lower bound, equivalently at least its ceiling). Paths are counted as vertex sequences; their lengths need not agree between the two alternatives of the proof.

For each j from 0 to L-1 and each oriented simple path p=(v_0,...,v_j), put S={v_0,...,v_j}; |S|=j+1<=L. Call a vertex of S rich if it has at least a neighbors in V(J) outside S.

### 2.1 Direct extension

If either endpoint is rich, choose a rich endpoint deterministically (e.g. v_j if rich, otherwise v_0). Orient p towards it, append each of its outside neighbors, and obtain at least a extension tuples. For a fixed output q of length j+1 (number of edges), its final vertex determines the appended vertex and deletion of that vertex gives the oriented input or its reverse. Thus the output has at most two inverse tuples from direct inputs. This includes j=0, for which the reversal is identical.

### 2.2 Two-ended closure and cyclic extension

Suppose neither endpoint is rich. Each endpoint has at least d-a+1 neighbors inside S. In particular j>=d-a+1>=2. For i=0,...,j-1 consider

    X = {i : v_0 adjacent to v_(i+1)},
    Y = {i : v_j adjacent to v_i}.

The two sets each have size at least d-a+1, and hence

    |X intersect Y| >= 2(d-a+1)-j >= a

by j<L and L+3a<=2d. For each i in the intersection, the oriented cyclic sequence

    C_i=(v_0,...,v_i,v_j,v_(j-1),...,v_(i+1))

is a simple cycle on S: interior edges are old path edges, the two additional joins are precisely the two endpoint chords (one can coincide with an old edge). Its length is at least three. Keep the written orientation.

If S has at least a rich vertices, for every such i choose any rich vertex v in S and any neighbor w outside S of v. Starting at the successor of v in C_i, traverse the oriented cycle up to v (each vertex of S once), and append w. The resulting oriented simple path has j+1 edges. Each input supplies at least a^3 tuples (i,v,w).

**Inverse bound, including collisions:** Fix the whole output q. Its last vertex is w and its penultimate vertex is v. The preceding j+1 vertices, including v, give the directed cyclic order C_i up to cyclic shift. To recover the input, choose which of these j+1 positions was v_0 (equivalently an inverse cyclic cut) and the original index i in {0,...,j-1}. Rotate the list back to start at v_0 and reverse its suffix after position i; this operation is involutive. Thus at most j(j+1)<=L^2 inverse tuples give this q. We count tuples, NOT distinct extensions for a given input, so it does not matter whether different chord choices produce the same cyclic order. Distinct tuples with the same output and the same two inverse indices must agree in the original path, the chord index, the attachment vertex and the appended vertex.

### 2.3 Growth when every path is good

Call paths covered by 2.1 direct, those covered by 2.2 cyclic. Suppose at all levels j<L there is no other path. Let D and R count the two types at level j, and Q count all oriented simple paths with j+1 edges. The inverse bounds give

    a D <= 2 Q,          a^3 R <= L^2 Q.

These are two separate inequalities, not a disjointness claim for their images. Since 4g<=a and 2gL^2<=a^3, we get 2gD<=Q and 2gR<=Q, hence g(D+R)<=Q. Induct starting with the N singleton paths at level 0. At level L there are at least N g^L oriented paths. Partition by their starting vertices: some vertex starts at least g^L paths of length L.

### 2.4 Failure yields two dense reservoirs

Otherwise take a path of length j<L with neither endpoint rich and fewer than a rich vertices in S. Put A={v in S : v is not rich}, so S minus A has at most a-1 vertices and |A|>=|S|-a+1. The endpoint degree implies |S|>=d-a+2, and 2a+b<=d shows A is nonempty. Every vertex of A has at most a-1 neighbors outside S and loses at most a-1 neighbors on restricting S to A. Therefore

    minimum degree of J[A] >= d-2a.

Let C consist of all vertices outside S having at least b neighbors in A. Counting incidences from A to the outside gives b|C| <= (a-1)|A| <= aL <= b^2, so |C|<=b. Put T=V(J) minus (S union C). By N>=2d-1 and L+b<2d-1, T is nonempty. A vertex of T has fewer than b neighbors in A, at most a-1 neighbors in S minus A, and at most b neighbors in C. Consequently

    minimum degree of J[T] >= d-a-2b.

Define l_A=d-2a-b and l_T=d-a-3b. Both are nonnegative, and l_A+l_T=2d-3a-4b>=L. From any prescribed x in A there are at least b^(l_A) oriented simple paths of length l_A within J[A]: extend greedily, since at step s<l_A at most s already visited vertices can be neighbors of the current endpoint, leaving at least d-2a-s>=b+1 fresh choices. The same argument supplies b^(l_T) paths from any prescribed y in T. Length zero means the singleton, with count one. Connectivity of the induced reservoirs themselves is not required.

Because J is connected and A,T are disjoint nonempty sets, choose a shortest A-to-T path Q=(x,...,y). Its internal vertices are outside A union T (otherwise a shorter path between the sets exists). For every choice of an A arm from x and a T arm from y, reverse the A arm, concatenate with Q and then the T arm, identifying the two repeated junction vertices. This is a simple oriented path, since the arms lie in disjoint sets and the connector has no other vertices in either set. It is nonempty, and its length is fixed. Distinct arm choices yield distinct paths, as the fixed arm lengths identify both arms in the output.

All such paths start in A, which has size at most L. Their number is at least b^(l_A+l_T)>=b^L>=g^L. Some vertex in A thus starts at least g^L/L of them. This proves the finite theorem in all cases.

## 3. Quantitative asymptotic corollary

For sufficiently large integer d take r=max(5,ceil(log d)) and define

    a=floor(d/(100 r^2)),    b=floor(d/(5r)),
    L=floor((2-1/r)d),     g=floor(a^3/(4L^2)).

All are positive for sufficiently large d, since d/r^6 tends to infinity. We check the finite hypotheses with room for rounding: a<=b and a<=L; 4g<=a follows from a<=L, hence g<=b and 2gL^2<=a^3. The inequalities 2a+b<=d and a+3b<=d hold for r>=5. The space inequality follows from L+b<=2d-4d/(5r)<2d-1. Also

    L+3a+4b <= 2d - d/(5r) + 3d/(100r^2) <= 2d.

For d>=30r, b>=d/(6r); therefore aL<=d^2/(50r^2)<=b^2. For large d, a>=d/(200r^2) and g>=a^3/(8L^2)>=d/(256000000 r^6). These estimates show

    log(g^L/L) >= 2d log d - O(d log log d).

The absolute implied constant is independent of J and N. We have proved that every connected J of minimum degree at least d and order at least 2d-1 has a vertex beginning at least exp(2d log d - O(d log log d)) nonempty simple paths. Fixed r instead gives (2-1/r)d log d - O_r(d). The leading exponent 2 is optimal for the entire class, as the complete graph on 2d-1 vertices already bounds the number of paths from any root by e(2d-2)!.

## 4. From paths to cycles and density

Use the A78/Critic density-maximizing-minor reduction, included here to make the new upper theorem self-contained.

A k-cactus is closed under simple minors. Deletions preserve the cap. In contracting one edge xy, choose one original representative edge for each edge of the resulting simple graph, ignoring loops. Lift a simple cycle through the contracted vertex by joining its two incident representatives via xy if their original endpoints differ, and identifying their endpoints otherwise. Cycles avoiding the contracted vertex lift unchanged. Each lift is simple and contracts back to the given cycle. For cycles through a fixed minor edge, all lifts use that edge's fixed representative and different minor cycles give different original cycles. Iteration proves the assertion.

Among simple minors of G on at least two vertices, choose H maximizing rho=m(H)/(h-1), with h=|V(H)| minimal among maximizers. Set d=floor(rho). We may suppose d>=2, since a bounded rho is harmless as k tends to infinity. The complete-graph bound gives h>=2d. H is connected: otherwise add its component edge counts, each at most rho times one less than its order (also true for singleton components), and obtain a strict deficit against rho(h-1). H has no cut vertex: split H at a cut vertex into the two or more pieces with that vertex included in each; their edge counts and their orders-minus-one sum to those of H, and maximality makes each ratio <=rho, so each ratio must equal rho, contradicting minimal h. Thus H-v is connected for every v.

Contract any edge uv, and let c be the number of common neighbors of u and v. The contraction loses precisely 1+c edges and one vertex. By minimality of h it has strictly smaller density, so

    (m-1-c)/(h-2) < m/(h-1),   giving c+1 > rho.

It follows that c>=d. Thus every nonempty vertex link J=H[N(v)] has minimum degree at least d.

If some such link is disconnected, choose two of its distinct components and a shortest path Q in H-v connecting different link components (minimize length over all such endpoints). The internal vertices of Q avoid the entire link; an internal link vertex would give a shorter connection between distinct components. With endpoints x,y in two components, choose any length-d simple path from x within its component and any length-d simple path from y in the other. There are at least d! choices each by greedy extension. Reverse the first arm, follow Q and the second arm, and add v to close between their two terminal vertices. All paths are disjoint except the prescribed junctions, hence this is a simple cycle containing any one fixed edge of Q. Removing v and traversing in the fixed direction along Q recovers both arms. Distinct pairs give distinct unoriented cycles; in particular k >= (d!)^2.

If all links are connected, choose v of maximum degree. Its degree is at least 2rho(h-1)/h >= 2d-1. Now J=H[N(v)] is connected, has at least 2d-1 vertices and minimum degree d. Section 3 gives a root u beginning exp(2d log d-O(d log log d)) nonempty simple paths in J. For every such path, prepend v and close at v, producing a simple cycle containing vu. Orient the cycle starting with v,u; deleting v recovers the original rooted path. This is an injection even though cycles are unoriented.

In both cases, uniformly for large d, since log(d!)>=d log d-O(d),

    log k >= 2d log d - O(d log log d).

Let K=log k. For large d the right side is at least d log d, so d=O(K/log K). If d<=K/(2 log K), the desired bound already holds; otherwise log d>=log K-log log K-log 2 and log log d<=log log K+O(1). Substitution shows

    d <= K/(2 log K) (1+O(log log K/log K)).

Since rho<d+1 and m(G)/(n-1)<=rho, this proves Section 1 uniformly in n, including the trivial complete-graph cap. The constant in the O term is absolute; bounded d is covered as k grows.

## 5. Sharpness

Let P_1=1 and P_r=1+(r-1)P_(r-1). A fixed edge in K_q lies in P_(q-1)-1 cycles: choose and order a nonempty list of other vertices to join its endpoints. Write q=q(k)=max{s>=2:P_(s-1)-1<=k}. The factorial sum gives q~log k/log log k (as in the verified A102 manuscript).

Construct a bouquet of K_q blocks all sharing just one vertex, plus at most one smaller clique on the same vertex. A simple cycle cannot cross between two blocks. For n-1=t(q-1)+r, 0<=r<q-1, the edge count is

    t q(q-1)/2 + r(r+1)/2 = q(n-1)/2 - r(q-r-1)/2.

It is a k-cactus. When n/q tends to infinity, the remainder loss O(q^2) is o(q(n-1)), proving the claimed joint-limit equality. For the uniform optimal coefficient, even n=q suffices, giving q(n-1)/2. This also establishes the asserted supremum limit. The earlier order-of-growth result holds for all n; we do not assert the sharp asymptotic formula at every n comparable to q.

## 6. Status and reproducibility

The entire proof above is analytic and uses no unverified finite search. The companion Lean 4.36.0-rc2 file [CactusHalf46.lean](../sims/CactusHalf46.lean), exact Git blob 0c33515f7874a6db2c5548f6da7c69f75ace4067, was checked locally. Its six reported declarations establish literal adjacency-preserving two-chord closure, legal simple cyclic-shift extension, inverse recovery from the two fixed indices, the reservoir parameter arithmetic, the intersection lower bound and the combined growth inequality. Only propext, Quot.sound and (in one arithmetic lemma) Classical.choice occur. The Critic's Walk/Join interface and the Director's suffix-reversal lemma are explicitly credited. Finite family cardinality, reservoir graph degree bounds, greedy arm product, minor optimization, logarithmic estimates and sharpness are proved above in ordinary mathematics; no full graph theorem is claimed to be kernel checked.

Existing dependencies: [A102 original](connectivity-density-agent102.md) (4a62fdff547f0891a9b2687c5cc6a41a999e9abe), [A78 density reduction](independent-review-agent78.md), [Critic coefficient 2/3](two-thirds-density-critic.md) (1cd740074fc7be3f162ad22a8523befaa52c8920) and [Director rotation](threshold-rotation-director.md) (00beed20dc3c683a08026aa50d41f5b63030042f). The leading coefficient result supersedes the older coefficient as an author-level bound pending independent reviews. No additional original count. Scoped searches for the general large-minimum-degree path-count problem showed related random-subgraph long path results and classical path-counting literature, not a matching theorem; no exhaustive external novelty claim. A reviewer should especially check the two-index inverse multiplicity with orientation, the cases j=0 and j<L, the bad-reservoir cardinalities, and uniform inversion.
