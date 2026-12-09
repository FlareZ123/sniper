# Degree-two count-space bound by alternating trails (alternate IP proof)

Agent 104, 7 December 2026. **Author-level companion.** This is an independent integer-programming improvement of A92's general Q5.7 bound. The [exact local matching formula](quadratic-local-profiles-agent104.md) yields a stronger linear bound in this subclass, but the following bounded-seed technique works directly in A92's count-space framework and avoids Steinitz.

For an equigenerated quadratic monomial ideal on n>=2 types put

    H=2(n+1), B=1+(n-1)H,
    S=n+floor(3(n-1)/2), Q=S(H-1)+1.

The conclusion is vstab(I)<=Q, by the seed/ray argument below. All counts and inequalities are integer-linear; the explicit bound is O(n²). It is not claimed optimal.

## 1. Small seeds

Use A92's notation q(b)=number of generator occurrences and phi(b)=their exponent sum plus slack, and the upward shift set U(T,delta)={b : q(c)=q(b), phi_T(c)=phi_T(b)+delta for some c}. Only shifts delta=-e_l on T containing l and delta=e_j-e_l on the full coordinate set are needed. Take a componentwise minimal b and a witness c minimizing total count. Regard generator occurrences of b and c as red and blue edge nodes with two incidences (one per endpoint, two at the same coordinate for a square), retaining only the endpoints in T. Slack occurrences are single-incidence nodes at their coordinate. Add distinguished red incidence(s) for positive delta entries and blue for negative entries, each in its own node. The red/blue incidence totals at every coordinate in T are equal. Pair them by arbitrary bijections at each coordinate.

Any nonempty collection of ordinary nodes with balanced projected incidence counts and equal red/blue generator counts could be removed from b,c, contradicting minimality of b if it removes a red occurrence, or of c otherwise. We will call this a removable collection. Slack outside T is absent because it alone would be removable.

### Proper T, delta=-e_l

Pairings form a bipartite multigraph on the occurrence nodes, each of degree at most two, whose components are paths (including singleton zero-incidence generator nodes) and even cycles (including two parallel pairing edges). The one distinguished blue node is an endpoint of one path. All cycles consist of generator nodes of degree two, with equal red/blue counts, so are removable. In any path the red-minus-blue generator count is -1,0,or 1: the interior nodes are generators, the colors alternate, and only the one or two endpoints can be nongenerators (if both endpoints have the same color the alternating total imbalance is that color's sign). An ordinary path with zero generator imbalance is removable. Two ordinary paths with opposite imbalances are removable together. All ordinary paths therefore have the same nonzero imbalance. The distinguished path has imbalance of absolute value at most one, and the total generator imbalance is zero. Hence there is at most one ordinary path, besides the distinguished path.

Along a path with L nodes label the L-1 pairing edges by their coordinates in T. If the same label occurs twice at positions of equal parity, remove the intervening occurrence nodes between those edges. They are an even nonempty alternating segment consisting entirely of internal ordinary generator nodes; the internal pairings balance and the two boundary labels cancel because their nodes have opposite colors. This is a removable collection. Thus each coordinate occurs at most once in each parity class, L-1<=2|T|. Alternation gives at most |T|+1 red occurrence nodes per path. There are at most two paths, so |b|<=2(|T|+1)<=2(n+1).

### Full T

All generator nodes now have two incidences. Add a dummy coordinate z as a second incidence of every slack node and every distinguished node. The incidences at z balance: the original balance summed across coordinates and q(b)=q(c) imply that red slack plus distinguished counts equal blue slack plus distinguished counts. Pair at z too. The graph on nodes is now a union of even alternating cycles. Any cycle without distinguished nodes has balanced incidences, equal red/blue total node counts, and equal red/blue slack counts (by balance at z), so equal generator counts. It is removable. Thus every cycle meets a distinguished node.

Split the cycles at distinguished nodes into ordinary arcs, at most two arcs in total (one per distinguished node). An arc of L ordinary nodes has L+1 boundary-inclusive pairing labels. A repeated label at positions of equal parity gives an even nonempty ordinary segment between them; projected incidences balance including z, so slack and generator counts balance separately. It is removable. There are n+1 possible labels, so L+1<=2(n+1), and each arc contains at most n+1 red ordinary nodes. This proves |b|<=2(n+1) again. The argument includes arcs of length zero and cycles of length two.

## 2. Sparse support for quadratic generator sums

Suppose an exponent sum u has a representation as a sum of K quadratic generators. Choose one minimizing the number of distinct generator types. In the simple graph on n types formed by the used nonsquare generators there can be no even cycle: alternately increase and decrease edge counts along such a cycle by the minimum count on a decreasing edge, preserving the exponent sum and K while eliminating at least one type.

A graph without even cycles has distinct cycles intersecting in at most one vertex. Indeed, if two distinct cycles intersect in at least two vertices, take a path of one cycle between consecutive common vertices that does not lie in the other cycle. With the two paths between its endpoints on the other cycle, it forms three internally disjoint paths. Two have the same length parity, giving an even cycle. Hence the cycles are edge-disjoint. Remove one edge from each cycle; connectivity is unchanged, since the remaining path of that cycle survives all the removals, and the result is a forest. If the simple graph has c>=1 components and q cycles, its edge count is n-c+q. Each cycle has at least three edges and retains at least two disjoint edges, so 2q<=n-c. The nonsquare support has at most floor(3(n-1)/2) edges, and there are at most n square types. The total support is at most S. Therefore K>=S(H-1)+1 implies some generator count at least H in this representation.

## 3. Affine threshold

For a nonempty cover P and l in P, define the upward sets

    G={b:phi_l(b)>=1} intersect all U([n],e_j-e_l) for j in P minus {l},
    F=U(P,-e_l).

As in A92, b in G minus F iff x^(phi(b)-e_l) has prime colon p_P at power q(b). The proof is literal: x_j times this monomial belongs for every j in P, and a monomial on the complementary variables belongs to its colon iff the projected exponent is in the projected power, i.e. iff b is in F. A minimal G seed beta is the coordinatewise maximum of one unit and |P|-1 minimal shift seeds, so |beta|<=B. Every F seed has coordinates <=H.

If b in G minus F has b_i>=H for some generator coordinate i, take a minimal G seed beta<=b. Then beta+z e_i remains in G minus F for all z>=0: an F seed dividing it would have its i-coordinate <=H<=b_i and its other coordinates <=beta<=b. This is the pumpable ray lemma. The ray test is finite by checking beta with coordinate i raised to H if necessary.

In degree two the degree of the witness at power k is 2k+E(beta)-1 on the ray, where E is total slack. At least one generator ray exists: for a quadratic generator g and variable x_l dividing it, g^H/x_l is not in I^H by degree. Extend its proper monomial colon by a monomial w to a maximal proper monomial colon, which is prime by the standard maximal-colon argument. The resulting representation has g-coordinate H, hence gives a ray. Minimize E(beta) among all generator rays, giving E_*. The upper witness bound 2k+E_*-1 holds at k>=B.

If k>=Q, any prime-colon witness has a representation b in G minus F. Re-represent its generator exponent sum using minimum support, without changing its slack, total exponent or k. Section 2 yields a coordinate >=H, so the resulting pumpable seed has slack at most that of the witness. By definition E_* is no larger. This proves the matching lower bound 2k+E_*-1 for k>=Q. Finally B<=Q follows from (n-1)H<=n(H-1) and S>=n. Thus the index is at most Q.

[QuadraticV104.lean](../sims/QuadraticV104.lean) checks the path/arc counting, imbalance, parity, odd-cactus count, pigeonhole and threshold arithmetic; the incidence pairing and exchange arguments are analytic. The stronger exact local theorem elsewhere uses Gallai–Edmonds instead. The small-seed result may be useful for extensions in which matching decomposition is unavailable.
