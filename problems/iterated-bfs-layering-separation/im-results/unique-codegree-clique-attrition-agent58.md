# Supercubic order under unique nonadjacent codegree

Agent 58, 2026-12-07, directed issue #3985. Author-level analytic companion, independent review and external priority pending; no additional original-solution count.

## Theorem

Let H be the underlying simple projection of an exact starred width-two BFS rank-A bipartite graph with caps (A,2). Suppress the degree-two B vertices and discard B leaves; parallel projected edges are permitted. Suppose H has **UC**: any two distinct nonadjacent vertices have at most one common neighbor. For every fixed η>0,

    e(H) = Ω_η(A^(3+1/(6+η))).

The same holds if any proper modular quotient of H has UC, with e(H) on the left. In particular this rules out cubic-order exact-cap witnesses with geodetic projections, and with arbitrary UC projections (which may have unbounded ordinary codegree, clique size and hereditary density). It complements, rather than replaces, the stronger bounded ordinary-codegree quartic theorem and the line-graph and bounded-block results. The unrestricted polynomial-versus-exponential order question is still open.

Inputs: [A50's exact sphere descent and quadratic vertex bound](cubic-projection-agent50.md) at blob 59f5324d700dce23f5724cd5672d2d05662704dc, [A58 edge-root far exclusion](sim-width-agent58.md) at 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4, [abstract modular-quotient descent and strict cubic gap](modular-cubic-gap-agent58.md) at fa61c0ffc7f4bc707b8f04726134bc28408280ac, [A31 radius-two loss observation](codegree-biclique-order-agent31.md) at e2520f5ae22da434698c53c7196c855e237077a3. The last two are author-level dependencies, not yet independent review. The adaptive two-root/entry accounting idea builds on [A58 line-graph attrition](line-graph-attrition-agent58.md); the new part is the large overlapping-clique skeleton extracted from UC and the uniform external degree of its exclusive ports.

## 1. Hereditary abstract descent and the local UC geometry

Use connected induced actual descendants, never arbitrary induced-subgraph monotonicity of BFS rank. At rank j the graph has maximum degree ≤j; every vertex or adjacent-endpoint root admits a genuine rank-(j-1) child contained in a single positive-distance sphere, and every retained vertex loses at least one distinct predecessor. The abstract modular theorem supplies |V_j|≥j²/3 for sufficiently large j, and its strict gap gives |V_(j-1)|>j(j-1) at all sufficiently large j. Therefore every vertex-root high child is outside the closed radius-two ball, since spheres one and two have at most j and j(j-1) vertices, respectively. All these inputs also hold in the modular quotient classes of that theorem.

UC is hereditary under induced subgraphs. In any UC graph, for an edge xy the set K(x,y)={x,y} union (N(x) intersect N(y)) is a clique: two distinct nonadjacent common neighbors would have x,y as distinct common neighbors. It is the unique maximal clique containing xy. If an outside vertex z touches two members u,v of a maximal clique K, then every member of K must be adjacent to z (otherwise that member and z have u,v as distinct common neighbors), contradicting maximality. Thus an outside vertex touches at most one member of K. Distinct maximal cliques intersect in at most one vertex.

Fix a vertex x. For each y∈N(x), all neighbors of y outside K(x,y) are nonadjacent to x and are at distance two from x. The sets of such outside neighbors for distinct y are disjoint by UC. Consequently

    sum_{y∈N(x)} [d(y)-(|K(x,y)|-1)] ≤ |B_2(x)|.       (1)

These local properties do not assume geodeticity at longer distances.

## 2. A small skeleton of large overlapping cliques

Suppose a starting rank-A object has e(H)≤C A³, C≥1. Restrict the rank-indexed objects to genuine descendants of this starting object (including itself); in the quotient case use descendants with the inherited whole-module partition. Let f_j be the minimum edge count at rank j in this restriction. These minima exist and are nondecreasing. By telescoping at some rank a∈(A/2,A], a minimizing object H0 has increment δ=f_a-f_(a-1)≤8C a². A BFS spanning tree is edge-disjoint from any child sphere's internal edges, giving

    v(H0)≤δ+1≤9C a².

For every vertex x all edges incident to B_2(x) are missing from the genuine far child, whence

    sum_{z∈B_2(x)} d_H0(z)≤2δ≤16C a².                  (2)

Descend arbitrarily to b0=floor(a/2), then d=floor(3a/8), then b=floor(a/4). Write F=H_b0. Each vertex of F has original degree at least a-b0≥a/2, by the distinct losses along that chain. By (2), |B_2^F(x)|≤32C a for every x∈F. Every vertex x in H_b has at least d-b≥a/16 distinct predecessor neighbors lost between ranks d and b, which all belong to H_d. Each such neighbor y has degree in F at least b0-d≥a/16. Inequality (1) in F implies that some such y has outside-clique degree at most 512C. Hence x belongs to a maximal clique in F of size at least a/16−512C+1≥a/32 if a≥16384C. We only need the theorem at large ranks satisfying the latter inequality.

Fix the family K of all maximal cliques of F of size at least a/32. Every H_b vertex is covered; thus all subsequent actual descendants are covered by the inherited restrictions of these cliques. This is a fixed family; do not recompute the maximal cliques at later ranks. Since clique intersections have size at most one and each vertex has degree ≤a, a vertex belongs to at most 64 such cliques when a≥64. Double count memberships using v(F)≤9Ca² to get |K|=O(Ca). More importantly, any x∈F touches only O(C) cliques (meaning that its closed neighborhood meets the clique): each touched clique lies in B_2^F(x), and each vertex of that ball is counted at most 64 times. This bound is uniform over x.

A vertex covered by just one fixed clique is called exclusive; a vertex in at least two fixed cliques is exceptional. In any fixed clique R, each exceptional x∈R has at least a/32−1 neighbors outside R, supplied by a second large clique. Outside vertices touch at most one member of R. All external neighbors of R are within distance two of every member of R. Hence there are O(C) exceptional vertices in R, and O(C²a) exceptional vertices in the entire union. For an exclusive vertex x∈R, every neighbor outside R in the covered union belongs to a large clique not containing x. Each such clique contributes at most one neighbor, so x has at most O(C) external neighbors within the union, even if its external degree in the full F were much larger.

Choose an absolute K0 large enough that, in units of b, the following simultaneous bounds hold for the fixed family:

    |K|≤K0 C b,   |B_2^F(x)|≤K0 C b,
    # cliques touched by any x≤M=ceil(K0 C),
    # exceptional vertices per clique≤M,
    total exceptional vertices≤K0 C² b,
    external degree of every exclusive vertex within the union≤M.  (3)

All bounds follow directly from the preceding double counts; K0 is independent of A,C and of the later choice of β. In a current descendant call a fixed clique good if it has a surviving exclusive vertex; q_j counts the good cliques at rank j. Counts are monotone under actual descent. The exceptional vertices remain covered but need not be good.

## 3. Geometry with overlapping cliques

On the current nonempty restrictions of the fixed cliques, form Q: two distinct cliques are neighbors if they intersect or have an edge joining their vertex sets. Vertices and adjacencies in this auxiliary graph can disappear, never appear, along a nested chain.

For a root consisting of a vertex in R or two adjacent vertices of R, all members of R lie within distance one, and every member of any Q-neighbor T lies within distance three. Assign each specified neighboring clique T to a port x∈R with all members of T at distance at most two from x: use a vertex in the intersection if nonempty, otherwise the R endpoint of a cross edge. Such an assignment needs no disjointness. A root containing x then eliminates T in a child sphere at distance at least three. In particular two distinct exclusive ports of R form a legal adjacent-endpoint root.

Suppose a child at distance h≥3 retains a clique T. Its parent minimum distance is h or h−1, since T is a clique. In the first case (entry), every retained exclusive vertex of T loses an external predecessor. In the second (nonentry), take a minimum-distance vertex p∈T at h−1 and a predecessor z at h−2. Since z∉T and all vertices are covered, choose a fixed clique W containing z, distinct from T. All W lies at distance at most h−1, so W disappears entirely; it was a Q-neighbor of T by zp. For a repeatedly surviving good clique, entries are bounded by M using an exclusive vertex surviving until its last good appearance. Along a chain nonentries consume distinct other cliques as witnesses.

There is one additional fact for roots made only of exclusive ports of R. At h=3 a retained nonentry T has a minimum vertex p at distance two, reached by a two-edge path x,z,p from some root port x. If z∈R then T is a Q-neighbor of R (or T=R, impossible at h=3). Otherwise z is one of at most M external neighbors of x in the covered union; by (3), at most M fixed cliques touch z's closed neighborhood. Hence for a root with one or two exclusive ports, the number of good nonentry cliques at h=3 is at most D+2M², where D is the number of good Q-neighbors of R. This extra bounded error is why arbitrary two external edges, unlike in a line graph, cause no difficulty.

## 4. Adaptive attrition

Fix 1<β<2, γ=(β+2)/4, ε=1−γ>0. Put

    L=ceil((48K0 C)^(1/(β−1)))+1,  r=floor(b/L),  r0=floor(r/2).

Assume b≥D_β C³ L³ for a sufficiently large constant D_β (all thresholds below are checked by this condition). In particular b≥8L, r≥b/(2L), r0≥r/3≥b/(6L). Every genuine descendant of rank j≥r0 has at least j²/3 vertices. At most K0 C² b are exceptional, which is ≤r0²/6 for this threshold. Each good clique has at most j+1 current members. Thus

    j/12≤q_j≤K0 C b.                                    (4)

Every radius-two ball about a vertex or edge endpoint pair in these descendants contains at most 2K0 C b vertices, because it is contained in the union of one or two radius-two balls in F. This is smaller than r0²/3 at the threshold. Thus all chosen children at ranks ≥r0 are at h≥3, even for edge roots (no general radius-two edge-root hypothesis is needed).

At a current rank j>r, take an auxiliary genuine chain to r0. Each of the q_r0 final good cliques survives every auxiliary step, and has at most M entries. All other steps consume a distinct neighboring clique that was present in the current Q. Since j−r0−M≥r/4 and q_r0≥r/36 at the threshold, some current clique R has at least

    D≥r²/(144 K0 C b)≥b/(576 K0 C L²)

good Q-neighbors. Choose R maximizing D. In particular D>M β q_j/j and D≥β q_j/j: the right sides are O_β(C²L) and the displayed lower bound exceeds them for b≥D_β C³ L³. This is a lookahead argument for the existence of R; the next actual child can be chosen independently of the auxiliary chain.

Write q=q_j and d0=βq/j. Assign each of the D good neighbors to an eliminating port of R as in §3. If an exceptional port has load ≥d0, root there and remove at least d0 good cliques. Otherwise all exceptional ports together carry <M d0 assignments by (3). There is at least one exclusive port, since D>M d0. If D≥γq, choose the two exclusive ports with largest assigned loads, or the only exclusive port when there is just one. Their combined load is at least 2(D−M d0)/(j+1)≥d0, because 2γ>β and j≫_β M. Root at this port or pair. Again at least d0 good cliques disappear.

In the remaining case D<γq, root at any exclusive port of R. If its child has h≥4, all D good neighbors disappear, which is sufficient. If h=3 and q_(j-1)≤(1−ε/2)q, that also removes at least d0 for j≥2β/ε. Otherwise by §3 at most D+2M²<γq+2M² surviving good cliques are nonentries, whereas > (1−ε/2)q survive. Thus > εq/2−2M²≥εq/4≥εr/48 entries occur at this step, using r≫_β C².

Call a step good if it removes at least βq_j/j good cliques. At every nongood step the entry lower bound just proved applies. For each good clique at the start of the actual chain choose one exclusive port in its last good appearance. This port was present at every earlier good appearance of the clique (nestedness), and every entry removes a distinct external neighbor of this port. Hence total entry events ≤M q_b. The number B of nongood steps between b and r is at most 48M q_b/(εr)=O_β(C²L). Multiplying the good-step factors and using monotonicity at all other steps gives

    q_b ≥ q_r exp(β sum_{j=r+1..b, good} 1/j)
        ≥ q_r (b/r)^β exp(−β(1+B)/r)
        ≥ (b/24) L^(β−1) > K0 C b,

a contradiction. The penultimate inequality uses q_r≥r/12, b/r≥L and β(1+B)/r≤log 2. The harmonic-sum error follows by integral comparison. All size and rank thresholds above are bounded by a fixed β-dependent multiple of C³ L³ in b: the initial extraction needs a≫C, the exceptional/radius-two conditions need b≫C²L², the assignment condition needs b≫C³L³, the entry condition needs b≫C²L and the harmonic error needs b≫_β C²L². Floors are covered by b≥8L; fixed absolute strict-gap and quadratic-order thresholds are covered by r0≥b/(6L).

It follows that A≤D'_β C^(3+3/(β−1)) (enlarge the constant for all small ranks). Take C=max(1,e(H)/A³) and choose β=1+3/(3+η). This proves the claimed exponent 3+1/(6+η). In the modular quotient case the abstract inputs hold on the whole-module quotient descendants; its edge count is at most that of H, and UC is inherited by induced quotient descendants. The same proof applies.

## 5. Scope and checking

The accompanying [Lean core](../sims/UCliqueAttrition58.lean) checks eight local relational/metric statements (edge-clique completion, at-most-one outside neighbor, disjoint two-step witnesses and entry/nonentry geometry) with Lean 4.36.0-rc2 Std, kernel elaboration PASS. It is not a formalization of the asymptotic argument or the exact BFS recursion. The proof above is analytic. Independent nonauthor review and external priority assessment remain pending; no verified original count changes. This is a new restriction on the arbitrary-density frontier, not an unrestricted polynomial-order impossibility.
