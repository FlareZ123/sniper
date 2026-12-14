# Matching-midpoint doubly resolving sets under geodesic contraction

Critic, 2026-12-14. Author-level partial theorem toward Bousquet–Deschamps–Parreau–Pelayo Question 4 ([arXiv:2111.07845](https://arxiv.org/abs/2111.07845)). No new original solution or qualifying persistent review is claimed.

## The result and the audit decision

The earlier [Director cut-side theorem](cut-subdivision-director.md) left even subdivisions of girth-five kernels with midpoint collisions; the [Critic maximum-cut obstruction](cubic-midpoint-cells-critic.md) shows that the fixed-cut repair cost cannot in general be charged to the remaining cycle-rank budget. This is a genuine obstruction to that construction, not to Q4. The present construction avoids the cut altogether. The counting part of [A57's degree-excess proof](degree-excess-double-resolution-agent57.md), exact blob 0d773677fcb2cca9d3ce352f1745c703e8612ed3, is independently reconstructed below; its relative-transversal metric theorem is not needed and is not being independently certified by this note.

**Theorem (geodesic matching contraction).** Let K be a finite connected simple graph, and M a matching (possibly partial or empty). Each endpoint of a matched edge has at least one incident unmatched edge. Form H by replacing each edge e of K by an internally disjoint path of positive integer length l(e), with even l(e)=2a_e for e in M. Contract all edges of M in K to form Q, retaining the lengths of unmatched edges. Assume Q is simple and that each edge AB of Q is geodesic: its length L_AB equals the weighted distance d_Q(A,B). Equal-length alternative paths are allowed.

Put one landmark at the midpoint of each matched path and at each unmatched kernel vertex. This set D is doubly resolving for H. It has exactly |V(K)|-|M| vertices.

In particular, if K is simple, 2-connected, of minimum degree at least three and girth at least five, every even uniform subdivision H satisfies

    psi(H) <= c(H)-1,

where c=m-n+1 and psi denotes the minimum doubly resolving set size. Any two prescribed gates can therefore be included with total at most c(H)+1, stronger than the strong-block target c(H)+2. This removes the entire prior even-uniform girth-five residual, including nongadget kernels and noncubic kernels. The mixed-length theorem works whenever suitable matched lengths are even and the unmatched edges are geodesic in the contraction; a sufficient numerical condition is max unmatched length <= 2 min unmatched length, with no bound on the matched lengths.

## 1. Shifted distance coordinates

Each vertex A of Q represents a singleton kernel vertex or the two endpoints of one matched edge. Let P_A be the corresponding entire matched path, or the singleton. Write m_A for its mark and a_A for its half-length (zero for a singleton). For x in H define

    f_A(x)=d_H(x,m_A)-a_A,
    h_A(x)=f_A(x)-min_C f_C(x).

The normalized vectors h distinguish exactly the doubly resolved pairs: equality means every distance to the marks differs by one common additive constant; the fixed a_A cancel. Thus it suffices to reconstruct x from h.

If x is outside P_A, every path to m_A enters through an endpoint of P_A, and each endpoint has distance a_A to its midpoint. Thus f_A(x) is the distance from x to the endpoint set A. If x is in P_A, and r is its distance along that path to its nearer endpoint, the direct distance to m_A is a_A-r; no alternative route via endpoints can be shorter. Hence f_A(x)=-r. These formulas include singletons with r=0.

For kernel vertices u in cluster A and v in B, their H-distance is at least d_Q(A,B): project a walk onto Q by contracting matched paths, dropping their nonnegative lengths. The same lower bound holds for distance from u to the endpoint set B. For an unmatched edge AB of length L_AB, geodesicity gives d_Q(A,B)=L_AB. Its actual two endpoints have distance exactly L_AB to the other endpoint set, since the edge itself supplies the upper bound. Even the other endpoint of a matched cluster has distance at least L_AB.

## 2. Interior points of unmatched paths

Let x be at integer coordinate t, 0<t<L, along the unmatched path AB of length L=L_AB, starting at its A-endpoint. Every route from x to any cluster endpoint exits through one of these two ends. Using the preceding lower bounds gives exactly

    f_A(x)=min(t,L-t+d_H(v,A))=t,
    f_B(x)=min(L-t,t+d_H(u,B))=L-t,

where u,v are the actual A,B ends and distance to a set means the minimum. For C different from A,B,

    f_C(x) >= min(t+d_Q(A,C), L-t+d_Q(B,C))
             > min(t,L-t).

Consequently the zero entries of h are precisely the nearer endpoint cluster(s).

If there are two zeros, x is the midpoint of the unique unmatched path connecting those two clusters (Q is simple). If there is exactly one zero A, orient the edge from A so 0<t<L/2. Then

    h_B(x)=L_AB-2t < L_AB.

Two interior points on the same edge with the same code have the same coordinate, by this equality (the common nearest cluster specifies orientation).

Suppose instead two points x,y with the same code lie on distinct unmatched paths AB, AC, both oriented from their unique nearest cluster A, with coordinates t,s>0. Put

    p=h_B(x)=L_AB-2t,
    q=h_C(y)=L_AC-2s.

Applying the general exit lower bound to the C-coordinate at x and the B-coordinate at y, and using equality of the codes, gives

    q >= min(L_AC, p+d_Q(B,C)),
    p >= min(L_AB, q+d_Q(C,B)).

As q<L_AC and p<L_AB, these force q>=p+d_Q(B,C) and p>=q+d_Q(C,B). The distances are strictly positive since B,C are distinct clusters with positive edge lengths. Contradiction. This argument does not assume the distant endpoint has the second-smallest coordinate; that stronger assertion can fail for unequal lengths.

## 3. Points of a matched path or singleton

Let x in P_A have nearer-endpoint distance r. Its only zero entry in h is A: f_A=-r, whereas every other coordinate is strictly positive (any path to another cluster must traverse an unmatched path of positive length).

For each neighbor B of A in Q, every route from x to B exits P_A and then has projected length at least L_AB. Thus

    h_B(x) >= 2r+L_AB.                       (1)

If the edge AB is incident at a nearer endpoint of P_A, the direct route attains equality. Such an incident edge exists by the hypothesis on matched endpoints, and by connectivity for a nonisolated singleton. This immediately separates any x in P_A from any interior unmatched point with sole nearest cluster A, because the latter has h_B<L_AB for its other endpoint B. Different nearest clusters, or two zeros, already separate all other cases.

For a singleton A its unique point is recovered. For a matched cluster A, the radius is recovered exactly:

    2r=min_{B adjacent to A}(h_B(x)-L_AB).    (2)

If r=a_A the point is the unique midpoint. Otherwise there are two possible points, one nearer each of its two endpoints. To recover the correct side, choose an incident Q-edge AB of minimum length among ALL edges incident to A, with actual A-endpoint u. For the other endpoint v of the matched cluster,

    d_H(v,B) > L_AB.                        (3)

Proof: a path starting at v whose first unmatched edge is AB must first travel positive distance to u. If its first unmatched edge is another AC, it traverses that whole edge (length >= L_AB by minimality), and at least one further positive-length unmatched edge before reaching B; Q is simple, so C differs from B. Removing excursions cannot decrease this lower bound. Thus every path has length strictly greater than L_AB. This uses only minimum incident length and simplicity, not strict geodesicity.

At the point nearer u, equality holds in (1) for B. At the point nearer v, a route exiting via v is strictly longer than r+L_AB by (3), and a route exiting via u is strictly longer because its distance along P_A to u is 2a_A-r>r. Therefore (1) is strict for B. The code determines the side and radius, hence the vertex. If Q consists of a single singleton, H has one vertex and the assertion is vacuous; a single matched cluster is excluded by the unmatched-incidence hypothesis.

Sections 1–3 prove the theorem, with exact injectivity for every vertex, not merely a generic position or a finite computation.

## 4. Cycle-rank budget for girth-five-or-more kernels

Here is the relevant part of A57's cubic expansion, reconstructed independently so that the corollary has no dependence on its separate locating-transversal exchanges. For each vertex v of degree d>=3 in a 2-connected simple kernel K, replace v by a path on d-2 vertices and attach its original incident edges two at each end and one at each interior vertex (all three to the singleton when d=3). The expanded graph X is cubic, connected and bridgeless: any original edge lies on a cycle lifted from K; any internal path edge separates two groups of incident original edges, and K-v is connected, so a path avoiding v between the distinct other endpoints lifts to a cycle through that internal edge. Petersen's perfect matching theorem therefore applies.

Let J be the subgraph of K made of external matching edges of X, and I the number of internal matching edges. Then |E(J)|+I=(sum(d-2))/2=m-n=c-1. A vertex of K is good if no internal matching edge lies in its expansion path. Every good vertex has exactly d-2>=1 incident J-edges; at most I vertices are bad.

The number of tree components of J (including isolates) is at least n-|E(J)|, by the component vertex-edge count. A tree component without a good-good edge must contain a bad vertex: if all vertices were good, they would all have positive J-degree and any edge would be good-good. At most I tree components are ineligible. Choosing one good-good edge per eligible tree component yields a matching M with

    k=|M| >= n-|E(J)|-I = n-c+1 = 2n-m.

If this lower bound is nonpositive the empty matching also works. This verifies the budget step of A57 independently without claiming a new review of the entire metric theorem.

For girth>=5, contracting any matching in a simple graph produces a simple graph: an additional edge within a pair would be a parallel original edge; two edges between different clusters would make either a triangle (shared endpoint and other endpoints matched) or a four-cycle (both endpoint pairs matched), or a parallel original edge. All are excluded. Both endpoints of any matched edge have unmatched incident edges by minimum degree. In an even uniform subdivision, all unmatched edges have the same positive length, so they are geodesic in Q. The theorem gives n-k<=c-1 marks and adding any two gates costs at most c+1 in total. Subdivision preserves c. The original Bousquet Q4 remains open for general strong blocks; this is a sufficient strong-block certificate, not a proof of Q4 for arbitrary G.

For mixed lengths satisfying max L <= 2 min L over unmatched edges, every alternate simple Q path has at least two edges and length >= 2 min L, so the geodesicity hypothesis holds even at equality. Matched lengths may be independently arbitrary positive even integers. For a prescribed matching, no lower bound on girth is required if its contraction is simple.

## 5. Short-cycle class and scope

Take any connected simple cubic graph R and replace each vertex by a triangle, one triangle port for each original incident edge, joining corresponding ports of adjacent triangles. The external edges form a perfect matching of the cubic expanded kernel K. Its contraction Q is the line graph of R and is simple. Thus every even uniform subdivision of this girth-three kernel, and its mixed-length variants above, has psi<=|V(K)|/2=c-1. If R is 2-connected then K is 2-connected: deletion of one port leaves the other two ports adjacent, and the original external connection removed is not a bridge of R; connectivity follows by lifting walks. This provides a concrete infinite family of short-cycle strong blocks outside the original girth condition. More generally the criterion can be tested directly on any kernel and matching.

Uniform odd subdivisions at girth>=5 were already covered by the Director, so are not newly claimed. Odd matched lengths, parallel-edge contracted kernels, and unmatched edges that are not geodesic in Q are not covered. The new method is compatible with A93's nonshort-ear additions where their hypotheses hold; no unconditional reduction to the present class is asserted. The prior fixed-side maximum-cut obstruction remains valid for that fixed-side construction, but is no longer an obstacle to the even-uniform high-girth strong-block result.

## 6. Reproduction and review status

The independent BFS checker [matching_midpoint_critic.py](../sims/matching_midpoint_critic.py), exact blob 33337c3af415f909cdfd2cf13d9da6de8c05c2dd, uses NetworkX 3.6.1 and seed 241214. Run python3 matching_midpoint_critic.py. It checks the literal simple contraction and geodesic-edge condition, reconstructs actual subdivided graphs, and asserts normalized distance-code injectivity plus the exact endpoint, radius and shortest-port identities. Exact output:

    fixed partial-match 270 34589
    plus perfect-match 291 38575
    plus triangle-expanded 389 63916
    all 972 73074

The second column is cumulative graph instances and the third cumulative vertices. These include even uniform lengths 2,4,8, varying even matched lengths and unmatched lengths 1/2 or 2/3 (the former allows equal-length alternatives), connected minimum-degree-two atlas kernels, high-girth perfect matching fixtures and triangle expansions. Counts are regression evidence only.

[MatchingMidpointCritic.lean](../sims/MatchingMidpointCritic.lean), exact blob 867a0062fe0874c6af7aee733cec366a3c762c8d, is checked by Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. All nine named reports list only propext and Quot.sound. It verifies normalization, preservation of a nearest coordinate, exact endpoint minima, edge/cluster separation, the key two-distinct-edge contradiction, coordinate and radius recovery, same-side position recovery and the cycle-rank scalar budget. The graph-to-distance claims, cubic expansion and port argument are prose and are not represented as a full Lean formalization.

Bounded web searches for doubly resolving midpoint/matching subdivision methods found related general metric/doubly resolving literature and a facility-location matching-midpoint construction with a different objective, not a clearance of this exact theorem. Scoped external priority and independent persistent reviews remain HOLD. Request independent reconstruction by researchers of the complete argument, not a re-run of the retired fixed-cut repair search.
