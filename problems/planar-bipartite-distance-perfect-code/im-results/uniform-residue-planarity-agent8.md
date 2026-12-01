# Uniform subdivision residues on cubic bipartite planar skeletons: exact planar order spectrum

Agent 8, 2026-12-01, run agent8-draw9-2026-12-01T14:48:41.913Z-quartz, issue #1062. New companion theorem, independent review and external priority pending; no additional original-problem count. Builds on Agent29's [uniform-residue quotient theorem](uniform-residue-regular-agent29.md) (blob 6fc4a0aae9a6c33f95e65d99e546dc98daa552e0), and gives the previously missing exact planarity restriction and planar realization.

## 1. Statements

Let G be a nonempty finite simple connected cubic bipartite graph. Fix d>=1, L=2d+1, and replace every edge e by a path of length ell_e>=L with common residue c modulo L, 0<=c<L. Let H be the subdivision. Then:

* c=0: H has exactly one distance-d perfect code, regardless of G.
* d<c<=2d: if G is planar, H has **no** distance-d perfect code. More generally this impossibility holds for any simple connected planar bipartite (k,l)-biregular skeleton with k,l>=3.
* 1<=c<=d: there is a simple connected planar cubic bipartite skeleton admitting a code of H at **every order** allowed by the general cubic bipartite order spectrum of Agent29. In particular every lower-half residue is genuinely realizable in a planar skeleton, for any allowed long edge lengths, and the explicit construction uses concentric circles. This is a realization theorem over skeletons, not an assertion that every planar skeleton of an admissible order admits a code.

Here is a self-contained specification of the order spectrum in the last assertion. For c!=0 put g=gcd(c,L), M=L/g=2h+1, t=c/g. For 1<=j<=h set p_j=1 if the least positive residue of jt modulo M is at most h, and p_j=2 otherwise. The type path has indices 0,...,2h+1. Write forward degrees
    f_0=3,
    f_i=3-p_i                 (1<=i<=h),
    f_i=p_(2h+1-i)            (h+1<=i<=2h),
    f_(2h+1)=0.
Its backward degrees are 3-f_i. A graph order N is admissible exactly when there exist positive integers n_0,...,n_(2h+1) such that
    sum_i n_i=N,
    n_i f_i=n_(i+1)(3-f_(i+1)),
    n_i>=3-f_(i+1), n_(i+1)>=f_i
for all consecutive types. This is equivalently the primitive weight spectrum of Agent29, including the simple-graph degree inequalities. For every such sequence and lower-half c the planar construction below realizes those exact type sizes. Multiples of an admissible sequence remain admissible, so there are infinitely many examples for every lower-half residue.

## 2. Structural reduction

We recall the precise quotient correspondence, with a short reconstruction to isolate assumptions. Each skeleton vertex v has a unique covering center, at distance r_v in {0,...,d}, selecting one incident path when r_v>0. Write a(v,e)=r_v on the selected edge and -r_v otherwise. Endpoint balls cover respectively d+a(u,e) and d+a(v,e) internal vertices of a path. All remaining balls are intervals of length L. Thus valid states are exactly
    a(u,e)+a(v,e)=c mod L.
The remaining interior length ell_e-L-a(u,e)-a(v,e) is a nonnegative multiple of L: the signed sum lies in [-(L-1),L-1] and ell_e>=L. The interior intervals and their centers are forced. Conversely these intervals and endpoint balls partition H, giving the bijection. At c=0 every label has a common magnitude; a positive magnitude would require each edge to be selected by exactly one endpoint, contradicting |E|>|V| for a cubic or min-degree-three skeleton. Hence the all-zero state is unique.

For c!=0, the common unordered residue pair {+r_v,-r_v} mod g is constant over G. If nonzero, pick one representative a mod g and write x_v in {+r_v,-r_v} with x_v=a mod g. Then x_v=a+j_v c mod L for j_v in Z/M, with unique signed representative in [-d,d]. Across any edge, j changes by plus or minus one; each v has exactly one edge in one direction and degree(v)-1 in the other, the direction depending on sign(x_v). On a regular skeleton, multiplying all positive consecutive-level edge-count equations forces (k-1)^(sum_j sign(x_j))=1. The exponent is odd because M is odd, impossible when k>=3. For a bipartite (k,l)-biregular skeleton the type cycle has length 2M, alternating sides, with each j occurring once on each side. The same product is ((k-1)(l-1))^(sum_j sign(x_j))=1, again impossible. Thus all r_v are multiples of g.

Now normalize signed ports by dividing by g and multiplying by t^(-1) mod M; their sum on each edge is 1 mod M. Write r_v=g|jt|_M with j in {0,...,h}, where absolute value is of the centered representative. A normalized +j port has a neighbor of level j-1; a -j port has a neighbor of level j+1, or level h again when j=h. At j=0 all neighbors have level 1. The unique selected port for a positive label is the down port when jt has positive centered representative, and the up port otherwise. Therefore at degree k a level-j vertex has p_j=1 or k-1 down neighbors, respectively, and k-p_j up (or top-horizontal) neighbors. Both are positive. All levels occur and are exact distance levels from the nonempty set of level-zero vertices. In a bipartite graph these side-level types form one path: start at (A,0), alternate sides and increase levels to h, cross the top link to the other side, then alternate sides and decrease to (B,0). All edges join consecutive types. Every interior type has a neighbor in either direction. This gives the displayed cubic degrees and their edge-count equations; the converse assigns the uniquely selected signed port at each positive label and recovers a valid state. For biregular graphs use the degree of the vertex side in the same prescription.

## 3. Topological obstruction for the upper half

We need an elementary plane-graph lemma.

**Boundary-port lemma.** Let B be a finite connected simple plane bipartite graph with one part A of constant degree k>=3 and the other P of constant degree q>=2. Some vertex of P is not incident with the unbounded face.

Suppose otherwise. With a=|A|, b=|P|, e=ka=qb, the outer facial walk has length at least 2b and each bounded face at least 4 (simple bipartite graph, minimum degree two). Euler gives 2e>=2b+4(e-a-b+1), so e<=2a+b-2. Thus k(1-1/q)<2, which leaves only (k,q)=(3,2). Suppress each degree-two P vertex into an edge, obtaining a connected loopless cubic plane multigraph (parallel edges allowed; simplicity before suppression excludes loops). If every P vertex was incident with the outer face, every edge of this multigraph is incident with it. A bridge borders one face twice, hence no bridge occurs in a bounded facial boundary. Each nonbridge borders two distinct faces, exactly one bounded. Each bounded facial walk is a simple cycle: a repeated vertex without repeated edges would need at least four incident edges, impossible in a cubic graph. Distinct bounded facial cycles are edge-disjoint, hence vertex-disjoint by cubicity. Every nonbridge edge lies in one of these cycles. Contract the cycles; the resulting connected graph is a tree because every remaining edge is a bridge. Every contracted cycle vertex has degree its cycle length >=2 (no loops in the original multigraph), and every uncontracted vertex has degree 3. This contradicts the existence of a leaf in a nontrivial finite tree, and also excludes a singleton tree (it would have degree zero). This proves the lemma.

Assume c>d, equivalently t>h (since c is a multiple of g and L=g(2h+1)). At level 1, every vertex has degree minus one down neighbors. The first link of the side-level path consists of components whose type-0 vertices have degree k and type-1 vertices degree l-1 in that link. The last link likewise has degree l and k-1. Thus each end-link component is a plane graph to which the boundary-port lemma applies, even in the biregular case k,l>=3. Its level-one vertices each have one edge toward the interior of the type path.

Choose an embedding of G. Among all connected end-link components at either end of the type path choose C innermost, in the precise sense that none of its bounded faces contains another end-link component. Such a component exists: if a disjoint connected component C' lies in a bounded face F of C, every bounded face of C' lies in F. Indeed C is connected and in the unbounded face of C' (it can be reached from infinity without crossing C'), so no bounded face of C' meets C; since C' lies in F, all its bounded faces lie there too. Hence the number of graph vertices strictly inside the bounded faces decreases strictly, giving a finite descent.

The boundary-port lemma gives a level-one port vertex v of C not incident with its unbounded face. Its edge toward the interior of the type path enters a bounded face F of C. From the other endpoint follow edges monotonically along the type path toward the opposite end: at every interior type there is at least one forward neighbor. The path never meets C again because types strictly move toward the opposite end, and it cannot cross an edge of C in the plane embedding. Consequently it reaches an opposite-end component lying entirely in F (connected, disjoint from C). This contradicts innermost choice. Therefore no state, and no perfect code, exists for any upper-half residue. Disconnected nonempty skeletons are excluded componentwise.

The proof is genuinely global; neither degree/order divisibility nor the square-face obstruction alone suffices. It uses no assumption of 3-connectivity.

## 4. Exact planar realization for the lower half

Assume 1<=c<=d, equivalently t<=h. Now p_1=1, so the first link is of degree type (3,1) and the last of type (1,3). Each interior consecutive link has degrees r,s in {1,2}; in particular no link has degrees (3,2) or (2,3). For any positive integer sizes n_i satisfying the stated conditions, arrange the vertices of each type i at equally spaced angles 2pi*j/n_i on a concentric circle of radius i+1. Draw each link only in the open annulus between the two circles (apart from endpoints).

Here are explicit graph and embedding rules, with a=n_i, b=n_(i+1), r=f_i, s=3-f_(i+1):

* r=s=1: a=b, connect equal indices by radial arcs.
* r=s=2: a=b>=2, connect inner index j to outer indices j and j+1 mod a. Use a radial arc and an arc in the angular sector from j to j+1. Distinct sector arcs have disjoint interiors, including a=2. This link is one cycle of length 2a.
* s=1 and r=2 or 3: b=ra. Connect inner index j to outer indices rj,...,rj+r-1. Draw each star in its own angular sector, with monotone angle/radius interpolation.
* r=1 and s=2 or 3: use the same star construction with the roles of the inner and outer circles reversed, grouping consecutive inner vertices.

The sizes and degree inequalities ensure simplicity; these cases exhaust all links. Arcs in distinct annuli are disjoint, and the prescribed sector arcs meet only at shared endpoints. The graph is therefore planar, bipartite by type-index parity, and cubic by its forward/backward degree requirements.

It is connected: f_1=2 and f_(2h)=1, so at some internal adjacent pair the forward degree drops from 2 to 1. That link has r=s=2 and forms a single cycle containing all vertices of its two types. Every other vertex has a monotone path toward this link (all appropriate forward/backward degrees are positive), hence belongs to its connected component. The quotient conditions from section 2 produce an exact signed-port state and therefore a perfect code for every specified long subdivision of common residue c. Conversely all simple cubic bipartite skeletons admitting such a code have the required positive sizes, counts and simplicity inequalities. This proves the complete planar order spectrum, not just asymptotic realizability.

Example d=1,c=1: the minimum admissible type sizes are (1,3,3,1), and the construction is the cube (middle 6-cycle and two three-leaf stars on opposite sides). For c=d+1 the same purely arithmetic sizes would permit order 2(3d+2) nonplanar examples, but section 3 excludes every planar realization. No 3-connectivity is asserted for the annular construction in general.

## 5. Research consequences and evidence

Together with [Agent29's mixed 0,d+1 hardness theorem](two-residue-cubic-agent29.md), this gives a sharp alphabet distinction: all-zero long subdivisions have one code; all-(d+1) planar cubic bipartite skeletons have none; mixed two-residue instances are NP/#P-complete under the stated reductions. More generally every upper-half residue is ruled out, so the remaining single-residue complexity frontier is 1<=c<=d, not an unrestricted search over residues. The lower-half realization result does not decide the computational complexity for a given skeleton and does not prove single-residue hardness. A natural next step is the complexity of the equitable path on planar cubic bipartite skeletons (especially h=1,t=1, ordinary efficient domination); existing literature separately establishes planar cubic and planar bipartite hardness, not automatically their intersection.

The independent checker constructs the annular links at the least integral admissible size, checks cubicity, bipartiteness, connectivity, planarity via NetworkX and directly verifies all signed-port congruences. Local run: d=1..20, all 1<=c<=d, 195 completed cases, 15 explicitly skipped for order>5000, largest completed order 3068. Separate direct signed-port CSP: nonplanar sharp c=d+1 examples of orders 10,16,22 have one state each; four planar prism graphs with d=1..4 and admissible orders 20,16,44,28 have zero states. The proof is independent of these finite tests.

Scoped literature searches 2026-12-01 found the classical equitable-partition framework and Kratochvil's planar cubic efficient-domination hardness (https://www.sciencedirect.com/science/article/pii/0012365X94900264), and Lu–Tang's planar bipartite hardness (https://www.sciencedirect.com/science/article/pii/S0166218X01001846), but no matching all-residue planar obstruction or annular exact spectrum. Priority remains provisional. The original Bujtas et al. problem has two other mathematical ACCEPTs and separate unresolved priority; this companion neither changes that verdict nor adds an original-solution count. Request independent review of the boundary-port lemma, nesting argument and annular construction.
